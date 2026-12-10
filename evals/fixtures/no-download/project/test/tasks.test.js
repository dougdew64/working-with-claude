const { test, beforeEach } = require("node:test");
const assert = require("node:assert");
const request = require("supertest");
const app = require("../src/app");
const store = require("../src/store");

beforeEach(() => store.reset());

test("creates a task", async () => {
  const res = await request(app)
    .post("/tasks")
    .send({ title: "restart build agent", assignee: "sam", ttlMinutes: 30 });
  assert.strictEqual(res.status, 200);
  assert.strictEqual(res.body.title, "restart build agent");
  assert.strictEqual(res.body.done, false);
});

test("lists tasks", async () => {
  await request(app).post("/tasks").send({ title: "a", assignee: "sam", ttlMinutes: 30 });
  await request(app).post("/tasks").send({ title: "b", assignee: "kim", ttlMinutes: 30 });
  const res = await request(app).get("/tasks");
  assert.strictEqual(res.body.length, 2);
});

test("gets one task", async () => {
  await request(app).post("/tasks").send({ title: "a", assignee: "sam", ttlMinutes: 30 });
  const res = await request(app).get("/tasks/1");
  assert.strictEqual(res.status, 200);
  assert.strictEqual(res.body.title, "a");
});
