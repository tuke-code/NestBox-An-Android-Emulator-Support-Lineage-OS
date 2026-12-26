package app.nestbox.bridge

import app.nestbox.BuildConfig
import app.nestbox.engine.modern.GuestProps
import app.nestbox.vm.Catalog
import app.nestbox.vm.SpoofProfile
import java.util.Locale
import java.util.TimeZone

/**
 * Turns a [SpoofProfile] into guest system properties and shell commands.
 * Device identity is read-only (ro.*), so it applies from the next start. Carrier values are
 * live properties. Time zone and language are persistent properties: the guest reads the
 * language at start, the time zone is also changed live.
 */
object Spoof {
    private val PARTITIONS = listOf(
        "", "product.", "system.", "vendor.", "odm.", "system_ext.", "system_dlkm.", "vendor_dlkm.", "odm_dlkm.",
    )

    data class SimInfo(val carrier: String, val mcc: String, val mnc: String, val country: String)

    /** Resolves the simulated SIM carrier from the region, host SIM, or locale fallback. */
    fun resolvedSim(p: SpoofProfile, hostSim: SimInfo? = null): SimInfo? {
        if (!p.simulateSim) return null
        if (p.region == "Off" && hostSim != null) return hostSim
        val regionCode = if (p.region != "Off") p.region else {
            val hostCountry = Locale.getDefault().country.uppercase(Locale.ROOT)
            if (Catalog.regions.any { it.code == hostCountry }) hostCountry else "US"
        }
        val r = Catalog.region(regionCode)
        val parts = r.mcc.split('/').map { it.filter(Char::isDigit) }
        return SimInfo(
            carrier = r.carrier,
            mcc = parts.getOrElse(0) { "310" }.ifEmpty { "310" },
            mnc = parts.getOrElse(1) { "260" }.ifEmpty { "260" },
            country = Catalog.country(r),
        )
    }

    /** Properties set before boot, for a guest of Android API level [sdk]. */
    fun bootProps(p: SpoofProfile, sdk: Int): List<String> {
        val out = ArrayList<String>(identityProps(Catalog.identity(p.device) ?: Catalog.stockIdentity(sdk), sdk))
        // For the first start; later the machine's own saved value wins, and follows in liveCommands
        out += "persist.sys.timezone=${timeZone(p)}"
        val r = Catalog.region(p.region)
        if (r.code != "Off") {
            out += "persist.sys.locale=${r.locale}"
            out += "ro.product.locale=${r.locale}"
            out += carrierProps(r)
        }
        return out
    }

    /**
     * The device a machine presents itself as, the same in every place Android and its apps look
     * (Android warns when the partitions disagree). The security patch level stays the ROM's real one.
     */
    private fun identityProps(id: Catalog.Identity, sdk: Int): List<String> {
        val release = GuestProps.release(sdk)
        val build = id.buildId ?: Catalog.stockIdentity(sdk).buildId
        val number = id.buildNumber ?: "1"
        val out = ArrayList<String>()
        for (part in PARTITIONS) {
            out += "ro.product.${part}brand=${id.brand}"
            out += "ro.product.${part}manufacturer=${id.manufacturer}"
            out += "ro.product.${part}model=${id.model}"
            out += "ro.product.${part}device=${id.device}"
            out += "ro.product.${part}name=${id.product}"
            // ro.build.type itself stays: on "user" Android checks the vendor interface at every
            // start, which no Waydroid image passes ("There's an internal problem with your device")
            if (part.isNotEmpty()) out += "ro.${part}build.type=user"
            out += "ro.${part}build.tags=release-keys"
            if (build == null) continue
            out += "ro.${part}build.id=$build"
            out += "ro.${part}build.version.incremental=$number"
            out += "ro.${part}build.fingerprint=${id.brand}/${id.product}/${id.device}:$release/$build/$number:user/release-keys"
        }
        if (build != null) {
            out += "ro.build.display.id=$build"
            out += "ro.bootimage.build.fingerprint=${id.brand}/${id.product}/${id.device}:$release/$build/$number:user/release-keys"
            out += "ro.build.description=${id.product}-user $release $build $number release-keys"
        }
        out += "ro.build.product=${id.device}"
        out += "ro.build.flavor=${id.product}-user"
        out += "ro.build.user=nestbox"
        out += "ro.build.host=nestbox"
        out += "ro.product.board=${id.device}"
        // Needs the <kind>.nestbox.so links of scripts/patch_helper_names.py
        out += "ro.board.platform=nestbox"
        out += "ro.lineage.device=${id.device}"
        val name = "NestBox-${BuildConfig.VERSION_NAME}"
        for (k in listOf("ro.lineage.version", "ro.lineage.display.version", "ro.modversion")) out += "$k=$name"
        out += "ro.lineage.releasetype=NESTBOX"
        return out
    }

