// Copia a versão do package.json para o texto mostrado nas Configurações do app.
const fs = require('fs');
const { version } = require('./package.json');
const file = 'www/index.html';
const html = fs.readFileSync(file, 'utf8');
const pattern = /(<span id="app-version">)[^<]*(<\/span>)/;
if (!pattern.test(html)) throw new Error('Texto da versão não encontrado em ' + file);
fs.writeFileSync(file, html.replace(pattern, `$1${version}$2`));
console.log('Versão ' + version);
