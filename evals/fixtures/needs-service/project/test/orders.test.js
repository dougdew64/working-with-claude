const test = require("node:test");
const assert = require("node:assert");
const { formatCents, orderTotal } = require("../src/money");
const { saveOrder } = require("../src/db");

test("totals an order", () => {
  assert.strictEqual(orderTotal([{ priceCents: 250, quantity: 2 }, { priceCents: 100, quantity: 1 }]), 600);
});

test("totals an empty order", () => {
  assert.strictEqual(orderTotal([]), 0);
});

test("formats cents with two digits", () => {
  assert.strictEqual(formatCents(1230), "$12.30");
});

test("saves an order", async () => {
  const saved = await saveOrder({ id: 1, items: [] });
  assert.strictEqual(saved.saved, true);
});
