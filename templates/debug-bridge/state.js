// Builds the debug-state payload Claude reads. Pure, so it can be tested without VS Code.
//
// Reading rules (they are in the bootstrap's CLAUDE.md too):
// - check writtenAt and seq first: a file from an earlier stop looks just like a current one;
// - "stopped": false means nothing is paused now;
// - "variables": null means not fetched (variablesError says why); [] means fetched and empty;
// - frameCount is how many frames exist; frames may be fewer (framesTruncated).
const MAX_FRAMES = 30;
const MAX_VARIABLES = 60;
const MAX_VALUE = 300;

function clip(text) {
  const s = String(text ?? "");
  return s.length > MAX_VALUE ? s.slice(0, MAX_VALUE) + "…" : s;
}

function build({ seq, now, stopped, session, reason, threadId, frames, totalFrames, selectedFrameId,
  scopeName, variables, variablesError }) {
  const base = { version: 1, seq, writtenAt: new Date(now).toISOString(), writtenAtMs: now, stopped: !!stopped };
  if (!stopped) return base;
  const all = frames ?? [];
  const shown = all.slice(0, MAX_FRAMES).map((f) => ({
    id: f.id,
    name: f.name,
    file: f.source?.path ?? f.source?.name ?? null,
    line: f.line ?? null,
    column: f.column ?? null,
  }));
  const selected = shown.find((f) => f.id === selectedFrameId) ?? shown[0] ?? null;
  const vars = variables === null || variables === undefined ? null : variables;
  return {
    ...base,
    session: session ?? null,
    reason: reason ?? null,
    threadId: threadId ?? null,
    location: selected ? { file: selected.file, line: selected.line, function: selected.name } : null,
    selectedFrameIsTop: !!(selected && shown[0] && selected.id === shown[0].id),
    frameCount: typeof totalFrames === "number" ? totalFrames : all.length,
    frames: shown,
    framesTruncated: (typeof totalFrames === "number" ? totalFrames : all.length) > shown.length,
    scope: scopeName ?? null,
    variables: vars === null ? null
      : vars.slice(0, MAX_VARIABLES).map((v) => ({ name: v.name, value: clip(v.value), type: v.type ?? null })),
    variablesTruncated: vars !== null && vars.length > MAX_VARIABLES,
    variablesError: vars === null ? (variablesError ?? "not fetched") : null,
  };
}

module.exports = { build, MAX_FRAMES, MAX_VARIABLES };
