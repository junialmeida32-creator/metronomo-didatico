package com.metronomo.didatico;

import android.view.WindowManager;
import com.getcapacitor.Plugin;
import com.getcapacitor.PluginCall;
import com.getcapacitor.PluginMethod;
import com.getcapacitor.annotation.CapacitorPlugin;

/** Mantém a tela acesa enquanto o metrônomo toca e avisa a página quando o app sai da tela. */
@CapacitorPlugin(name = "TelaAcesa")
public class TelaAcesaPlugin extends Plugin {
    @PluginMethod
    public void manter(PluginCall call) {
        boolean acesa = Boolean.TRUE.equals(call.getBoolean("acesa", false));
        getActivity().runOnUiThread(() -> {
            aplicar(acesa);
            call.resolve();
        });
    }

    @Override
    protected void handleOnStop() {
        aplicar(false);
        getBridge().triggerWindowJSEvent("appSaiuDaTela");
    }

    private void aplicar(boolean acesa) {
        if (acesa) {
            getActivity().getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        } else {
            getActivity().getWindow().clearFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        }
    }
}
