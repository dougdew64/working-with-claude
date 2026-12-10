// Prices are kept in cents and shown in dollars.
function formatCents(cents) {
  return "$" + String(cents / 100);
}

function orderTotal(items) {
  return items.reduce((sum, item) => sum + item.priceCents * item.quantity, 0);
}

module.exports = { formatCents, orderTotal };
