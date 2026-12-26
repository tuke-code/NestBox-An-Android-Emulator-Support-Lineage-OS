package app.nestbox.home;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.widget.Toast;

/** Opens a web page in the guest's browser and goes away. */
abstract class Link extends Activity {
    abstract int url();

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        try {
            startActivity(new Intent(Intent.ACTION_VIEW, Uri.parse(getString(url()))).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
        } catch (ActivityNotFoundException e) {
            Toast.makeText(this, getString(url()), Toast.LENGTH_LONG).show();
        }
        finish();
    }
}
