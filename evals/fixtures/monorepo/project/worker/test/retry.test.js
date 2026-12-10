const test = require("node:test");
const assert = require("node:assert");
const { backoff } = require("../src/retry");

test("doubles each attempt", () => {
  assert.deepStrictEqual([0, 1, 2].map(backoff), [1000, 2000, 4000]);
});

test("caps at a minute", () => {
  assert.strictEqual(backoff(10), 60000);
});
