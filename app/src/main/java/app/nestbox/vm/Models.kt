package app.nestbox.vm

import kotlinx.serialization.SerialName
import kotlinx.serialization.Serializable

@Serializable
enum class VmStatus { Stopped, Booting, Running, Killed }

@Serializable
data class SpoofProfile(
    val place: String = "Real location",
    val lat: Double? = null,
    val lng: Double? = null,
    val region: String = "Off", // Off | JP | US | GB | BD
    val device: String = "Real device",
    val joystick: Boolean = false,
    val simulateSim: Boolean = true,
    val customCarrier: String = "Jio 4G",
    val customMcc: String = "405",
    val customMnc: String = "872",
    val customCountry: String = "in",
    /** Null: what the machine made for itself, and the engine's network defaults. */
    val androidId: String? = null,
    val mac: String? = null,
    val ip: String? = null,
)

@Serializable
data class Snapshot(val name: String, @SerialName("when") val time: String, val size: String)

/** Per-capability host/simulated/off mapping for the running guest. */
@Serializable
data class HardwareProfile(
    /** "host_share" | "simulated" | "off" */
    val simMode: String = "host_share",
    val simPhoneNumber: String = "+919876500001",
    val simIccid: String = "8991872000000000001",
    val simImsi: String = "405872000000001",
    val simImei: String = "358240051111110",
    val simNetworkType: String = "LTE",
    val simSignalDbm: Int = -75,
    /** "host_both" | "host_back" | "host_front" | "simulated" | "stream" | "off" */
    val cameraMode: String = "host_both",
    val cameraStreamUri: String = "",
    val cameraWidth: Int = 1280,
    val cameraHeight: Int = 720,
    val cameraFps: Int = 30,
    /** "host_mirror" | "simulated" | "off" */
    val wifiMode: String = "host_mirror",
    val ethernetEnabled: Boolean = false,
    val wifiSsid: String = "NestBox-WiFi",
    val wifiBssid: String = "02:00:00:4E:42:58",
    val wifiRssi: Int = -48,
    val wifiFreqMhz: Int = 5180,
    /** "auto" | "host_gps" | "spoof" | "off" */
    val locationMode: String = "host_gps",
    /** Virtual GPS fix used when [locationMode] is "spoof". */
    val gpsLat: Double = 39.9042,
    val gpsLng: Double = 116.4074,
    val gpsAlt: Double = 43.5,
    val gpsAccuracy: Float = 5.0f,
    /** "host" | "simulated" | "off" */
    val sensorMode: String = "host",
    /** "host" | "simulated" | "off" */
    val micMode: String = "host",
    /** "host" | "simulated" | "off" */
    val vibrateMode: String = "host",
    /** "host" | "simulated" | "off" */
    val batteryMode: String = "host",
    /** Virtual battery shown when [batteryMode] is "simulated". */
    val batteryLevel: Int = 75,
    val batteryCharging: Boolean = false,
    /** "host" | "simulated" | "off" */
    val bluetoothMode: String = "host",
    val bluetoothName: String = "NestBox",
    /** Virtual Wi-Fi scan list, one access point per line: ssid=…;bssid=…;frequency=…;rssi=…;security=WPA2 */
    val wifiVirtualText: String = "ssid=NestBox-WiFi;bssid=02:00:00:4E:42:58;frequency=5180;rssi=-48;security=WPA2\n" +
        "ssid=NestBox-Guest;bssid=02:00:00:4E:42:59;frequency=2437;rssi=-62;security=OPEN",
    /** Virtual Bluetooth devices, one per line: name=…;address=…;kind=DUAL;rssi=…;class=0x240404 */
    val bluetoothVirtualText: String = "name=NestBox;address=02:41:4E:44:56:42;kind=DUAL;rssi=-42;class=0x240404",
    /** Virtual cells, one per line: LTE;mcc=460;mnc=01;operator=…;ci=…;tac=…;pci=…;rsrp=-95;… */
    val cellVirtualText: String = "LTE;mcc=460;mnc=01;operator=China Unicom;short=China Unicom;ci=19088743;tac=9029;pci=123;earfcn=37900;band=40;bandwidth=20000;rsrp=-95;rsrq=-12;rssnr=150;registered=true",
) {
    /** The three-way mode ("host" | "simulated" | "off") of one capability, for the device mapping UI. */
    fun modeOf(key: String): String = when (key) {
        "camera" -> when (cameraMode) { "off" -> "off"; "simulated", "stream" -> "simulated"; else -> "host" }
        "mic" -> micMode
        "gps" -> when (locationMode) { "off" -> "off"; "spoof" -> "simulated"; else -> "host" }
        "wifi" -> if (wifiMode == "host_mirror") "host" else wifiMode
        "bluetooth" -> bluetoothMode
        "cell" -> if (simMode == "host_share") "host" else simMode
        "sensors" -> sensorMode
        "vibrate" -> vibrateMode
        "battery" -> batteryMode
        else -> "off"
    }

    /** Returns a copy with one capability switched to a UI mode. */
    fun withMode(key: String, mode: String): HardwareProfile = when (key) {
        "camera" -> copy(cameraMode = when (mode) { "host" -> "host_both"; "simulated" -> "simulated"; else -> "off" })
        "mic" -> copy(micMode = mode)
        "gps" -> copy(locationMode = when (mode) { "host" -> "host_gps"; "simulated" -> "spoof"; else -> "off" })
        "wifi" -> copy(wifiMode = if (mode == "host") "host_mirror" else mode, ethernetEnabled = false)
        "bluetooth" -> copy(bluetoothMode = mode)
        "cell" -> copy(simMode = if (mode == "host") "host_share" else mode)
        "sensors" -> copy(sensorMode = mode)
        "vibrate" -> copy(vibrateMode = mode)
        "battery" -> copy(batteryMode = mode)
        else -> this
    }
}

/** Keys of the nine device mapping capabilities, in display order. */
val HW_KEYS = listOf("camera", "mic", "gps", "wifi", "bluetooth", "cell", "sensors", "vibrate", "battery")

/** Launchable app installed inside a guest VM. */
@Serializable
data class GuestApp(val pkg: String, val label: String, val isSystem: Boolean = false)
/** Stored as filesDir/vms/<id>/config.json. */
@Serializable
data class VmConfig(
    val id: String,
    val name: String,
    /** Engine mode: [Catalog.MODERN] (machines from the removed Classic mode are dropped on load). */
    val engine: String = Catalog.MODERN,
    val romId: String,
    /** content:// URI of an imported ROM file (import ROM entries only). */
    val importUri: String? = null,
    val preset: String,
    val res: String,
    val root: Boolean,
    val xposed: Boolean,
    val gms: Boolean,
    val keepAlive: Boolean,
    val shared: Boolean = true,
    val spoof: SpoofProfile = SpoofProfile(),
    val hardware: HardwareProfile = HardwareProfile(),
    val snapshots: List<Snapshot> = emptyList(),
    /** Last status the app saw. Running here at app start means the machine was alive before. */
    val lastStatus: VmStatus = VmStatus.Stopped,
    /** When a machine the system stopped was last known alive (for "Last state saved N min ago"). */
    val lastSeenMs: Long? = null,
)

data class Health(val fps: Int, val tempC: Int, val ramBytes: Long, val throttled: Boolean)
