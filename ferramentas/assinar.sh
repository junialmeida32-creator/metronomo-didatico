#!/bin/bash
# Gera o APK final, assinado com a chave definitiva. Pede a senha.
set -euo pipefail
source "$(dirname "$0")/ambiente.sh"
cd "$(dirname "$0")/.."
SAIDA="${1:-Metronomo-Didatico.apk}"

for arquivo in "$ANTIGA" "$NOVA" "$PONTE"; do
  [ -f "$arquivo" ] || { echo "Falta o arquivo $arquivo."; exit 1; }
done
read -rsp "Senha da chave definitiva: " SENHA; echo
export SENHA
keytool -list -keystore "$NOVA" -storepass:env SENHA >/dev/null 2>&1 || { echo "Senha incorreta."; exit 1; }

TEMP="$(mktemp -d)"
trap 'rm -rf "$TEMP"' EXIT
# Roda sem encher a tela; os detalhes só aparecem se algo falhar
quieto() { "$@" >"$TEMP/detalhes" 2>&1 || { cat "$TEMP/detalhes"; echo "Algo falhou. Nenhum APK foi gerado."; exit 1; }; }

echo "Gerando o app..."
quieto env -u SENHA npm run sync
quieto env -u SENHA ./android/gradlew -p android assembleRelease
quieto "$FERRAMENTAS_ANDROID/zipalign" -f -p 4 android/app/build/outputs/apk/release/app-release-unsigned.apk "$TEMP/app.apk"
# Android 9 ou mais novo reconhece a chave nova pela ponte; os anteriores seguem com a antiga
quieto apksigner sign --v4-signing-enabled false --rotation-min-sdk-version 28 --lineage "$PONTE" \
  --ks "$ANTIGA" --ks-key-alias androiddebugkey --ks-pass pass:android \
  --next-signer --ks "$NOVA" --ks-key-alias metronomo --ks-pass env:SENHA "$TEMP/app.apk"
quieto apksigner verify "$TEMP/app.apk"
mv "$TEMP/app.apk" "$SAIDA"
echo "Pronto: $SAIDA, versão $(node -p "require('./package.json').version")"
