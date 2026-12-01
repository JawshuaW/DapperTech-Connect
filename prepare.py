"""Restore the pinned upstream repository and apply the verified DapperTech overlay."""
from pathlib import Path
import hashlib, json, shutil, subprocess

HERE = Path(__file__).resolve().parent
DEST = HERE / 'upstream'
COMMIT = '95cca3f661f635b3cc85c04935fe8d96d8f432ef'
URL = 'https://github.com/rustdesk/rustdesk.git'

def run(*args, cwd=None):
    subprocess.run(args, cwd=cwd, check=True)

if not DEST.exists():
    run('git', 'init', str(DEST))
    run('git', 'remote', 'add', 'origin', URL, cwd=DEST)
    run('git', 'fetch', '--depth=1', 'origin', COMMIT, cwd=DEST)
    run('git', 'checkout', '--detach', COMMIT, cwd=DEST)
else:
    head = subprocess.check_output(['git', 'rev-parse', 'HEAD'], cwd=DEST, text=True).strip()
    if head != COMMIT:
        raise SystemExit('Wrong upstream revision. Use a fresh build-kit folder.')
run('git', 'submodule', 'update', '--init', '--recursive', cwd=DEST)
manifest = json.loads((HERE / 'overlay-manifest.json').read_text())
for rel, digest in manifest.items():
    source = HERE / 'overlay' / rel
    if hashlib.sha256(source.read_bytes()).hexdigest() != digest:
        raise SystemExit('Overlay checksum mismatch: ' + rel)
    target = DEST / rel
    target.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(source, target)
if not (DEST / 'libs/hbb_common/Cargo.toml').is_file():
    raise SystemExit('Required upstream submodule missing.')
print('DapperTech overlay applied to ' + str(DEST))
