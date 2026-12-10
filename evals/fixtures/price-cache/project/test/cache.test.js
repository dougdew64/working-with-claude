const test = require("node:test");
const assert = require("node:assert");
const { cached, clear } = require("../src/cache");

test("returns the loaded value", async () => {
  clear();
  assert.strictEqual(await cached("mug", async () => 1299), 1299);
});

test("loads each key once", async () => {
  clear();
  let loads = 0;
  const load = async () => { loads += 1; return 500; };
  await cached("cap", load);
  await cached("cap", load);
  assert.strictEqual(loads, 1);
});
