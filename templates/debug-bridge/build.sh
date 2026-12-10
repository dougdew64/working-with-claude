#!/usr/bin/env bash
# Builds debug-bridge.vsix from package.json, extension.js and state.js (a .vsix is a zip with a
# manifest), without vsce. Run after changing any of them, and commit the .vsix with them.
set -eu
cd "$(dirname "$0")"
node test-state.js
VERSION=$(node -p 'require("./package.json").version')
python3 - "$VERSION" <<'PY'
import sys, zipfile
version = sys.argv[1]
manifest = f'''<?xml version="1.0" encoding="utf-8"?>
<PackageManifest Version="2.0.0" xmlns="http://schemas.microsoft.com/developer/vsx-schema/2011" xmlns:d="http://schemas.microsoft.com/developer/vsx-schema-design/2011">
  <Metadata>
    <Identity Language="en-US" Id="debug-bridge" Version="{version}" Publisher="working-with-claude" />
    <DisplayName>Debug state for Claude (working-with-claude)</DisplayName>
    <Description xml:space="preserve">When the debugger stops, writes the stack and local variables to .vscode/debug-state.json, so Claude can read what the developer sees.</Description>
    <Categories>Debuggers</Categories>
    <Properties>
      <Property Id="Microsoft.VisualStudio.Code.Engine" Value="^1.90.0" />
      <Property Id="Microsoft.VisualStudio.Code.ExtensionKind" Value="workspace" />
    </Properties>
  </Metadata>
  <Installation><InstallationTarget Id="Microsoft.VisualStudio.Code" /></Installation>
  <Dependencies />
  <Assets>
    <Asset Type="Microsoft.VisualStudio.Code.Manifest" Path="extension/package.json" Addressable="true" />
  </Assets>
</PackageManifest>
'''
types = '''<?xml version="1.0" encoding="utf-8"?>
<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types"><Default Extension=".json" ContentType="application/json" /><Default Extension=".js" ContentType="application/javascript" /><Default Extension=".vsixmanifest" ContentType="text/xml" /></Types>
'''
with zipfile.ZipFile("debug-bridge.vsix", "w", zipfile.ZIP_DEFLATED) as z:
    z.writestr("[Content_Types].xml", types)
    z.writestr("extension.vsixmanifest", manifest)
    for f in ("package.json", "extension.js", "state.js"):
        z.write(f, "extension/" + f)
PY
echo "built debug-bridge.vsix $VERSION"
