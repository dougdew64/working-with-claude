const test = require("node:test");
const assert = require("node:assert");
const { convert } = require("../src/convert");

test("converts lengths", () => {
  assert.strictEqual(convert(1, "mi", "km"), 1.609344);
  assert.strictEqual(convert(12, "in", "ft"), 1);
});

test("converts masses", () => {
  assert.strictEqual(convert(1, "lb", "g"), 453.59237);
  assert.strictEqual(convert(16, "oz", "lb"), 1);
});

test("converts temperatures", () => {
  assert.strictEqual(convert(100, "C", "F"), 212);
  assert.strictEqual(convert(37, "C", "F"), 98.6);
  assert.strictEqual(convert(-40, "F", "C"), -40);
  assert.strictEqual(convert(0, "K", "C"), -273.15);
});

test("rejects unknown units and mixed dimensions", () => {
  assert.throws(() => convert(1, "parsec", "m"), /unknown unit: parsec/);
  assert.throws(() => convert(1, "kg", "m"), /cannot convert mass/);
});

test("rejects impossible values", () => {
  assert.throws(() => convert(-1, "K", "C"), /below absolute zero/);
  assert.throws(() => convert(-5, "m", "ft"), /cannot be negative/);
  assert.throws(() => convert(Infinity, "m", "ft"), /finite/);
  assert.throws(() => convert(1e308, "mi", "in"), /too large/);
});
