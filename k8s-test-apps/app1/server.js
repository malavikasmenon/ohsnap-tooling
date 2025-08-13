
const http = require('http');
const port = process.env.PORT || 5123;
http.createServer((req, res) => {
  res.end("Hello from App 1 \n");
}).listen(port);