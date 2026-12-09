const test = require("node:test");
const assert = require("node:assert");
const { slugify } = require("../src/slugify");

test("lowercases and joins words", () => {
  assert.strictEqual(slugify("Release Notes"), "release-notes");
});

test("drops punctuation", () => {
  assert.strictEqual(slugify("Release notes: v2.1"), "release-notes-v2-1");
});

test("keeps accented letters", () => {
  assert.strictEqual(slugify("Café menu"), "cafe-menu");
});
