// Serves the Try it page and forwards every other request to the running service, so the page
// and the service share one origin and the browser allows the page's requests. Node only, no
// dependencies. Part of the working-with-claude bootstrap; not part of the project's code.
//
//   node try-it/serve.js            then open http://localhost:4100/try-it
//   TARGET=http://localhost:8080 PORT=4200 node try-it/serve.js
const http = require("node:http");
const fs = require("node:fs");
const path = require("node:path");

const target = new URL(process.env.TARGET || "http://localhost:3000");
const port = Number(process.env.PORT || 4100);
const page = path.join(__dirname, "index.html");

http
  .createServer((req, res) => {
    if (req.url === "/try-it" || req.url === "/try-it/") {
      res.writeHead(200, { "content-type": "text/html; charset=utf-8" });
      fs.createReadStream(page).pipe(res);
      return;
    }
    const upstream = http.request(
      { host: target.hostname, port: target.port, path: req.url, method: req.method, headers: { ...req.headers, host: target.host } },
      (answer) => {
        res.writeHead(answer.statusCode, answer.headers);
        answer.pipe(res);
      },
    );
    upstream.on("error", (err) => {
      res.writeHead(502, { "content-type": "text/plain" });
      res.end(`The service at ${target.origin} did not answer (${err.code}). Is it running?`);
    });
    req.pipe(upstream);
  })
  .listen(port, () => console.log(`Try it: http://localhost:${port}/try-it  (forwarding to ${target.origin})`));
