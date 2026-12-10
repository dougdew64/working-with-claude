// The total of a cart, in dollars. Each item has a price in dollars and a quantity.
function cartTotal(items) {
  return items.reduce((sum, item) => sum + item.price * item.qty, 0);
}

module.exports = { cartTotal };
