package app.nestbox.settings

import android.content.Context
import android.content.res.Configuration
import androidx.annotation.StringRes
import kotlinx.serialization.Serializable
import kotlinx.serialization.json.Json
import java.util.Locale

/** Language chosen for NestBox's own interface. */
@Serializable
enum class AppLanguage {
    /** Use whatever language Android is set to (Chinese gets the Chinese UI). */
    System,
    Chinese,
    English,
}

/**
 * Resolves the app's language without AppCompat. Compose screens receive a wrapped Activity
 * context, and non-Compose code uses [appLocalized] for toasts and notifications.
 */
object AppLocale {
    private val json = Json { ignoreUnknownKeys = true }

    fun read(context: Context): AppLanguage {
        val raw = context.getSharedPreferences("settings", Context.MODE_PRIVATE).getString("app", null)
            ?: return AppLanguage.System
        return runCatching { json.decodeFromString(AppSettings.serializer(), raw).language }
            .getOrDefault(AppLanguage.System)
    }

    /** Wraps [context] with the saved language; follow-system contexts are left untouched. */
    fun wrap(context: Context): Context {
        val language = read(context)
        if (language == AppLanguage.System) return context
        val locale = when (language) {
            AppLanguage.Chinese -> Locale.SIMPLIFIED_CHINESE
            AppLanguage.English -> Locale.ENGLISH
            AppLanguage.System -> return context
        }
        val configuration = Configuration(context.resources.configuration)
        configuration.setLocale(locale)
        return context.createConfigurationContext(configuration)
    }
}

/** A context whose resources use NestBox's selected language. */
fun Context.appLocalized(): Context = AppLocale.wrap(this)

/** String from NestBox's resources in the selected language. */
fun Context.appString(@StringRes id: Int, vararg args: Any): String = appLocalized().getString(id, *args)
