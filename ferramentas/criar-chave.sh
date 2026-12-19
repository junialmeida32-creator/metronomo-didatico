#!/bin/bash
# Cria a chave definitiva do app. Rode uma única vez, no Terminal.
set -euo pipefail
source "$(dirname "$0")/ambiente.sh"

if [ -e "$NOVA" ] || [ -e "$PONTE" ]; then
  echo "Já existe uma chave em $PASTA. Nada foi alterado."
  exit 1
fi
[ -f "$HOME/.android/debug.keystore" ] || { echo "Não achei a chave atual em ~/.android/debug.keystore."; exit 1; }

echo "Escolha a senha da chave definitiva (mínimo de 10 caracteres)."
echo "Ela não aparece enquanto você digita. Guarde-a: não há como recuperar."
read -rsp "Senha: " SENHA; echo
read -rsp "Repita a senha: " REPETIDA; echo
[ "$SENHA" = "$REPETIDA" ] || { echo "As senhas são diferentes. Nada foi criado."; exit 1; }
[ "${#SENHA}" -ge 10 ] || { echo "Senha curta demais. Nada foi criado."; exit 1; }
export SENHA

umask 077
mkdir -p "$PASTA"
TEMP="$(mktemp -d "$PASTA/.criando.XXXXXX")"
trap 'rm -rf "$TEMP"' EXIT

keytool -genkeypair -keystore "$TEMP/nova" -storetype PKCS12 -alias metronomo \
  -keyalg RSA -keysize 4096 -validity 18250 -dname "CN=Metronomo Didatico" \
  -storepass:env SENHA -keypass:env SENHA 2>/dev/null
cp "$HOME/.android/debug.keystore" "$TEMP/antiga"
apksigner rotate --out "$TEMP/ponte" \
  --old-signer --ks "$TEMP/antiga" --ks-key-alias androiddebugkey --ks-pass pass:android \
  --new-signer --ks "$TEMP/nova" --ks-key-alias metronomo --ks-pass env:SENHA

# Só assume o nome final depois que tudo deu certo
mv "$TEMP/antiga" "$ANTIGA"
mv "$TEMP/ponte" "$PONTE"
mv "$TEMP/nova" "$NOVA"

echo
echo "Pronto. Os três arquivos estão em: $PASTA"
echo "Copie essa pasta inteira para um lugar seguro fora deste Mac, e guarde a senha."
