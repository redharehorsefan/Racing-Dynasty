#!/bin/bash
# Rebuilds www/index.html from src/ (style.css + app.js). app.js is the working source: the formatted bundle.
set -e
cd "$(dirname "$0")"
bun build src/app.js --minify --target browser --format esm --outfile /tmp/rd.min.js >/dev/null
python3 - <<'P'
h=open('src/head.html').read(); m=open('src/mid.html').read(); c=open('src/style.css').read(); j=open('/tmp/rd.min.js').read()
j=j.replace('</script','<\\/script')
out=h+'<style>'+c+'</style>'+m+'<script type="module">'+j+'</script></body></html>'
import os; os.makedirs('www',exist_ok=True); open('www/index.html','w').write(out); print('built',len(out)//1024,'KB')
P
