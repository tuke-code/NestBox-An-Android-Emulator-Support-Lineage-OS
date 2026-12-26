package app.nestbox.home;

import android.os.SystemClock;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * Asks NestBox on the phone for something, through files in this app's private folder
 * (the other side is engine/modern/GuestBridge.kt).
 */
final class Bridge {
    interface Answer { void got(boolean ok, String text); }

    final File dir;
    private final ExecutorService pool = Executors.newCachedThreadPool();
    private volatile boolean closed;

    Bridge(File dir) {
        this.dir = dir;
        dir.mkdirs();
    }

    void close() {
        closed = true;
        pool.shutdownNow();
    }

    void ask(String op, String arg, long timeoutMs, Answer answer) {
        pool.execute(() -> {
            String n = Long.toString(System.nanoTime(), 36);
            File res = new File(dir, "res-" + n);
            try {
                File tmp = new File(dir, "req-" + n + ".tmp");
                try (FileOutputStream o = new FileOutputStream(tmp)) {
                    o.write((op + "\n" + arg).getBytes(StandardCharsets.UTF_8));
                }
                if (!tmp.renameTo(new File(dir, "req-" + n))) throw new IOException("Could not ask NestBox");
                long until = SystemClock.elapsedRealtime() + timeoutMs;
                while (!res.isFile()) {
                    if (closed) return;
                    if (SystemClock.elapsedRealtime() > until) throw new IOException("NestBox did not answer");
                    Thread.sleep(200);
                }
                String[] r = new String(Files.readAllBytes(res.toPath()), StandardCharsets.UTF_8).split("\n", 2);
                answer.got(r[0].equals("ok"), r.length > 1 ? r[1] : "");
            } catch (IOException e) {
                answer.got(false, String.valueOf(e.getMessage()));
            } catch (InterruptedException ignored) {
                // closed
            } finally {
                res.delete();
            }
        });
    }
}
