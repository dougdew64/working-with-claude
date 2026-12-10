const test = require("node:test");
const assert = require("node:assert");
const { parseDelay } = require("../src/parse");

test("parses minutes", () => {
  assert.strictEqual(parseDelay("in 10m"), 600000);
});

test("parses hours", () => {
  assert.strictEqual(parseDelay("in 2h"), 7200000);
});

test("rejects nonsense", () => {
  assert.strictEqual(parseDelay("tomorrow-ish"), null);
});
