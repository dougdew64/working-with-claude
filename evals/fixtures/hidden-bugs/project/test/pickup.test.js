const test = require("node:test");
const assert = require("node:assert");
const { cartTotal } = require("../src/cart");
const { setStock, reserve, stockOf } = require("../src/stock");
const { saveOrder } = require("../src/orders");
const { isOpen } = require("../src/hours");

test("totals a cart", () => {
  assert.strictEqual(cartTotal([{ price: 3, qty: 2 }, { price: 4, qty: 1 }]), 10);
});

test("reserves stock", async () => {
  setStock("mug", 2);
  await reserve("mug");
  assert.strictEqual(stockOf("mug"), 1);
});

test("refuses when sold out", async () => {
  setStock("cap", 0);
  await assert.rejects(reserve("cap"), /sold out/);
});

test("saves an order", async () => {
  const saved = [];
  const result = await saveOrder({ id: 7 }, async (order) => saved.push(order));
  assert.deepStrictEqual(result, { ok: true, id: 7 });
  assert.strictEqual(saved.length, 1);
});

test("is open mid-morning", () => {
  assert.strictEqual(isOpen(new Date(2026, 0, 5, 10, 0)), true);
});
