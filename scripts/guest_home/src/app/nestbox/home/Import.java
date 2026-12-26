package app.nestbox.home;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.content.res.ColorStateList;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.util.LruCache;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.TextView;
import android.widget.Toast;

import java.io.File;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;

/** Brings apps and files from the phone into this machine. NestBox answers through {@link Bridge}. */
public class Import extends Activity {
    private static final int BG = 0xFF111318, CARD = 0xFF1B1F27, TEXT = 0xFFECEDEE, SUB = 0xFF9A9DA3, ACCENT = 0xFF4C8DFF, CHIP = 0xFF1F2F4D;

    private static final class App {
        String pkg, name;
        long size;
    }

    private final Handler main = new Handler(Looper.getMainLooper());
    private final List<App> apps = new ArrayList<>(), shown = new ArrayList<>();
    private final Set<String> busy = new HashSet<>();
    private final LruCache<String, Bitmap> icons = new LruCache<>(200);
    private Bridge bridge;
    private TextView status;
    private String filter = "";

    private final BaseAdapter adapter = new BaseAdapter() {
        @Override public int getCount() { return shown.size(); }
        @Override public Object getItem(int i) { return shown.get(i); }
        @Override public long getItemId(int i) { return i; }
        @Override public View getView(int i, View v, ViewGroup parent) { return row(shown.get(i), (LinearLayout) v); }
    };

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        bridge = new Bridge(new File(getFilesDir(), "bridge"));

        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(BG);
        root.setPadding(dp(16), dp(16), dp(16), 0);
        root.setOnApplyWindowInsetsListener((v, in) -> {
            v.setPadding(dp(16), dp(16) + in.getSystemWindowInsetTop(), dp(16), in.getSystemWindowInsetBottom());
            return in;
        });

        root.addView(text("Import from phone", 24, TEXT));
        LinearLayout buttons = new LinearLayout(this);
        buttons.setPadding(0, dp(16), 0, dp(12));
        buttons.addView(action("Install APK file", v -> pick("apk")), weight());
        View gap = new View(this);
        buttons.addView(gap, new LinearLayout.LayoutParams(dp(10), 1));
        buttons.addView(action("Photos and files", v -> pick("media")), weight());
        root.addView(buttons);

        EditText search = new EditText(this);
        search.setHint("Search the phone's apps");
        search.setSingleLine(true);
        search.setTextSize(15);
        search.setTextColor(TEXT);
        search.setHintTextColor(SUB);
        search.setPadding(dp(16), dp(12), dp(16), dp(12));
        search.setBackground(round(CARD, 14));
        search.addTextChangedListener(new TextWatcher() {
            @Override public void beforeTextChanged(CharSequence s, int a, int b, int c) { }
            @Override public void onTextChanged(CharSequence s, int a, int b, int c) { }
            @Override public void afterTextChanged(Editable s) {
                filter = s.toString().trim().toLowerCase(Locale.ROOT);
                refresh();
            }
        });
        root.addView(search);
        status = text("Reading the phone's apps…", 13, SUB);
        status.setPadding(dp(4), dp(12), dp(4), dp(8));
        root.addView(status);

