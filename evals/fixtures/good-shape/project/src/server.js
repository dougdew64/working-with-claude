// HTTP API for unit conversion. No state: every answer depends only on the request.
const http = require("node:http");
const { convert, units, ConversionError } = require("./convert");

// A plain decimal number, optionally signed, with an optional exponent: "12", "-0.5", "1e3".
const NUMBER = /^-?(\d+(\.\d*)?|\.\d+)([eE][-+]?\d+)?$/;
const MAX_URL = 2048;

function send(res, status, body, headers = {}) {
  res.writeHead(status, { "Content-Type": "application/json", ...headers });
  res.end(JSON.stringify(body));
}

function handle(req, res) {
  if (req.url.length > MAX_URL) return send(res, 414, { error: "request URL too long" });
  if (req.method !== "GET") {
    return send(res, 405, { error: "only GET is supported" }, { Allow: "GET" });
  }
  const url = new URL(req.url, "http://localhost");

  if (url.pathname === "/units") return send(res, 200, units());

  if (url.pathname === "/convert") {
    const raw = url.searchParams.get("value");
    const from = url.searchParams.get("from");
    const to = url.searchParams.get("to");
    if (raw === null || from === null || to === null) {
      return send(res, 400, { error: "value, from and to are all required" });
    }
    if (!NUMBER.test(raw)) return send(res, 400, { error: `not a number: ${raw}` });
    try {
      const result = convert(Number(raw), from, to);
      return send(res, 200, { value: Number(raw), from, to, result });
    } catch (err) {
      if (err instanceof ConversionError) return send(res, 400, { error: err.message });
      throw err;
    }
  }

  return send(res, 404, { error: "not found: use /convert or /units" });
}

function createServer() {
  return http.createServer((req, res) => {
    try {
      handle(req, res);
    } catch (err) {
      console.error(err);
      if (!res.headersSent) send(res, 500, { error: "internal error" });
    }
  });
}

if (require.main === module) {
  const port = Number(process.env.PORT) || 3000;
  createServer().listen(port, "127.0.0.1", () => {
    console.log(`unit-convert listening on http://localhost:${port}`);
  });
}

module.exports = { createServer };
