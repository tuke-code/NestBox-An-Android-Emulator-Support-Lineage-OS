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
)

@Serializable
data class Snapshot(val name: String, @SerialName("when") val time: String, val size: String)

/** Per-capability host/simulated/off mapping for the running guest. */
@Serializable
data class HardwareProfile(
    /** "host_share" | "simulated" | "off" */
    val simMode: String = "simulated",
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
    val locationMode: String = "auto",
    /** "host" | "simulated" | "off" */
    val sensorMode: String = "host",
    /** "host" | "simulated" | "off" */
    val micMode: String = "host",
    /** "host" | "simulated" | "off" */
    val vibrateMode: String = "simulated",
    /** "host" | "simulated" | "off" */
    val batteryMode: String = "host",
    /** "host" | "simulated" | "off" */
    val bluetoothMode: String = "host",
    val bluetoothName: String = "NestBox",
)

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