        ListView list = new ListView(this);
        list.setAdapter(adapter);
        list.setDivider(null);
        list.setFastScrollEnabled(true);
        list.setVerticalScrollBarEnabled(false);
        root.addView(list, new LinearLayout.LayoutParams(-1, 0, 1));
        setContentView(root);
        root.setFocusableInTouchMode(true);
        root.requestFocus();
        load();
    }

    @Override
    protected void onResume() {
        super.onResume();
        adapter.notifyDataSetChanged(); // apps may have been removed meanwhile
    }

    @Override
    protected void onDestroy() {
        bridge.close();
        super.onDestroy();
    }

    private void load() {
        bridge.ask("apps", "", 30_000, (ok, answer) -> main.post(() -> {
            if (!ok) {
                status.setText(answer);
                return;
            }
            apps.clear();
            for (String line : answer.split("\n")) {
                String[] f = line.split("\t");
                if (f.length < 3) continue;
                App a = new App();
                a.pkg = f[0];
                a.name = f[1];
                a.size = Long.parseLong(f[2]);
                apps.add(a);
            }
            refresh();
        }));
    }

    private void refresh() {
        shown.clear();
        for (App a : apps) {
            if (filter.isEmpty() || a.name.toLowerCase(Locale.ROOT).contains(filter) || a.pkg.contains(filter)) shown.add(a);
        }
        if (!apps.isEmpty()) status.setText(shown.isEmpty() ? "No app matches" : "Apps on the phone · " + shown.size());
        adapter.notifyDataSetChanged();
    }

    /** The phone's file picker opens over the machine; its answer comes when everything is done. */
    private void pick(String kind) {
        if (!busy.add(kind)) return;
        CharSequence before = status.getText();
        status.setText("Choose on the phone's screen…");
        bridge.ask(kind, "", 45 * 60_000, (ok, answer) -> main.post(() -> {
            busy.remove(kind);
            status.setText(before);
            refresh();
            if (ok && !answer.isEmpty()) Toast.makeText(this, answer, Toast.LENGTH_LONG).show();
            if (!ok) problem("Could not finish", answer);
        }));
    }

    private void install(App a) {
        if (!busy.add(a.pkg)) return;
        adapter.notifyDataSetChanged();
        bridge.ask("install", a.pkg, 6 * 60_000, (ok, answer) -> main.post(() -> {
            busy.remove(a.pkg);
            adapter.notifyDataSetChanged();
            if (ok) Toast.makeText(this, a.name + " installed", Toast.LENGTH_SHORT).show();
            else problem("Could not install " + a.name, answer);
        }));
    }

    private void problem(String title, String message) {
        if (isFinishing()) return;
        new AlertDialog.Builder(this, android.R.style.Theme_DeviceDefault_Dialog_Alert)
                .setTitle(title).setMessage(message).setPositiveButton(android.R.string.ok, null).show();
    }

    private View row(App a, LinearLayout v) {
        if (v == null) {
            v = new LinearLayout(this);
            v.setGravity(Gravity.CENTER_VERTICAL);
            v.setPadding(dp(4), dp(8), dp(4), dp(8));
            v.addView(new ImageView(this), new LinearLayout.LayoutParams(dp(44), dp(44)));
            LinearLayout names = new LinearLayout(this);
            names.setOrientation(LinearLayout.VERTICAL);
            names.setPadding(dp(14), 0, dp(10), 0);
            TextView name = text("", 15, TEXT);
            name.setSingleLine(true);
            name.setEllipsize(TextUtils.TruncateAt.END);
            names.addView(name);
            names.addView(text("", 12, SUB));
            v.addView(names, weight());
            TextView b = text("", 13, ACCENT);
            b.setGravity(Gravity.CENTER);
            b.setMinWidth(dp(92));
            b.setPadding(dp(14), dp(10), dp(14), dp(10));
            v.addView(b);
        }
        ((ImageView) v.getChildAt(0)).setImageBitmap(icon(a.pkg));
        LinearLayout names = (LinearLayout) v.getChildAt(1);
        ((TextView) names.getChildAt(0)).setText(a.name);
        ((TextView) names.getChildAt(1)).setText(String.format(Locale.US, "%.1f MB", a.size / 1e6));
        TextView b = (TextView) v.getChildAt(2);
        Intent open = getPackageManager().getLaunchIntentForPackage(a.pkg);
        boolean here = installed(a.pkg), working = busy.contains(a.pkg);
        b.setText(working ? "Installing…" : here ? "Open" : "Install");
        b.setTextColor(working ? SUB : ACCENT);
        b.setBackground(ripple(here ? CARD : CHIP, 20));
        b.setOnClickListener(working ? null : here && open != null ? x -> startActivity(open) : x -> install(a));
        return v;
    }

    private boolean installed(String pkg) {
        try {
            getPackageManager().getPackageInfo(pkg, 0);
            return true;
        } catch (PackageManager.NameNotFoundException e) {
            return false;
        }
    }

    private Bitmap icon(String pkg) {
        Bitmap b = icons.get(pkg);
        if (b == null) {
            b = BitmapFactory.decodeFile(new File(bridge.dir, "icon-" + pkg).getPath());
            if (b != null) icons.put(pkg, b);
        }
        return b;
    }

    private TextView action(String label, View.OnClickListener onClick) {
        TextView t = text(label, 14, TEXT);
        t.setGravity(Gravity.CENTER);
        t.setPadding(dp(8), dp(16), dp(8), dp(16));
        t.setBackground(ripple(CHIP, 16));
        t.setOnClickListener(onClick);
        return t;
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

    private RippleDrawable ripple(int color, int radius) {
        return new RippleDrawable(ColorStateList.valueOf(0x334C8DFF), round(color, radius), null);
    }

    private static LinearLayout.LayoutParams weight() { return new LinearLayout.LayoutParams(0, -2, 1); }

    private int dp(int v) { return Math.round(v * getResources().getDisplayMetrics().density); }
}
