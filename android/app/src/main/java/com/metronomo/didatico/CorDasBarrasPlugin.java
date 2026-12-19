package com.metronomo.didatico;

import android.graphics.Color;
import android.os.Build;
import android.view.View;
import android.view.Window;
import androidx.core.view.WindowCompat;
import androidx.core.view.WindowInsetsControllerCompat;
import com.getcapacitor.Plugin;
import com.getcapacitor.PluginCall;
import com.getcapacitor.PluginMethod;
import com.getcapacitor.annotation.CapacitorPlugin;

/** Pinta as faixas do topo e da base com a cor do tema do app e ajusta a cor da hora e dos ícones. */
@CapacitorPlugin(name = "CorDasBarras")
public class CorDasBarrasPlugin extends Plugin {
    @PluginMethod
    public void aplicar(PluginCall call) {
        boolean escuro = Boolean.TRUE.equals(call.getBoolean("escuro", false));
        int cor;
        try {
            cor = Color.parseColor(call.getString("cor", ""));
        } catch (RuntimeException e) {
            call.reject("Cor inválida");
            return;
        }
        getActivity().runOnUiThread(() -> {
            pintar(cor, escuro);
            call.resolve();
        });
    }

    @SuppressWarnings("deprecation")
    private void pintar(int cor, boolean escuro) {
        Window window = getActivity().getWindow();
        // Android 15 ou mais novo: as barras são transparentes e mostram o fundo da janela
        View content = getActivity().findViewById(android.R.id.content);
        if (content != null) content.setBackgroundColor(cor);

        // Versões anteriores: as barras têm cor própria
        window.setStatusBarColor(cor);
        WindowInsetsControllerCompat controller = WindowCompat.getInsetsController(window, window.getDecorView());
        controller.setAppearanceLightStatusBars(!escuro);
        // Antes do Android 8 os botões da base são sempre brancos, então a barra fica como está
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            window.setNavigationBarColor(cor);
            controller.setAppearanceLightNavigationBars(!escuro);
        }
    }
}
