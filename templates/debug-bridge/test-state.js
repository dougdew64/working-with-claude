// Tests the debug-state payload: node templates/debug-bridge/test-state.js
const assert = require("node:assert");
const { build, MAX_FRAMES, MAX_VARIABLES } = require("./state");

const frames = [
  { id: 7, name: "listTasks", source: { path: "/p/src/app.js" }, line: 23, column: 5 },
  { id: 8, name: "handle", source: { path: "/p/node_modules/express/lib/router/layer.js" }, line: 95 },
];
const vars = [{ name: "start", value: "10", type: "number" }, { name: "page", value: "1", type: "number" }];

const s = build({ seq: 3, now: 0, stopped: true, session: "Debug the service", threadId: 1, frames,
  totalFrames: 2, selectedFrameId: 7, scopeName: "Local", variables: vars });
assert.strictEqual(s.stopped, true);
assert.strictEqual(s.writtenAt, "1970-01-01T00:00:00.000Z");
assert.deepStrictEqual(s.location, { file: "/p/src/app.js", line: 23, function: "listTasks" });
assert.strictEqual(s.selectedFrameIsTop, true);
assert.deepStrictEqual(s.variables[0], { name: "start", value: "10", type: "number" });
assert.strictEqual(s.variablesError, null);

// A selected frame other than the top one is the location reported.
assert.strictEqual(build({ seq: 4, now: 0, stopped: true, frames, selectedFrameId: 8, variables: [] }).location.line, 95);
// null means not fetched, with a reason; [] means fetched and empty.
const notFetched = build({ seq: 5, now: 0, stopped: true, frames, variables: null, variablesError: "variables failed: x" });
assert.strictEqual(notFetched.variables, null);
assert.strictEqual(notFetched.variablesError, "variables failed: x");
assert.deepStrictEqual(build({ seq: 6, now: 0, stopped: true, frames, variables: [] }).variables, []);
// Truncation is reported, and frameCount is what exists.
const many = Array.from({ length: 40 }, (_, i) => ({ id: i, name: `f${i}`, line: i }));
const t = build({ seq: 7, now: 0, stopped: true, frames: many, totalFrames: 55,
  variables: Array.from({ length: 70 }, (_, i) => ({ name: `v${i}`, value: "x".repeat(400) })) });
assert.strictEqual(t.frames.length, MAX_FRAMES);
assert.strictEqual(t.frameCount, 55);
assert.strictEqual(t.framesTruncated, true);
assert.strictEqual(t.variables.length, MAX_VARIABLES);
assert.strictEqual(t.variablesTruncated, true);
assert.ok(t.variables[0].value.endsWith("…"));
// Not stopped: nothing else.
assert.deepStrictEqual(Object.keys(build({ seq: 8, now: 0, stopped: false })).sort(),
  ["seq", "stopped", "version", "writtenAt", "writtenAtMs"]);
console.log("state.js: all checks pass");
