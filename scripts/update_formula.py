#!/usr/bin/env python3
"""Rewrite Formula/nib.rb for a new release. Usage: update_formula.py <version> <SHA256SUMS.txt>"""
import re, sys, pathlib

ver, sums_path = sys.argv[1], sys.argv[2]
sums = {}
for line in pathlib.Path(sums_path).read_text().splitlines():
    if line.strip():
        h, n = line.split()
        sums[n] = h

p = pathlib.Path("Formula/nib.rb")
s = p.read_text()
s = re.sub(r'^  version "[^"]+"', f'  version "{ver}"', s, flags=re.M)

def rep(m):
    name = f"nib-v{ver}-{m.group(1)}.{m.group(2)}"
    if name not in sums:
        sys.exit(f"missing checksum for {name}")
    return (f'url "https://github.com/getnib/nib/releases/download/v{ver}/{name}"\n'
            f'      sha256 "{sums[name]}"')

s2, n = re.subn(
    r'url "https://github\.com/getnib/nib/releases/download/v[^/]+/nib-v[^-]+-([a-z0-9_]+(?:-[a-z0-9_]+)+)\.(tar\.gz|zip)"\n\s+sha256 "[0-9a-f]+"',
    rep, s)
if n != 4:
    sys.exit(f"expected 4 platform URLs, rewrote {n}")
p.write_text(s2)
print(f"wrote {p} for {ver}")
