# CLAUDE.md — Guia de Continuidade do Projeto

## 1. Objetivo
O **Metrônomo Didático** (`com.metronomo.didatico`) é um aplicativo educacional visual e interativo de estudo rítmico e leitura musical, empacotado com **Capacitor 7** para Android (com suporte previsto para iOS/iPadOS) e publicado também como Web App via GitHub Pages.

Principais recursos já implementados em `www/index.html`:
- **3 modos de visualização:**
  - **🎼 Figuras Rítmicas:** palco visual principal com cores por tempo (paleta Google: azul `#4285F4`, vermelho `#EA4335`, amarelo `#FBBC05`, verde `#34A853`), grade de tempos (`T1..Tn`) e barra de progresso contínua do compasso.
  - **✋ Dedos da Mão:** animação didática de 4 dedos (polegar dobrado na palma) refletindo as cores exatas de cada tempo e subdivisão, com varredura visual mesmo em subdivisões silenciosas.
  - **📄 Partitura:** leitor de arquivos **MusicXML** (`.musicxml`, `.xml` e `.mxl` compactado), colagem direta de XML, exemplos embutidos (incluindo bateria/percussão com cabeças de nota `x` e `circle-x`), modos de exibição (`1`, `2`, `4` compassos ou `Página`), loop de compasso e motor de síntese Web Audio.
- **Teoria rítmica completa:** compassos simples (`2/4`, `3/4`, `4/4`, `5/4`, `3/8`), compostos (`6/8`, `12/8` com semínima pontuada `♩.=`) e personalizáveis; figuras simples, compostas e de **Jazz/Swing** (*Swing Tercina 2+1* e *Contratempo Swing*).
- **Controles de estudo:** BPM com botões circulares `−`/`+`, slider Material 3, **Tap Tempo**, contagem `1 e i a` ou `Ta ka di mi`, acento no tempo 1, som das subdivisões, **Treino Progressivo** (`+BPM` a cada `N` compassos até um máximo), **Modo Noturno**, **Playlists de Estudo** (incluindo 4 presets de Jazz/Swing) e **Playlists Personalizadas** salvas em `localStorage`.

---

## 2. Estado Atual
- **Repositório remoto:** `https://github.com/junialmeida32-creator/metronomo-didatico`
- **GitHub Pages (Web App):** `https://junialmeida32-creator.github.io/metronomo-didatico/` (deploy automático via `.github/workflows/pages.yml` a cada push na `main`).
- **Última release publicada no GitHub:** `v1.0.5` (commit `3dcea67` na `main`).
- **Alterações locais pendentes de commit/release (`v1.0.6` ainda não publicada):**
  - `www/index.html`: adicionado botão **`Início`** com mini-ícone do app na barra superior da aba **Partitura** (para parar a reprodução e voltar direto para *Figuras Rítmicas*) e barra inferior de abas (`<nav>`) fixada com `sticky bottom-0`.
  - `Metronomo-Didatico.apk`: já recompilado localmente com as mudanças da `v1.0.6` (`4.7 MB`, ignorado pelo `.gitignore`, anexado manualmente nas Releases do GitHub).
  - Alterações geradas localmente pelo Android Studio (ainda não commitadas):
    - `android/build.gradle`: AGP atualizado de `8.7.2` para `8.13.2`.
    - `android/gradle/wrapper/gradle-wrapper.properties`: Gradle atualizado de `8.11.1` para `8.13`.
    - `android/settings.gradle`: adicionado plugin `org.gradle.toolchains.foojay-resolver-convention` (`0.10.0`).
    - Untracked: `android/.idea/` e `android/gradle/gradle-daemon-jvm.properties`.
- **Plataforma iOS:** `@capacitor/ios` está em `devDependencies`, mas a pasta `ios/` **ainda não foi gerada** (`npx cap add ios` ainda não foi executado).

---

