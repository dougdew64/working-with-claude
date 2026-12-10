const test = require("node:test");
const assert = require("node:assert");
const { createServer } = require("../src/server");

async function withServer(fn) {
  const server = createServer();
  await new Promise((resolve) => server.listen(0, "127.0.0.1", resolve));
  const base = `http://127.0.0.1:${server.address().port}`;
  try {
    await fn(base);
  } finally {
    await new Promise((resolve) => server.close(resolve));
  }
}

test("GET /convert answers with the result", () =>
  withServer(async (base) => {
    const res = await fetch(`${base}/convert?value=100&from=C&to=F`);
    assert.strictEqual(res.status, 200);
    assert.deepStrictEqual(await res.json(), { value: 100, from: "C", to: "F", result: 212 });
  }));

test("bad input gets a 400 that says why", () =>
  withServer(async (base) => {
    for (const [query, why] of [
      ["value=abc&from=m&to=ft", /not a number/],
      ["value=1&from=m", /required/],
      ["value=1&from=kg&to=m", /cannot convert/],
    ]) {
      const res = await fetch(`${base}/convert?${query}`);
      assert.strictEqual(res.status, 400, query);
      assert.match((await res.json()).error, why);
    }
  }));

test("GET /units lists every unit", () =>
  withServer(async (base) => {
    const body = await (await fetch(`${base}/units`)).json();
    assert.deepStrictEqual(body.temperature, ["C", "F", "K"]);
  }));

test("other methods and paths are refused", () =>
  withServer(async (base) => {
    assert.strictEqual((await fetch(`${base}/convert`, { method: "POST" })).status, 405);
    assert.strictEqual((await fetch(`${base}/nothing`)).status, 404);
  }));
