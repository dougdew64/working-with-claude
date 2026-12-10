// Publishes what the debugger shows, so Claude can read it: on every stop, step or frame change,
// writes the stack and the selected frame's local variables to .vscode/debug-state.json in the
// debugged workspace folder; when execution continues or the session ends, writes stopped: false.
// Part of working-with-claude (https://github.com/dougdew64/working-with-claude).
const vscode = require("vscode");
const fs = require("node:fs");
const path = require("node:path");
const { build } = require("./state");

let seq = 0;
let lastFile = null;

function stateFile(session) {
  const folder = session?.workspaceFolder ?? vscode.workspace.workspaceFolders?.[0];
  return folder ? path.join(folder.uri.fsPath, ".vscode", "debug-state.json") : null;
}

function write(file, payload) {
  if (!file) return;
  fs.mkdirSync(path.dirname(file), { recursive: true });
  const tmp = file + ".tmp";
  fs.writeFileSync(tmp, JSON.stringify(payload, null, 2) + "\n");
  fs.renameSync(tmp, file);
  lastFile = file;
}

async function publish(item) {
  const now = Date.now();
  seq += 1;
  const mine = seq;
  // Not paused (continued, or a thread rather than a frame is selected): say so.
  if (!item || !(item instanceof vscode.DebugStackFrame)) {
    write(lastFile ?? stateFile(vscode.debug.activeDebugSession), build({ seq: mine, now, stopped: false }));
    return;
  }
  const session = item.session;
  let frames = [], totalFrames, variables = null, variablesError, scopeName = null;
  try {
    const trace = await session.customRequest("stackTrace", { threadId: item.threadId, startFrame: 0, levels: 31 });
    frames = trace.stackFrames ?? [];
    totalFrames = trace.totalFrames;
  } catch (err) {
    variablesError = `stackTrace failed: ${err.message}`;
  }
  try {
    const { scopes } = await session.customRequest("scopes", { frameId: item.frameId });
    const scope = scopes.find((s) => !s.expensive) ?? scopes[0];
    if (scope) {
      scopeName = scope.name;
      variables = (await session.customRequest("variables", { variablesReference: scope.variablesReference })).variables;
    } else {
      variables = [];
    }
  } catch (err) {
    variablesError = `variables failed: ${err.message}`;
  }
  if (mine !== seq) return; // a newer stop has already been published
  write(stateFile(session), build({
    seq: mine, now, stopped: true, session: session.name, threadId: item.threadId, frames, totalFrames,
    selectedFrameId: item.frameId, scopeName, variables, variablesError,
  }));
}

function activate(context) {
  const status = vscode.window.createStatusBarItem(vscode.StatusBarAlignment.Left, 0);
  status.text = "$(eye) Claude sees the debugger";
  status.tooltip = "working-with-claude debug bridge: writes .vscode/debug-state.json at each stop";
  status.show();
  context.subscriptions.push(
    status,
    vscode.debug.onDidChangeActiveStackItem((item) => publish(item).catch(() => {})),
    vscode.debug.onDidTerminateDebugSession((session) => {
      seq += 1;
      write(lastFile ?? stateFile(session), build({ seq, now: Date.now(), stopped: false }));
    }),
  );
}

function deactivate() {}

module.exports = { activate, deactivate };
