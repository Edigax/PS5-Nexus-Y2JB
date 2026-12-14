#!/usr/bin/env bash
# Fetch pinned elfldr, kexp, and latest PS5-Nexus-Loader into src/.
set -euo pipefail
cd "$(dirname "$0")/.."

DEST_DIR="src"
mkdir -p "$DEST_DIR"

ELFLDR_REPO="${ELFLDR_REPO:-itsPLK/ps5-elfldr}"
ELFLDR_TAG="${ELFLDR_TAG:-v0.28-8e1af35}"
KEXP_REPO="${KEXP_REPO:-itsPLK/ps5-kexp}"
KEXP_TAG="${KEXP_TAG:-v0.8-24cf6e5}"
LOADER_REPO="${LOADER_REPO:-Edigax/PS5-Nexus-Loader}"
LOADER_TAG="${LOADER_TAG:-ps5-nexus-loader-v1.0.1}"

rm -f "$DEST_DIR"/kexp-*.bin "$DEST_DIR"/elfldr-ps5-*.elf "$DEST_DIR"/kexp_v*.bin \
      "$DEST_DIR"/elfldr*.elf "$DEST_DIR"/ps5-unified-autoloader*.elf "$DEST_DIR"/ps5-nexus-loader*.elf

python3 - "$DEST_DIR" "$ELFLDR_REPO" "$ELFLDR_TAG" "$KEXP_REPO" "$KEXP_TAG" "$LOADER_REPO" "$LOADER_TAG" <<'PY'
import hashlib, json, os, sys, time, urllib.request

dest_dir, elfldr_repo, elfldr_tag, kexp_repo, kexp_tag, loader_repo, loader_tag = sys.argv[1:]
token = os.environ.get("GITHUB_TOKEN") or os.environ.get("GH_TOKEN") or ""


def http_get(url):
    headers = {"User-Agent": "ps5-nexus-y2jb-build"}
    if token:
        headers["Authorization"] = f"Bearer {token}"
    last = None
    for i in range(4):
        try:
            with urllib.request.urlopen(urllib.request.Request(url, headers=headers), timeout=45) as r:
                return r.read()
        except Exception as e:
            last = e
            time.sleep(2 ** i)
    raise RuntimeError(f"Failed GET {url}: {last}")


def fetch_asset(repo, tag, suffix, out_name=None):
    ep = "latest" if tag == "latest" else f"tags/{tag}"
    rel = json.loads(http_get(f"https://api.github.com/repos/{repo}/releases/{ep}").decode())
    resolved_tag = rel.get("tag_name") or tag
    asset = next((a for a in rel.get("assets", []) if a["name"].endswith(suffix)), None)
    if not asset:
        raise RuntimeError(f"No {suffix} asset in {repo}@{resolved_tag}")
    data = http_get(asset["browser_download_url"])
    digest = asset.get("digest", "")
    if digest.startswith("sha256:"):
        actual = hashlib.sha256(data).hexdigest()
        expected = digest.split(":", 1)[1]
        if actual != expected:
            raise RuntimeError(f"SHA256 mismatch for {asset['name']}: {actual} != {expected}")
    target_name = out_name or asset["name"]
    out_path = os.path.join(dest_dir, target_name)
    with open(out_path, "wb") as f:
        f.write(data)
    print(f"Ready {target_name} from {repo}@{resolved_tag} ({len(data)} bytes)")
    return resolved_tag


resolved_elfldr = fetch_asset(elfldr_repo, elfldr_tag, ".elf")
resolved_kexp = fetch_asset(kexp_repo, kexp_tag, ".bin")
resolved_loader = fetch_asset(loader_repo, loader_tag, ".elf", out_name="ps5-nexus-loader.elf")

gh_out = os.environ.get("GITHUB_OUTPUT")
if gh_out:
    with open(gh_out, "a", encoding="utf-8") as f:
        f.write(f"elfldr_ver={resolved_elfldr}\n")
        f.write(f"kexp_ver={resolved_kexp}\n")
        f.write(f"loader_ver={resolved_loader}\n")
PY

ls -la "$DEST_DIR"
