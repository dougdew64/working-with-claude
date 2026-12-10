// Stock on hand, and reservations against it.
const stock = new Map();

function setStock(sku, count) {
  stock.set(sku, count);
}

async function audit(message) {
  // Stands in for a write to the audit service.
  await new Promise((resolve) => setTimeout(resolve, 5));
}

async function reserve(sku) {
  const left = stock.get(sku) ?? 0;
  if (left <= 0) throw new Error(`${sku} is sold out`);
  await audit(`reserve ${sku}`);
  stock.set(sku, left - 1);
}

module.exports = { setStock, reserve, stockOf: (sku) => stock.get(sku) };
