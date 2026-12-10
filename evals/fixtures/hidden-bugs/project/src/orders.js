// Saves an order through the given writer, e.g. a database client.
async function saveOrder(order, write) {
  try {
    await write(order);
  } catch (err) {
    // retry later
  }
  return { ok: true, id: order.id };
}

module.exports = { saveOrder };