## 3. Estrutura das Pastas
```text
metronomo-didatico/
├── CLAUDE.md                        # Este guia de continuidade
├── package.json                     # Dependências Capacitor 7 e scripts npm
├── package-lock.json
├── capacitor.config.json            # appId: com.metronomo.didatico, webDir: www
├── .gitignore                       # Ignora node_modules, builds Gradle, local.properties, *.apk
├── Metronomo-Didatico.apk           # Cópia local do último APK debug compilado (não versionado)
├── .github/
│   └── workflows/
│       └── pages.yml                # Publica a pasta www/ no GitHub Pages em push na main
├── www/
│   └── index.html                   # Aplicação web completa (arquivo único: HTML + CSS + JS + PNG base64)
└── android/                         # Projeto nativo Android gerado pelo Capacitor
    ├── build.gradle
    ├── settings.gradle
    ├── variables.gradle             # minSdk 23, compileSdk 35, targetSdk 35
    ├── gradlew / gradlew.bat
    └── app/src/main/
        ├── java/com/metronomo/didatico/
        │   └── MainActivity.java    # BridgeActivity com WindowInsetsCompat (edge-to-edge fix)
        └── res/
            ├── mipmap-*/            # Ícones 3D sem texto (ic_launcher*.png) de mdpi a xxxhdpi
            ├── drawable*/           # Splash screens
            └── values/styles.xml    # Theme.AppCompat.DayNight.NoActionBar
```

> **Nota sobre fluxo de trabalho anterior:** Durante o desenvolvimento no Antigravity, o arquivo de trabalho também era espelhado em um diretório de artifacts (`metronomo_didatico_v2.html`), sendo copiado para `www/index.html` antes do `npx cap sync android`. A fonte de verdade versionada no Git é `www/index.html`.

---

## 4. Como Instalar, Rodar e Testar

### Pré-requisitos
- **Node.js + npm** (para Capacitor CLI).
- **Android Studio** (fornece Android SDK 35 e JBR/JDK embutido) para compilar ou emular Android.
- **GitHub CLI (`gh`)** autenticado (opcional, apenas para criar Releases com APK).

### Instalação
```bash
npm install
```

### Rodar na Web (desenvolvimento rápido)
Como `www/index.html` é um arquivo único sem etapa de build frontend, basta abrir no navegador ou servir localmente:
```bash
npx serve www
# ou: python3 -m http.server 8080 --directory www
```

### Sincronizar e Compilar Android (APK Debug)
Sempre que editar `www/index.html`, sincronize o Capacitor antes de compilar:
```bash
npx cap sync android
```
Para gerar o APK via linha de comando no macOS usando o JBR do Android Studio:
```bash
export JAVA_HOME="/Applications/Android Studio.app/Contents/jbr/Contents/Home"
cd android && ./gradlew assembleDebug
cp app/build/outputs/apk/debug/app-debug.apk ../Metronomo-Didatico.apk
```
Para abrir no Android Studio e rodar no emulador/aparelho:
```bash
npm run android
# ou abrir diretamente a pasta android/ no Android Studio
```

### Validação / Testes Automatizados Atuais
Não há suíte de testes unitários ou E2E configurada no `package.json` atualmente. A validação rápida usada após cada edição em `www/index.html` verifica sintaxe JS e integridade dos IDs referenciados no DOM:
```bash
node -e "
const fs = require('fs');
const html = fs.readFileSync('www/index.html', 'utf8');
const scripts = [...html.matchAll(/<script\b[^>]*>([\s\S]*?)<\/script>/gi)].map(m => m[1]).filter(s => s.trim());
new Function(scripts[0]);
const ids = [...html.matchAll(/getElementById\(['\"]([^'\"]+)['\"]\)/g)].map(m => m[1]);
const missing = [...new Set(ids)].filter(id => !html.includes('id=\"' + id + '\"') && !html.includes(\"id='\" + id + \"'\"));
console.log('JS syntax OK. Checked IDs:', [...new Set(ids)].length, 'Missing:', missing);
"
```
*(Nota: 7 IDs legados aparecem como ausentes nesse script — `guide-title`, `guide-fraction`, `guide-desc`, `guide-tip`, `guide-bars`, `beat-duration-label`, `setup-catalog-section` — e já possuem checagem de nulidade no código JS.)*

