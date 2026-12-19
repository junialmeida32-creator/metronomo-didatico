# Metrônomo Didático

App de estudo rítmico e leitura musical (`com.metronomo.didatico`), para Android (Capacitor 7) e para a web (GitHub Pages). iOS está previsto, mas a pasta `ios/` ainda não existe.

O dono do projeto é músico e professor: fale com ele em português, simples e sem jargão.

## Regras de trabalho
- **Push na `main` publica o site.** Nunca faça push, merge ou release sem aprovação explícita.
- Um ajuste por vez, em um branch. Diga o que mudou e como testar, e espere o ok antes de commitar.
- Preserve o visual, a logo, as cores dos tempos e a precisão do áudio. Não refatore sem necessidade.

## Estrutura
| Caminho | O que é |
|---|---|
| `www/index.html` | O app inteiro: HTML, CSS e JS, sem bundler |
| `www/tailwind.css` | **Gerado** a partir de `estilos/`; não edite à mão |
| `package.json` | Único lugar onde se escreve a versão |
| `versao.js` | Copia a versão para o texto das Configurações |
| `ferramentas/` | Cria a chave de assinatura e gera o APK final |
| `android/app/src/main/java/.../MainActivity.java` | Margens do sistema (Android 15 desenha sob as barras) |
| `android/app/src/main/java/.../TelaAcesaPlugin.java` | Mantém a tela acesa e avisa quando o app sai da tela |

## Comandos
```bash
npm install
npm run css                                        # após usar classes novas do Tailwind
python3 -m http.server 8765 --directory www        # abrir no navegador
npm run sync                                       # versão + CSS + Capacitor; use no lugar de "npx cap sync"
```
APK de teste, sempre depois do `npm run sync`:
```bash
export JAVA_HOME="/Applications/Android Studio.app/Contents/jbr/Contents/Home"
./android/gradlew -p android assembleDebug
cp android/app/build/outputs/apk/debug/app-debug.apk Metronomo-Didatico-teste.apk
```
APK final, que pede a senha da chave. Só o dono roda; nunca peça a senha:
```bash
bash ferramentas/assinar.sh
```

## Como testar
Não há testes automáticos. Depois de cada mudança:
1. Sintaxe do JS:
   ```bash
   node -e "const h=require('fs').readFileSync('www/index.html','utf8');[...h.matchAll(/<script\b[^>]*>([\s\S]*?)<\/script>/gi)].forEach(m=>new Function(m[1]));console.log('ok')"
   ```
2. Intervalos entre cliques em 4/4, 6/8, 5/8 e 7/8 a 60, 120 e 240 BPM. Para medir, envolva `playClick(t, tipo)` e anote `t`.
3. Telas de 360×640, 375×812 e 800×1200, nos temas claro e escuro. Em 320×568 os cartões ainda encostam no texto de baixo (limite conhecido).
4. No Android: modo avião, sair do app tocando e atualizar por cima da versão anterior sem perder estudos.

Só no aparelho: som real, atraso do fone Bluetooth e instalação pelo aviso de atualização.

## Publicar uma versão
1. Suba o número com `npm version X.Y.Z --no-git-tag-version`, rode `npm run sync` e commite.
2. Gere o APK com `ferramentas/assinar.sh`.
3. Com aprovação: leve para a `main`, dê push e crie a release `vX.Y.Z` com o `Metronomo-Didatico.apk`.

A tag precisa ser `vX.Y.Z` e o APK precisa estar anexado, ou o aviso dentro do app não aparece. O começo do texto da release vira o resumo do aviso.

## Decisões
- **Compassos:** `describeMeter` define os grupos. O BPM vale ♩ nos simples e nos irregulares (5/8, 7/8), ♩. nos compostos (6/8, 12/8) e ♪ no 3/8. Nos irregulares, a colcheia é constante e os tempos têm tamanhos diferentes (2+3, 2+2+3...).
- **Áudio:** tudo é sintetizado com Web Audio e agendado pelo relógio do áudio (`scheduler`), nunca por `setTimeout`. Após uma travada, os cliques atrasados são descartados e o pulso continua na grade.
- **Sem internet:** nada é carregado de fora. O CSS é local; não volte a usar o Tailwind por link.
- **Sair do app:** no Android, o metrônomo para. A tela fica acesa só enquanto toca.
- **Layout:** cabe na tela sem rolar; só a Partitura rola. Figura e letras se ajustam ao espaço do quadro (container queries).
- **Contagem:** internamente é `&`; na tela aparece `i` ("1 e i a").
- **Dados no aparelho (`localStorage`):**
  - `metronomo_custom_playlists_v1`: estudos salvos. **Nunca podem se perder**; não mude o formato sem converter os antigos.
  - `metronomo_preferencias_v1`: preferências. Valor inválido volta ao padrão sozinho.
  - `metronomo_atualizacao_v1`: última consulta de versão.
- **Preferências:** a Partitura não altera o compasso salvo, e o Treino Progressivo sempre abre desligado.
- **Versão:** o número interno do Android é calculado (1.2.3 vira 10203) e só pode subir.
- **Aviso de atualização:** consulta o GitHub e só aparece no Android, parado e com internet. `navigator.onLine` não é confiável no Android, por isso exige uma resposta do GitHub.
- **Assinatura:** as chaves ficam em `~/Metronomo-Didatico-chaves`, fora do repositório, que é público. O APK final leva a chave antiga, a nova e a ponte entre elas, para atualizar as versões até a 1.0.6 sem desinstalar. Guarde as três.

## Pendências
- Criar a chave definitiva (`bash ferramentas/criar-chave.sh`) antes de publicar a 1.1.0.
- Faixas do sistema (topo e base) ficam claras no tema escuro, com a hora quase invisível.
- Grupos irregulares (5/8, 7/8) na Partitura.
- Play Store: adiada pelo dono. iOS e layout próprio para tablet: ideias futuras.
