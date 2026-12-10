# Debug bridge

A small VS Code extension that lets Claude see what the debugger shows. Claude can't see a debug
session on its own; this extension writes the stack and the selected frame's local variables to
`.vscode/debug-state.json` at every stop, and `stopped: false` when execution continues.

The bootstrap offers to install it (step 4a). By hand: `code --install-extension debug-bridge.vsix`,
or **Extensions: Install from VSIX...** in the Command Palette. **Claude sees the debugger** appears
at the left of the status bar when it is active; if it doesn't, run **Developer: Reload Window**.

`extension.js` collects from the debugger; `state.js` builds the file's contents and is tested by
`test-state.js`; `build.sh` runs the tests and packages `debug-bridge.vsix`. Rebuild and commit the
`.vsix` after changing any of them. The design follows HRW's debugger bridge, without its
HRW-specific parts.
