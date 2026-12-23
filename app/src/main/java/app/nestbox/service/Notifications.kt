package app.nestbox.service

import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import androidx.core.app.NotificationCompat
import app.nestbox.MainActivity
import app.nestbox.R
import app.nestbox.settings.appLocalized

object Notifications {
    const val CHANNEL_MACHINES = "machines"
    const val CHANNEL_SETUP = "setup"
    const val EXTRA_OPEN_VM = "openVm"
    /** Hover sidebar "console": close the guest display and return to the machine's detail page. */
    const val EXTRA_CONSOLE_VM = "consoleVm"

    fun ensureChannels(context: Context) {
        val localized = context.appLocalized()
        val nm = context.getSystemService(NotificationManager::class.java)
        nm.createNotificationChannel(
            NotificationChannel(
                CHANNEL_MACHINES, localized.getString(R.string.notification_channel_machines),
                NotificationManager.IMPORTANCE_LOW,
            ).apply {
                description = localized.getString(R.string.notification_channel_machines_desc)
                setShowBadge(false)
            }
        )
        nm.createNotificationChannel(
            NotificationChannel(
                CHANNEL_SETUP, localized.getString(R.string.notification_channel_setup),
                NotificationManager.IMPORTANCE_HIGH,
            ).apply {
                description = localized.getString(R.string.notification_channel_setup_desc)
            }
        )
    }

    /** Ongoing notification while the floating hover sidebar is shown. */
    fun hover(context: Context, vmName: String): android.app.Notification {
        val localized = context.appLocalized()
        val open = PendingIntent.getActivity(
            context, 99,
            Intent(context, MainActivity::class.java)
                .addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP or Intent.FLAG_ACTIVITY_CLEAR_TOP),
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT,
        )
        return NotificationCompat.Builder(localized, CHANNEL_MACHINES)
            .setSmallIcon(R.drawable.ic_stat_nestbox)
            .setContentTitle(localized.getString(R.string.hover_notification_title))
            .setContentText(localized.getString(R.string.hover_notification_text, vmName))
            .setOngoing(true)
            .setOnlyAlertOnce(true)
            .setCategory(NotificationCompat.CATEGORY_SERVICE)
            .setContentIntent(open)
            .build()
    }

    /** Ongoing "Main · Running · Stop" notification for one machine. */
    fun machine(context: Context, slot: Int, vmId: String, name: String, status: String, serviceClass: Class<*>): android.app.Notification {
        val localized = context.appLocalized()
        val open = PendingIntent.getActivity(
            context, 100 + slot,
            Intent(context, MainActivity::class.java).putExtra(EXTRA_OPEN_VM, vmId)
                .addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP or Intent.FLAG_ACTIVITY_CLEAR_TOP),
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT,
        )
        val stop = PendingIntent.getService(
            context, 200 + slot,
            Intent(context, serviceClass).setAction(VmProtocol.ACTION_STOP),
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT,
        )
        return NotificationCompat.Builder(localized, CHANNEL_MACHINES)
            .setSmallIcon(R.drawable.ic_stat_nestbox)
            .setContentTitle(name)
            .setContentText(status)
            .setOngoing(true)
            .setOnlyAlertOnce(true)
            .setCategory(NotificationCompat.CATEGORY_SERVICE)
            .setForegroundServiceBehavior(NotificationCompat.FOREGROUND_SERVICE_IMMEDIATE)
            .setContentIntent(open)
            .addAction(0, localized.getString(R.string.notification_stop), stop)
            .build()
    }
}
