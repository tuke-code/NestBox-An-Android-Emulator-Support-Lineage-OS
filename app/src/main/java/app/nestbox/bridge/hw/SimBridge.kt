package app.nestbox.bridge.hw

import android.Manifest
import android.annotation.SuppressLint
import android.content.Context
import android.content.pm.PackageManager
import android.os.Build
import android.telephony.SubscriptionManager
import android.telephony.TelephonyManager
import androidx.core.content.ContextCompat
import app.nestbox.bridge.Spoof
import app.nestbox.host.HostInfo
import app.nestbox.vm.HardwareProfile
import app.nestbox.vm.SpoofProfile
import kotlinx.serialization.json.buildJsonObject
import kotlinx.serialization.json.put

/**
 * Provides SIM, operator, and cell registration state for NB_CH_SIM.
 * Supports:
 * - "simulated": full synthetic SIM (MCC/MNC, carrier, ICCID, IMSI, IMEI, MSISDN, signal)
 * - "host_share": mirrors the host phone's active SIM/subscription metadata when permitted
 * - "off": reports ABSENT
 */
class SimBridge(private val context: Context, private val host: HostInfo) {

    fun stateJson(spoof: SpoofProfile, hw: HardwareProfile): String {
        if (hw.simMode == "off" || !spoof.simulateSim) {
            return buildJsonObject {
                put("state", "ABSENT")
                put("mode", "off")
            }.toString()
        }
        val hostSim = host.hostSim()
        val sim = Spoof.resolvedSim(spoof, hostSim) ?: Spoof.SimInfo("Carrier", "405", "872", "in")
        val shared = if (hw.simMode == "host_share") readHostSharedDetails() else null
        // Virtual cell data comes from the per-machine text on the device mapping page.
        val cell = if (hw.simMode == "simulated") parseVirtualCell(hw.cellVirtualText) else null
        return buildJsonObject {
            put("state", "READY")
            put("mode", hw.simMode)
            put("carrier", shared?.carrier ?: cell?.carrier ?: sim.carrier)
            put("mcc", shared?.mcc ?: cell?.mcc ?: sim.mcc)
            put("mnc", shared?.mnc ?: cell?.mnc ?: sim.mnc)
            put("country", shared?.country ?: cell?.country ?: sim.country)
            put("phoneNumber", shared?.phoneNumber ?: hw.simPhoneNumber)
            put("iccid", shared?.iccid ?: hw.simIccid)
            put("imsi", hw.simImsi)
            put("imei", hw.simImei)
            put("networkType", shared?.networkType ?: cell?.networkType ?: hw.simNetworkType)
            put("signalDbm", shared?.signalDbm ?: cell?.signalDbm ?: hw.simSignalDbm)
        }.toString()
    }

    private data class VirtualCell(val carrier: String, val mcc: String, val mnc: String, val country: String, val networkType: String, val signalDbm: Int?)

    /** Parses the first non-empty line: "LTE;mcc=460;mnc=01;operator=…;rsrp=-95;…". */
    private fun parseVirtualCell(text: String): VirtualCell? {
        val line = text.lineSequence().map { it.trim() }.firstOrNull { it.isNotEmpty() } ?: return null
        val parts = line.split(';')
        val f = HashMap<String, String>()
        for (part in parts.drop(1)) {
            val i = part.indexOf('=')
            if (i > 0) f[part.substring(0, i).trim().lowercase()] = part.substring(i + 1).trim()
        }
        val mcc = f["mcc"]?.takeIf { it.length == 3 } ?: return null
        val mnc = f["mnc"] ?: return null
        val type = parts.firstOrNull()?.trim()?.uppercase()?.takeIf { it in setOf("GSM", "WCDMA", "LTE", "NR", "TDSCDMA") } ?: "LTE"
        val rsrp = f["rsrp"]?.toIntOrNull() ?: f["ssrsrp"]?.toIntOrNull() ?: f["rssi"]?.toIntOrNull()
        return VirtualCell(
            carrier = f["operator"]?.ifEmpty { null } ?: f["short"]?.ifEmpty { null } ?: "Carrier",
            mcc = mcc, mnc = mnc,
            country = f["country"]?.lowercase()?.ifEmpty { null } ?: Spoof.resolvedSim(SpoofProfile(region = "US"))?.country ?: "us",
            networkType = type, signalDbm = rsrp,
        )
    }

    private data class SharedSim(
        val carrier: String,
        val mcc: String,
        val mnc: String,
        val country: String,
        val phoneNumber: String?,
        val iccid: String?,
        val networkType: String,
        val signalDbm: Int?,
    )

    @SuppressLint("MissingPermission", "HardwareIds")
    private fun readHostSharedDetails(): SharedSim? = runCatching {
        val tm = context.getSystemService(TelephonyManager::class.java) ?: return@runCatching null
        val op = tm.simOperator.ifBlank { tm.networkOperator }.filter(Char::isDigit)
        if (op.length < 5) return@runCatching null
        val hasPhoneState = has(Manifest.permission.READ_PHONE_STATE)
        val hasPhoneNum = if (Build.VERSION.SDK_INT >= 33) {
            has(Manifest.permission.READ_PHONE_NUMBERS) || hasPhoneState
        } else hasPhoneState

        var number: String? = null
        var iccid: String? = null
        if (hasPhoneNum) {
            val sm = context.getSystemService(SubscriptionManager::class.java)
            val subId = SubscriptionManager.getDefaultDataSubscriptionId()
            @Suppress("DEPRECATION")
            val info = sm?.getActiveSubscriptionInfo(subId) ?: sm?.activeSubscriptionInfoList?.firstOrNull()
            number = if (Build.VERSION.SDK_INT >= 33 && sm != null && info != null) {
                runCatching { sm.getPhoneNumber(info.subscriptionId) }.getOrNull()?.takeIf { it.isNotBlank() }
            } else {
                @Suppress("DEPRECATION")
                tm.line1Number?.takeIf { it.isNotBlank() }
            }
            @Suppress("DEPRECATION")
            iccid = info?.iccId?.takeIf { it.isNotBlank() }
        }
        val netType = if (hasPhoneState) {
            when (tm.dataNetworkType) {
                TelephonyManager.NETWORK_TYPE_NR -> "NR"
                TelephonyManager.NETWORK_TYPE_LTE -> "LTE"
                TelephonyManager.NETWORK_TYPE_HSPAP, TelephonyManager.NETWORK_TYPE_HSPA -> "HSPA"
                else -> "LTE"
            }
        } else "LTE"

        val signalDbm = if (Build.VERSION.SDK_INT >= 28 && hasPhoneState) {
            runCatching {
                tm.signalStrength?.cellSignalStrengths
                    ?.firstOrNull { it.dbm in -140..-44 }
                    ?.dbm
            }.getOrNull()
        } else null

        SharedSim(
            carrier = tm.simOperatorName.ifBlank { tm.networkOperatorName }.ifBlank { "Carrier" },
            mcc = op.substring(0, 3),
            mnc = op.substring(3),
            country = tm.simCountryIso.ifBlank { tm.networkCountryIso }.ifBlank { "in" }.lowercase(),
            phoneNumber = number,
            iccid = iccid,
            networkType = netType,
            signalDbm = signalDbm,
        )
    }.getOrNull()

    private fun has(perm: String): Boolean =
        ContextCompat.checkSelfPermission(context, perm) == PackageManager.PERMISSION_GRANTED
}
