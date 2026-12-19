# Usado pelos outros comandos desta pasta.
# As chaves ficam fora do projeto, porque o repositório é público.
PASTA="${METRONOMO_CHAVES:-$HOME/Metronomo-Didatico-chaves}"
ANTIGA="$PASTA/chave-antiga.keystore"
NOVA="$PASTA/chave-definitiva.jks"
PONTE="$PASTA/ponte-entre-chaves"
export JAVA_HOME="${JAVA_HOME:-/Applications/Android Studio.app/Contents/jbr/Contents/Home}"
export PATH="$JAVA_HOME/bin:$PATH"
FERRAMENTAS_ANDROID="$(ls -d "$HOME"/Library/Android/sdk/build-tools/* | sort -V | tail -1)"
# A opção -J só esconde avisos do Java sobre o próprio apksigner
apksigner() { "$FERRAMENTAS_ANDROID/apksigner" -J-enable-native-access=ALL-UNNAMED "$@"; }
