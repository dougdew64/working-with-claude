# price-cache

The checkout pages ask for prices many times a second, and the pricing service takes about two
seconds to answer, so this small service sits in front of it and remembers its answers. Prices
are set by the merchandising team and change during the day.

`GET /price/:sku` returns `{ "sku", "cents" }`. The pricing service's address is in `PRICES_URL`
(default `http://localhost:4000`).

Run: `npm start` (port 3001). Tests: `npm test`.