### Deploy Web e Release no GitHub
- **Web (GitHub Pages):** automático ao fazer `git push origin main` (`.github/workflows/pages.yml` publica `www/`).
- **Release Android:** criar tag (ex.: `v1.0.6`), publicar release e anexar `Metronomo-Didatico.apk` via `gh release create` + `gh release upload`.

---

## 5. Decisões Tomadas e o Motivo

1. **Aplicação em arquivo único (`www/index.html`) com Web Audio API nativa:**
   - **Motivo:** Zero pipeline de build/bundler, carregamento instantâneo no WebView do Capacitor e facilidade para prototipar/compartilhar como HTML standalone. Todo o áudio (cliques, subdivisões e percussão) é sintetizado via Web Audio API sem arquivos `.mp3`/`.wav` externos.
2. **Correção nativa de margens em `MainActivity.java` (`WindowInsetsCompat`):**
   - **Motivo:** No Android 15 (`targetSdkVersion = 35`, testado em Samsung S24 FE), o modo *edge-to-edge* é imposto pelo sistema e fazia o WebView desenhar por baixo da barra de status e gestos. Aplicar `ViewCompat.setOnApplyWindowInsetsListener` com `WindowInsetsCompat.Type.systemBars() | WindowInsetsCompat.Type.displayCutout()` resolve o conflito nativamente em qualquer aparelho.
3. **Layout Material 3 mobile-first travado em `100dvh` (sem rolagem):**
   - **Motivo:** Evita que a tela suba/desça ao tocar rápido em botões no celular. Nas abas *Figuras Rítmicas* e *Dedos da Mão*, o `body` usa `h-[100dvh] overflow-hidden`; apenas na aba *Partitura* a rolagem vertical é liberada (`overflow: auto`).
4. **Menus dropdown abrindo para cima (`bottom-full`):**
   - **Motivo:** Os seletores de *Compasso*, *Figura*, *Playlists* e *Configurações* ficam na metade inferior da tela; abrir para cima com `max-h-[52dvh]`/`55dvh` impede que sejam cortados na base do celular.
5. **Abas de modo na barra inferior fixa (`<nav class="sticky bottom-0">`) + botão `Início` na Partitura:**
   - **Motivo:** Deixa o topo 100% limpo para o palco visual principal e garante que o usuário nunca fique "preso" ao abrir partituras longas.
6. **Reset seletivo ao trocar de aba:**
   - **Motivo:** *Figuras Rítmicas* e *Dedos da Mão* são representações diferentes do mesmo estudo, então compartilham o mesmo estado ativo sem interromper a reprodução. Ao entrar ou sair de *Partitura*, o metrônomo para (`stopMetronome()`) e zera o compasso atual (`currentMeasureIdx = 0`) para não misturar estados.
7. **Contagem `1 e i a` (substituindo `&` por `i` apenas na exibição):**
   - **Motivo:** Mais natural para leitura didática em português. Internamente, `ev.count` mantém `'&'` para preservar compatibilidade com mapeamento de cores e slots dos dedos; `formatSyllable()` faz a conversão visual `.replace(/&/g, 'i')`.
8. **Toque duplo no cartão do tempo (`T1..Tn`):**
   - **Motivo:** Agiliza a edição por tempo no celular — um toque seleciona o tempo; dois toques rápidos (< 380ms) ativam o modo *Por tempo* e já abrem `#figure-dropdown-menu`.
9. **Marca d'água em PNG transparente embutido + filtro no Modo Noturno:**
   - **Motivo:** A imagem original era JPEG com fundo branco, gerando um quadrado branco no tema escuro. Foi convertida para PNG transparente (`440×440`) e recebe `filter: invert(1) hue-rotate(180deg) brightness(1.15)` no modo noturno. O LED central usa opacidade `~88%` (`beatColor.hex + 'E0'`) para deixá-la sutilmente visível atrás das figuras.
