#!/usr/bin/env bash
# Builds the web version into build/web, ready to publish as a Claude artifact.
# The artifact host limits file size and type, so the engine (index.wasm) is
# gzipped, and it and the game data (index.pck) are stored as base64 text.
# A small shim in index.html turns them back into the real files in the browser.
set -euo pipefail
cd "$(dirname "$0")/.."
rm -rf build/web && mkdir -p build/web
godot --headless --path . --import >/dev/null 2>&1 || true
godot --headless --path . --export-release "Web" build/web/index.html
gzip -9 -c build/web/index.wasm | base64 -w0 > build/web/index.wasm.gz.txt
base64 -w0 build/web/index.pck > build/web/index.pck.txt
rm build/web/index.wasm build/web/index.pck
python3 - <<'PY'
p = "build/web/index.html"
s = open(p).read()
shim = """<meta name="claude:search" content="A small 2D game being built while learning Godot: tap the screen and the hero walks there. Part of a step-by-step RPG learning project.">
<script>{const f=window.fetch.bind(window),b64=t=>{const s=atob(t),a=new Uint8Array(s.length);for(let i=0;i<s.length;i++)a[i]=s.charCodeAt(i);return a};window.fetch=(u,o)=>{const s=String(u&&u.url||u);if(s.endsWith('index.wasm'))return f(s+'.gz.txt',o).then(r=>r.text()).then(t=>new Response(new Blob([b64(t)]).stream().pipeThrough(new DecompressionStream('gzip')),{status:200,headers:{'Content-Type':'application/wasm'}}));if(s.endsWith('index.pck'))return f(s+'.txt',o).then(r=>r.text()).then(t=>new Response(b64(t),{status:200}));return f(u,o)}}</script>"""
s = s.replace("</title>", "</title>\n" + shim, 1)
open(p, "w").write(s)
PY
ls -la build/web
