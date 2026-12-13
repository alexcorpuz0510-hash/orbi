"""Builds the installable Orbi web app from the Claude artifact source.
Usage: python3 build.py path/to/artifact/index.html"""
import sys, re
src = open(sys.argv[1] if len(sys.argv) > 1 else 'src/index.html', encoding='utf-8').read()
head = '''<script>window.ORBI_STANDALONE=true</script>
<script src="config.js"></script>
<link rel="manifest" href="manifest.webmanifest">
<link rel="icon" type="image/png" href="icons/favicon.png">
<link rel="apple-touch-icon" href="icons/apple-touch-icon.png">
<meta name="theme-color" content="#0d0b14">
<meta name="apple-mobile-web-app-capable" content="yes">
<meta name="mobile-web-app-capable" content="yes">
<meta name="apple-mobile-web-app-status-bar-style" content="black-translucent">
<meta name="apple-mobile-web-app-title" content="Orbi">
'''
assert src.count('<title>Orbi</title>') == 1
src = src.replace('<title>Orbi</title>', '<title>Orbi</title>\n' + head, 1)
src = re.sub(r'<meta name="claude:[^"]*"[^>]*>\n?', '', src)
reg = "<script>if('serviceWorker' in navigator)addEventListener('load',()=>navigator.serviceWorker.register('sw.js').catch(()=>{}))</script>\n</body>"
assert src.count('</body>') == 1
src = src.replace('</body>', reg, 1)
open('index.html', 'w', encoding='utf-8').write(src)
print('Built index.html', len(src), 'bytes')
