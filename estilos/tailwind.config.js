// Gera www/tailwind.css a partir das classes usadas em www/index.html (inclusive as criadas pelo JavaScript).
// Depois de mudar classes no index.html, rode: npm run css
module.exports = {
  content: [require('path').join(__dirname, '../www/index.html')]
};
