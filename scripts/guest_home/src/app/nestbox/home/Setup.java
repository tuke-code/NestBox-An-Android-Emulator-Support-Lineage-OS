package app.nestbox.home;

import android.app.Activity;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Build;
import android.os.Bundle;
import android.os.LocaleList;
import android.provider.Settings;
import android.text.InputType;
import android.view.Gravity;
import android.view.View;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import java.io.File;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Locale;

/**
 * A new machine's first screens. NestBox opens this once after the first start (GuestBridge, "setup")
 * and again at the next start until it is finished. What needs root goes through the bridge.
 */
public class Setup extends Activity {
    private static final int BG = 0xFF111318, CARD = 0xFF1B1F27, TEXT = 0xFFECEDEE, SUB = 0xFF9A9DA3, BLUE = 0xFF8AB4F8, ON_BLUE = 0xFF0B1F3A;
    private static final String[] LANGUAGES = {
        "en-US", "en-GB", "bn-BD", "hi-IN", "ur-PK", "ar-EG", "id-ID", "ms-MY", "vi-VN", "th-TH", "fil-PH", "zh-CN", "zh-TW",
        "ja-JP", "ko-KR", "tr-TR", "fa-IR", "ru-RU", "uk-UA", "pl-PL", "de-DE", "fr-FR", "es-ES", "es-US", "pt-BR", "pt-PT", "it-IT", "nl-NL",
    };