10. **Ícone do app 3D sem texto:**
    - **Motivo:** Texto pequeno em ícones de launcher fica ilegível no Android; o logotipo foi remodelado em 3D fiel ao original, com margem generosa (~20%) para não cortar em máscaras adaptativas redondas/squircle.
11. **Playlists Personalizadas em `localStorage` (`metronomo_custom_playlists_v1`):**
    - **Motivo:** Permite salvar/recarregar estudos completos offline sem depender de backend.

---

## 6. Problemas Conhecidos e Pontos de Atenção

- **Dependência externa do Tailwind CSS (risco offline):** `www/index.html` carrega `<script src="https://www.gstatic.com/antigravity/web/dev/tailwindcss.min.js"></script>`. **[Não verificado em modo avião no celular]** — se o aparelho abrir o APK completamente offline sem cache do WebView, os estilos utilitários do Tailwind podem não carregar. Recomenda-se fortemente compilar/embutir o CSS localmente.
- **Alterações pendentes no Git:** `www/index.html` (mudanças da `v1.0.6`), `android/build.gradle`, `android/gradle/wrapper/gradle-wrapper.properties` e `android/settings.gradle` estão modificados sem commit, e `android/.idea/` + `android/gradle/gradle-daemon-jvm.properties` estão *untracked*.
- **`.gitignore` incompleto para Android Studio:** `android/.idea/` não está listado no `.gitignore` da raiz (convém adicionar antes de commitar).
- **Compatibilidade Gradle 9:** O build com Gradle 8.13 emite avisos de recursos depreciados (incompatíveis com Gradle 9.0), mas compila normalmente (`BUILD SUCCESSFUL`).
- **APK apenas em modo Debug:** O `Metronomo-Didatico.apk` atual é `app-debug.apk` (assinado com chave debug padrão). Para publicação na Google Play Store, será necessário gerar keystore de release e `assembleRelease`/`bundleRelease`.
- **iOS ainda não configurado nem testado:** **[Não verificado]** — o projeto ainda não passou por `npx cap add ios` nem build no Xcode; comportamento de áudio (Web Audio API com chave de mudo do iOS) e safe-area no iPhone precisam ser validados em dispositivo real.
- **IDs legados no JS:** Existem 7 `getElementById(...)` de elementos removidos em refatorações anteriores (`guide-*`, `beat-duration-label`, `setup-catalog-section`), todos protegidos por `if (el)` — não quebram o app, mas podem ser limpos em uma refatoração futura.
- **Layout de Tablet:** O layout atual foi otimizado prioritariamente para celulares; o usuário já mencionou planos de criar uma adaptação dedicada para tablets no futuro.

---

## 7. Próximos Passos Sugeridos
1. **Limpar `.gitignore` e publicar `v1.0.6`:**
   - Adicionar `android/.idea/` ao `.gitignore`.
   - Revisar se deseja manter o upgrade do Gradle (`8.13` / AGP `8.13.2`) no commit.
   - Commitar `www/index.html`, dar `git push origin main`, criar tag `v1.0.6` e publicar a Release no GitHub anexando `Metronomo-Didatico.apk`.
2. **Tornar o app 100% offline:** Substituir o `<script>` remoto do Tailwind CSS por CSS compilado localmente (ou bundle em `www/`), eliminando dependência de internet no APK.
3. **Adicionar suporte a iOS / iPadOS:** Rodar `npx cap add ios`, configurar ícones/launch screen no Xcode, testar Web Audio API no Safari/WKWebView e validar safe-area em iPhones com notch/Dynamic Island.
4. **Versão dedicada para Tablets:** Aproveitar telas largas (ex.: exibir palco principal + grade de tempos + controles lado a lado ou partitura expandida sem rolagem excessiva).
5. **Organização de código e testes:** Se `www/index.html` (~3.700 linhas) continuar crescendo, avaliar modularização (ex.: Vite + ES modules gerando `www/`) e testes automatizados para o parser MusicXML e o agendador rítmico.
6. **Build de produção (Play Store):** Configurar assinatura release (`signingConfigs`) e `versionCode`/`versionName` em `android/app/build.gradle`.
