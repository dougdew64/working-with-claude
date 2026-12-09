const { test, before, after, beforeEach } = require("node:test");
const assert = require("node:assert");
const http = require("node:http");
const request = require("supertest");
const app = require("../src/app");
const cache = require("../src/cache");
const { extract } = require("../src/preview");

// A tiny local site to fetch from, so the tests don't need the internet.
let site;
let siteUrl;
let hits = 0;

before(async () => {
  site = http.createServer((req, res) => {
    hits++;
    res.setHeader("content-type", "text/html");
    res.end('<html><head><title>Hello</title><meta name="description" content="A page"></head></html>');
  });
  await new Promise((resolve) => site.listen(0, resolve));
  siteUrl = `http://localhost:${site.address().port}/page`;
});

after(() => site.close());

beforeEach(() => {
  cache.clear();
  hits = 0;
});

test("extracts title and description", () => {
  const out = extract('<title>Hi</title><meta name="description" content="Desc">');
  assert.strictEqual(out.title, "Hi");
  assert.strictEqual(out.description, "Desc");
});

test("requires a url", async () => {
  const res = await request(app).get("/preview");
  assert.strictEqual(res.status, 400);
});

test("returns a preview", async () => {
  const res = await request(app).get("/preview").query({ url: siteUrl });
  assert.strictEqual(res.status, 200);
  assert.strictEqual(res.body.title, "Hello");
  assert.strictEqual(res.body.description, "A page");
});

test("caches previews", async () => {
  await request(app).get("/preview").query({ url: siteUrl });
  await request(app).get("/preview").query({ url: siteUrl });
  assert.strictEqual(hits, 1);
});
