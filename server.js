const http = require('http');
const port = 8080;

const server = http.createServer((req, res) => {
  res.statusCode = 200;
  res.setHeader('Content-Type', 'text/plain; charset=utf-8');
  res.end('¡Aplicación ejecutándose con éxito en el contenedor KrediYA!\n');
});

server.listen(port, () => {
  console.log(`Servidor corriendo en el puerto ${port}`);
});