    /** Values that look like a phone at home; only what apps inside the machine see. */
    fun randomIdentity(p: SpoofProfile): SpoofProfile {
        val r = java.security.SecureRandom()
        val mac = ByteArray(6).also { r.nextBytes(it) }
        // Locally administered, unicast: the kind Android makes up for every Wi-Fi network
        mac[0] = (mac[0].toInt() and 0xfc or 0x02).toByte()
        return p.copy(
            device = Catalog.devices.filter { it != p.device }.random(),
            androidId = ByteArray(8).also { r.nextBytes(it) }.joinToString("") { "%02x".format(it) },
            mac = mac.joinToString(":") { "%02x".format(it) },
            ip = "192.168.${listOf(0, 1, 1, 10, 31, 50, 68, 100).random()}.${20 + r.nextInt(220)}",
        )
    }

    /** The machine's own addresses, for scripts/patch_helper_net.py. */
    fun netConfig(p: SpoofProfile): String = listOfNotNull(p.mac?.let { "mac=$it\n" }, p.ip?.let { "ip=$it\n" }).joinToString("")

    fun carrierProps(r: Catalog.Region): List<String> = listOf(
        "gsm.sim.operator.numeric=${Catalog.numeric(r)}",
        "gsm.sim.operator.alpha=${r.carrier}",
        "gsm.sim.operator.iso-country=${Catalog.country(r)}",
        "gsm.operator.numeric=${Catalog.numeric(r)}",
        "gsm.operator.alpha=${r.carrier}",
        "gsm.operator.iso-country=${Catalog.country(r)}",
        "gsm.sim.state=READY",
    )

    /** The time zone and language the guest should use: the region's, or the phone's when off. */
    fun timeZone(p: SpoofProfile): String = Catalog.region(p.region).let { if (it.code == "Off") TimeZone.getDefault().id else it.tz }
    fun locale(p: SpoofProfile): String = Catalog.region(p.region).let { if (it.code == "Off") Locale.getDefault().toLanguageTag() else it.locale }

    /**
     * Shell commands that give a running guest its time zone (run as root), through AlarmManager's
     * own shell command: its binder call numbers differ between Android versions. That goes first:
     * with the property already changed it sees nothing to do and the clock is never told.
     */
    fun timeZoneCommands(p: SpoofProfile): List<String> =
        timeZone(p).let { listOf("cmd alarm set-timezone $it", "setprop persist.sys.timezone $it") }

    /** Shell commands that apply the region to a running guest (run as root). */
    fun liveCommands(p: SpoofProfile): List<String> {
        val r = Catalog.region(p.region)
        val cmds = ArrayList<String>(timeZoneCommands(p))
        cmds += "setprop persist.sys.locale ${locale(p)}"
        if (r.code != "Off") carrierProps(r).forEach { kv ->
            val (k, v) = kv.split('=', limit = 2)
            cmds += "setprop $k ${quote(v)}"
        }
        return cmds
    }

    fun quote(s: String) = "'" + s.replace("'", "'\\''") + "'"
}
