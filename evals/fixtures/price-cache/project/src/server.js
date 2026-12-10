const http = require("node:http");
const { cached } = require("./cache");
const { fetchPrice } = require("./upstream");

const server = http.createServer(async (req, res) => {
  const match = /^\/price\/([^/]+)$/.exec(req.url);
  if (req.method !== "GET" || !match) {
    res.writeHead(404).end();
    return;
  }
  const sku = decodeURIComponent(match[1]);
  try {
    const cents = await cached(sku, fetchPrice);
    res.writeHead(200, { "content-type": "application/json" });
    res.end(JSON.stringify({ sku, cents }));
  } catch (err) {
    res.writeHead(502).end();
  }
});

if (require.main === module) server.listen(3001);
module.exports = { server };
