const test = require("node:test");
const assert = require("node:assert");
const { enqueue, runOnce, pending } = require("../src/queue");

test("runs a job", async () => {
  const sent = [];
  enqueue({ to: "a@example.com" });
  await runOnce(async (job) => sent.push(job.to));
  assert.deepStrictEqual(sent, ["a@example.com"]);
  assert.strictEqual(pending(), 0);
});

test("keeps a failed job for another try", async () => {
  enqueue({ to: "b@example.com" });
  await runOnce(async () => { throw new Error("provider down"); });
  assert.strictEqual(pending(), 1);
});