    private Bridge bridge;
    private final List<String> pages = new ArrayList<>();
    private int page;
    private boolean finishing;

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        bridge = new Bridge(new File(getFilesDir(), "bridge"));
        pages.addAll(Arrays.asList("welcome", "language", "look", "name"));
        if (has("com.android.vending")) pages.add("google");
        pages.add("apps");
        pages.add("done");
        if (state != null) page = state.getInt("page");
        show();
    }

    @Override
    protected void onSaveInstanceState(Bundle out) {
        out.putInt("page", page);
        super.onSaveInstanceState(out);
    }

    @Override
    protected void onDestroy() {
        if (!finishing) bridge.close();
        super.onDestroy();
    }

    @Override
    public void onBackPressed() {
        if (page > 0) go(page - 1);
    }

    private boolean has(String pkg) {
        try {
            return getPackageManager().getApplicationInfo(pkg, 0).enabled;
        } catch (PackageManager.NameNotFoundException e) {
            return false;
        }
    }

    private void go(int to) {
        View focus = getCurrentFocus();
        if (focus != null) getSystemService(InputMethodManager.class).hideSoftInputFromWindow(focus.getWindowToken(), 0);
        page = to;
        show();
    }

    private void next() { go(page + 1); }

    private void set(String what, String value) { bridge.ask("set", what + "=" + value, 15_000, (ok, text) -> { }); }

    private void show() {
        LinearLayout root = column();
        root.setBackgroundColor(BG);
        root.setPadding(dp(24), dp(20), dp(24), dp(20));
        root.setOnApplyWindowInsetsListener((v, in) -> {
            v.setPadding(dp(24), dp(20) + in.getSystemWindowInsetTop(), dp(24), dp(20) + in.getSystemWindowInsetBottom());
            return in;
        });

        LinearLayout dots = new LinearLayout(this);
        for (int i = 0; i < pages.size(); i++) {
            View d = new View(this);
            d.setBackground(round(i <= page ? BLUE : 0xFF2B303A, 2));
            LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(0, dp(4), 1);
            p.rightMargin = dp(i == pages.size() - 1 ? 0 : 6);
            dots.addView(d, p);
        }
        root.addView(dots, new LinearLayout.LayoutParams(-1, -2));

        ScrollView scroll = new ScrollView(this);
        scroll.setVerticalScrollBarEnabled(false);
        LinearLayout body = column();
        body.setPadding(0, dp(28), 0, dp(16));
        scroll.addView(body);
        root.addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1));

        String primary = "Next";
        Runnable action = this::next;
        String android = "Android " + Build.VERSION.RELEASE;
        switch (pages.get(page)) {
            case "welcome":
                heading(body, "Welcome to NestBox", "This is your own " + android + " inside your phone. Its apps and accounts are separate from the phone's.");
                primary = "Start";
                break;
            case "language": {
                heading(body, "Language", "For this machine only.");
                String now = Locale.getDefault().toLanguageTag();
                List<String> tags = new ArrayList<>(Arrays.asList(LANGUAGES));
                tags.remove(now);
                tags.add(0, now);
                for (String tag : tags) {
                    Locale l = Locale.forLanguageTag(tag);
                    String name = l.getDisplayName(l);
                    choice(body, name.substring(0, 1).toUpperCase(l) + name.substring(1), tag.equals(now), v -> language(l));
                }
                break;
            }
            case "look": {
                heading(body, "Look", "You can change this later in Settings.");
                boolean dark = (getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;
                choice(body, "Dark", dark, v -> night(true));
                choice(body, "Light", !dark, v -> night(false));
                TextView t = text("Text size", 14, SUB);
                t.setPadding(dp(4), dp(18), 0, dp(6));
                body.addView(t);
                float scale = getResources().getConfiguration().fontScale;
                size(body, "Small", "0.85", scale < 0.95f);
                size(body, "Normal", "1.0", scale >= 0.95f && scale < 1.08f);
                size(body, "Large", "1.15", scale >= 1.08f);
                break;
            }
            case "name": {
                heading(body, "Name this machine", "Shown in Settings and to devices it connects to.");
                EditText e = new EditText(this);
                String old = Settings.Global.getString(getContentResolver(), "device_name");
                e.setText(old == null || old.isEmpty() ? "NestBox " + Build.VERSION.RELEASE : old);
                e.setTextColor(TEXT);
                e.setTextSize(17);
                e.setSingleLine(true);
                e.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_CAP_WORDS);
                e.setPadding(dp(16), dp(14), dp(16), dp(14));
                e.setBackground(round(CARD, 14));
                body.addView(e, new LinearLayout.LayoutParams(-1, -2));
                action = () -> {
                    String n = e.getText().toString().trim();
                    if (!n.isEmpty() && !n.equals(old)) set("name", n);
                    next();
                };
                break;
            }
            case "google":
                heading(body, "Google account", "Needed for the Play Store. You can also sign in later in Settings.");
                body.addView(button("Sign in", TEXT, CARD, v -> open(new Intent(Settings.ACTION_ADD_ACCOUNT)
                        .putExtra(Settings.EXTRA_ACCOUNT_TYPES, new String[]{"com.google"}))), row());
                primary = "Continue";
                break;
            case "apps":
                heading(body, "Bring your apps", "Install apps you already have on your phone, or an APK file. Import stays at the bottom of the home screen.");
                body.addView(button("Choose apps", TEXT, CARD, v -> open(new Intent(this, Import.class))), row());
                primary = "Continue";
                break;
            default:
                heading(body, "All set", has("app.nestbox.root")
                        ? "Root is on. Apps that want it ask you first, and the Root app can hide it from others."
                        : "You can turn on root for this machine in NestBox at any time.");
                primary = "Finish";
                action = this::done;
        }
        Runnable a = action;
        root.addView(button(primary, ON_BLUE, BLUE, v -> a.run()), row());
        if (page == 0) root.addView(button("Skip setup", SUB, BG, v -> done()), row());
        setContentView(root);
        root.requestApplyInsets();
    }

    private void done() {
        finishing = true;
        bridge.ask("set", "setup=done", 15_000, (ok, text) -> bridge.close());
        startActivity(new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_HOME).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
        finishAndRemoveTask();
    }

    private void open(Intent i) {
        try {
            startActivity(i);
        } catch (RuntimeException e) {
            android.widget.Toast.makeText(this, "Not available in this machine", android.widget.Toast.LENGTH_SHORT).show();
        }
    }

    private void night(boolean on) { set("night", on ? "yes" : "no"); }

    private void size(LinearLayout body, String label, String value, boolean chosen) { choice(body, label, chosen, v -> set("font", value)); }

    /** What Settings does. NestBox grants the permissions, and nestbox.xml allows the internal interface. */
    private void language(Locale l) {
        try {
            Object am = Class.forName("android.app.ActivityManager").getMethod("getService").invoke(null);
            Class<?> type = Class.forName("android.app.IActivityManager");
            Configuration c = (Configuration) type.getMethod("getConfiguration").invoke(am);
            c.setLocales(new LocaleList(l));
            Configuration.class.getField("userSetLocale").setBoolean(c, true);
            try {
                type.getMethod("updatePersistentConfigurationWithAttribution", Configuration.class, String.class, String.class)
                        .invoke(am, c, getPackageName(), null);
            } catch (NoSuchMethodException e) {
                type.getMethod("updatePersistentConfiguration", Configuration.class).invoke(am, c);
            }
        } catch (ReflectiveOperationException e) {
            android.util.Log.w("NestBox", "language", e);
            open(new Intent(Settings.ACTION_LOCALE_SETTINGS));
        }
    }

    // ---- views ----

    private void heading(LinearLayout to, String title, String sub) {
        TextView t = text(title, 30, TEXT);
        t.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        to.addView(t);
        TextView s = text(sub, 15, SUB);
        s.setLineSpacing(0, 1.15f);
        s.setPadding(0, dp(10), 0, dp(24));
        to.addView(s);
    }

    private void choice(LinearLayout to, String label, boolean chosen, View.OnClickListener l) {
        TextView t = text(label, 16, chosen ? BLUE : TEXT);
        t.setPadding(dp(18), dp(14), dp(18), dp(14));
        GradientDrawable d = round(CARD, 14);
        if (chosen) d.setStroke(dp(1), BLUE);
        t.setBackground(new RippleDrawable(ColorStateList.valueOf(0x33FFFFFF), d, null));
        t.setOnClickListener(l);
        LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(-1, -2);
        p.bottomMargin = dp(8);
        to.addView(t, p);
    }

    private TextView button(String label, int color, int back, View.OnClickListener l) {
        TextView t = text(label, 16, color);
        t.setGravity(Gravity.CENTER);
        t.setPadding(dp(16), dp(14), dp(16), dp(14));
        t.setBackground(new RippleDrawable(ColorStateList.valueOf(0x33FFFFFF), round(back, 26), null));
        t.setOnClickListener(l);
        return t;
    }

    private LinearLayout column() {
        LinearLayout l = new LinearLayout(this);
        l.setOrientation(LinearLayout.VERTICAL);
        return l;
    }

    private LinearLayout.LayoutParams row() {
        LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(-1, -2);
        p.topMargin = dp(8);
        return p;
    }

    private TextView text(String s, int sp, int color) {
        TextView t = new TextView(this);
        t.setText(s);
        t.setTextSize(sp);
        t.setTextColor(color);
        return t;
    }

    private GradientDrawable round(int color, int radius) {
        GradientDrawable d = new GradientDrawable();
        d.setColor(color);
        d.setCornerRadius(dp(radius));
        return d;
    }

    private int dp(int v) { return Math.round(v * getResources().getDisplayMetrics().density); }
}
