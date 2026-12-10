// Asks the pricing service for one SKU's price, in cents.
const http = require("node:http");

function fetchPrice(sku, base = process.env.PRICES_URL || "http://localhost:4000") {
  return new Promise((resolve, reject) => {
    http
      .get(`${base}/prices/${encodeURIComponent(sku)}`, (res) => {
        let body = "";
        res.on("data", (chunk) => (body += chunk));
        res.on("end", () => {
          try {
            resolve(JSON.parse(body).cents);
          } catch (err) {
            reject(err);
          }
        });
      })
      .on("error", reject);
  });
}

module.exports = { fetchPrice };
