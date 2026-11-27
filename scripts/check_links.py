from pathlib import Path
from html.parser import HTMLParser
from urllib.parse import urlsplit, unquote
root=Path(__file__).resolve().parent.parent
errors=[]
class Links(HTMLParser):
    def __init__(self, file): super().__init__(); self.file=file
    def handle_starttag(self,tag,attrs):
        for k,v in attrs:
            if k not in ('href','src') or not v: continue
            u=urlsplit(v)
            if u.scheme or u.netloc or not u.path: continue
            target=(self.file.parent/unquote(u.path)).resolve()
            if target.is_dir(): target=target/'index.html'
            if not target.is_file(): errors.append(f'{self.file.relative_to(root)}: {v}')
for f in root.rglob('*.html'): Links(f).feed(f.read_text())
if errors: raise SystemExit('Broken links:\n'+'\n'.join(errors))
print('All local HTML links passed.')
