#!/usr/bin/env python3
"""Write Formula/nib.rb: every platform gets the newest release that has a file for it.

Usage: update_formula.py [REPOSITORY]     default: getnib/nib

A release may come without files for one system, or get them later. The others do not wait for it: Linux can be at a
newer version than macOS. Drafts, test releases and anything newer than the release marked "latest" are left out, and
no platform goes back to an older version than the formula has now.
"""
import json, os, pathlib, re, sys, urllib.request

FORMULA = pathlib.Path(__file__).resolve().parent.parent / "Formula/nib.rb"
PLATFORMS = {
    "macos": [("arm", "aarch64-apple-darwin"), ("intel", "x86_64-apple-darwin")],
    "linux": [("arm", "aarch64-unknown-linux-gnu"), ("intel", "x86_64-unknown-linux-gnu")],
}


def fetch(url):
    head = {"User-Agent": "homebrew-tap"}
    if os.environ.get("GH_TOKEN") and url.startswith("https://api.github.com/"):
        head["Authorization"] = "Bearer " + os.environ["GH_TOKEN"]
    with urllib.request.urlopen(urllib.request.Request(url, headers=head), timeout=60) as r:
        return r.read().decode()


def number(tag):
    m = re.fullmatch(r"v?(\d+)\.(\d+)\.(\d+)", tag)
    return tuple(map(int, m.groups())) if m else None


def newest_files(repo):
    """{target: (version, url, sha256)}"""
    api = f"https://api.github.com/repos/{repo}/releases"
    latest = number(json.loads(fetch(api + "/latest"))["tag_name"])
    releases = [r for r in json.loads(fetch(api + "?per_page=100"))
                if not r["draft"] and not r["prerelease"] and number(r["tag_name"]) and number(r["tag_name"]) <= latest]
    found = {}
    wanted = {t for system in PLATFORMS.values() for _, t in system}
    for r in sorted(releases, key=lambda r: number(r["tag_name"]), reverse=True):
        files = {a["name"]: a["browser_download_url"] for a in r["assets"]}
        ver = ".".join(map(str, number(r["tag_name"])))
        here = {t: f"nib-v{ver}-{t}.tar.gz" for t in wanted - found.keys()}
        here = {t: f for t, f in here.items() if f in files}
        if here and "SHA256SUMS.txt" in files:
            sums = dict(reversed(l.split()) for l in fetch(files["SHA256SUMS.txt"]).splitlines() if len(l.split()) == 2)
            for t, f in here.items():
                if re.fullmatch(r"[0-9a-f]{64}", sums.get(f, "")):  # a file without its checksum is not ready yet
                    found[t] = (ver, files[f], sums[f])
        if len(found) == len(wanted):
            break
    missing = wanted - found.keys()
    if missing:
        sys.exit("no release has a file for " + ", ".join(sorted(missing)))
    return found


def versions(formula):
    """{target: version} of a formula, old or new form."""
    return dict(reversed(m) for m in re.findall(r"/nib-v([0-9.]+)-([a-z0-9_-]+)\.tar\.gz", formula))


def render(found):
    out = ['class Nib < Formula',
           '  desc "Minimal coding-agent harness: one binary, one bash tool, editable transcripts, cost meter"',
           '  homepage "https://github.com/getnib/nib"',
           '  license "MIT"', '']
    for system, cpus in PLATFORMS.items():
        out.append(f"  on_{system} do")
        for cpu, target in cpus:
            ver, url, sha = found[target]
            out += [f"    on_{cpu} do", f'      version "{ver}"', f'      url "{url}"', f'      sha256 "{sha}"', "    end"]
        out += ["  end", ""]
    out += ["  def install", '    bin.install "nib"', "  end", "", "  test do",
            '    assert_match version.to_s, shell_output("#{bin}/nib --version")', "  end", "end", ""]
    return "\n".join(out)


def main():
    found = newest_files(sys.argv[1] if len(sys.argv) > 1 else "getnib/nib")
    before = FORMULA.read_text()
    for target, old in versions(before).items():
        if target in found and number(found[target][0]) < number(old):
            sys.exit(f"{target} would go back from {old} to {found[target][0]}, nothing changed")
    after = render(found)
    if after == before:
        print("nothing new")
        return
    FORMULA.write_text(after)
    print("nib " + ", ".join(f"{v} ({' and '.join(sorted(t for t in found if found[t][0] == v))})"
                             for v in sorted({f[0] for f in found.values()}, key=number, reverse=True)))


if __name__ == "__main__":
    main()
