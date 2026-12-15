#!/usr/bin/env bash
# Puts this checkout's Plottery into the browser-only JupyterLite demo, by default the one in the
# plottery.org clone next to this repo (../plottery.org/jupyterlite). Commits nothing.
#   scripts/update_jupyterlite.sh                     # build a wheel from this checkout, then update
#   scripts/update_jupyterlite.sh --wheel dist/X.whl  # use an already-built wheel instead
#   scripts/update_jupyterlite.sh --lite DIR          # update a different JupyterLite site
#
# The demo holds Plottery in two places, both taken from the wheel:
#   static/pyodide/plottery_ui-*.whl         the Python package; pyodide-lock.json pins it by sha256
#   extensions/plottery_jupyter/             the labextension; jupyter-lite.json names its remoteEntry
# It also refreshes api/contents/all.json, JupyterLite's listing of files/ (the demo's notebook and
# data), so edits to files/Try.ipynb etc. show up with the right size and date.
source "$(dirname "$0")/release/common.sh"

LITE="$REPO/../plottery.org/jupyterlite"
WHEEL=""
while [[ $# -gt 0 ]]; do
  case "$1" in
    --wheel) WHEEL=$(cd "$(dirname "$2")" && pwd)/$(basename "$2"); shift 2 ;;
    --lite)  LITE=$2; shift 2 ;;
    *) echo "Usage: $0 [--wheel path/to/plottery_ui-X-py3-none-any.whl] [--lite path/to/jupyterlite]" >&2; exit 1 ;;
  esac
done
LITE=$(cd "$LITE" && pwd)

for f in jupyter-lite.json static/pyodide/pyodide-lock.json api/contents/all.json; do
  [[ -f "$LITE/$f" ]] || { echo "$LITE doesn't look like the JupyterLite site: no $f" >&2; exit 1; }
done

TOOLS=$(tools_bin)  # a venv with `build` and `packaging`, shared with the release scripts

if [[ -z "$WHEEL" ]]; then
  command -v npm >/dev/null || { echo "npm is needed to build the frontend." >&2; exit 1; }
  UNCOMMITTED=$(uncommitted_package_files)
  if [[ -n "$UNCOMMITTED" ]]; then
    echo "Note: building with uncommitted changes:"
    echo "$UNCOMMITTED"
  fi
  OUT="$WORK/jupyterlite-wheel"
  rm -rf "$OUT"
  # Straight from the source tree (not via an sdist like 2_build.sh): quicker, same wheel contents.
  "$TOOLS/python" -m build --wheel --outdir "$OUT" "$REPO"
  WHEELS=("$OUT"/*.whl)
  [[ ${#WHEELS[@]} -eq 1 && -f "${WHEELS[0]}" ]] || { echo "Expected one wheel in $OUT" >&2; exit 1; }
  WHEEL=${WHEELS[0]}
fi
[[ -f "$WHEEL" ]] || { echo "No such wheel: $WHEEL" >&2; exit 1; }

"$TOOLS/python" - "$WHEEL" "$LITE" <<'PY'
import datetime, hashlib, json, mimetypes, os, re, shutil, sys, zipfile
from packaging.requirements import Requirement
from packaging.utils import canonicalize_name

wheel, lite = sys.argv[1:3]

def load_json(path):
    with open(path) as f:
        text = f.read()
    return json.loads(text), text.endswith("\n")

def save_json(path, data, trailing_newline):
    # Same layout JupyterLite wrote, so the diff shows only what changed.
    with open(path, "w") as f:
        f.write(json.dumps(data, indent=2) + ("\n" if trailing_newline else ""))

z = zipfile.ZipFile(wheel)
metadata = z.read(next(n for n in z.namelist() if n.endswith(".dist-info/METADATA"))).decode()
version = re.search(r"^Version: (.+)$", metadata, re.M).group(1).strip()
requirements = [Requirement(line.split(":", 1)[1].strip())
                for line in metadata.splitlines() if line.startswith("Requires-Dist:")]
requirements = [r for r in requirements if r.marker is None or r.marker.evaluate({"extra": ""})]

# ---- The labextension -----------------------------------------------------------------------
ext_prefix = re.compile(r"^[^/]+\.data/data/share/jupyter/labextensions/plottery_jupyter/")
ext_members = [n for n in z.namelist() if ext_prefix.match(n) and not n.endswith("/")]
if not ext_members:
    sys.exit(f"{wheel} has no plottery_jupyter labextension")
ext_dir = os.path.join(lite, "extensions", "plottery_jupyter")
shutil.rmtree(ext_dir, ignore_errors=True)
for member in ext_members:
    dest = os.path.join(ext_dir, ext_prefix.sub("", member))
    os.makedirs(os.path.dirname(dest), exist_ok=True)
    with open(dest, "wb") as f:
        f.write(z.read(member))

with open(os.path.join(ext_dir, "package.json")) as f:
    ext_pkg = json.load(f)
lite_json_path = os.path.join(lite, "jupyter-lite.json")
lite_json, nl = load_json(lite_json_path)
fed = lite_json["jupyter-config-data"]["federated_extensions"]
i = next(i for i, e in enumerate(fed) if e["name"] == ext_pkg["name"])
old_load = fed[i]["load"]
fed[i] = dict(sorted({**ext_pkg["jupyterlab"]["_build"], "name": ext_pkg["name"]}.items()))
save_json(lite_json_path, lite_json, nl)
print(f"labextension: {old_load} -> {fed[i]['load']}")

# ---- The Python package, for Pyodide --------------------------------------------------------
pyodide_dir = os.path.join(lite, "static", "pyodide")
lock_path = os.path.join(pyodide_dir, "pyodide-lock.json")
lock, nl = load_json(lock_path)
packages = lock["packages"]
entry = packages["plottery-ui"]
old_version, old_file = entry["version"], entry["file_name"]
if os.path.exists(os.path.join(pyodide_dir, old_file)):
    os.remove(os.path.join(pyodide_dir, old_file))
file_name = os.path.basename(wheel)
shutil.copyfile(wheel, os.path.join(pyodide_dir, file_name))
with open(wheel, "rb") as f:
    sha256 = hashlib.sha256(f.read()).hexdigest()

depends = []
for req in requirements:
    name = canonicalize_name(req.name)
    if name not in packages:
        print(f"WARNING: plottery needs {req}, which this Pyodide distribution doesn't have; "
              f"`import plottery` will fail in the demo.")
        continue
    if not req.specifier.contains(packages[name]["version"], prereleases=True):
        print(f"WARNING: plottery needs {req}, but the demo's Pyodide has {name} {packages[name]['version']}.")
    depends.append(name)
entry.update(version=version, file_name=file_name, sha256=sha256, depends=depends)
save_json(lock_path, lock, nl)
print(f"plottery-ui: {old_version} -> {version} ({file_name}, sha256 {sha256[:12]}...)")

# ---- The demo's files/ listing --------------------------------------------------------------
def iso(t):
    return datetime.datetime.fromtimestamp(t, datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%S.%fZ")

files_dir = os.path.join(lite, "files")
listing_path = os.path.join(lite, "api", "contents", "all.json")
listing, nl = load_json(listing_path)
old_entries = {e["name"]: e for e in listing["content"]}
entries = []
for name in sorted(os.listdir(files_dir), key=str.lower):
    path = os.path.join(files_dir, name)
    if name.startswith("."):
        continue
    if os.path.isdir(path):
        print(f"WARNING: files/{name}/ is a folder, which this script doesn't list; rebuild with `jupyter lite build` instead.")
        continue
    st = os.stat(path)
    e = old_entries.get(name) or {
        "content": None, "created": iso(st.st_mtime), "format": None, "hash": None,
        "hash_algorithm": None, "last_modified": None,
        "mimetype": None if name.endswith(".ipynb") else mimetypes.guess_type(name)[0],
        "name": name, "path": name, "size": None,
        "type": "notebook" if name.endswith(".ipynb") else "file", "writable": True,
    }
    e.update(size=st.st_size, last_modified=iso(st.st_mtime))
    entries.append(e)
added = sorted({e["name"] for e in entries} - old_entries.keys())
removed = sorted(old_entries.keys() - {e["name"] for e in entries})
listing["content"] = entries
if entries:
    listing["last_modified"] = max(e["last_modified"] for e in entries)
save_json(listing_path, listing, nl)
print("files/: " + ", ".join(e["name"] for e in entries)
      + (f" (added {', '.join(added)})" if added else "") + (f" (removed {', '.join(removed)})" if removed else ""))
PY

echo
echo "Updated $LITE. Try it:"
echo "  cd '$LITE' && python3 -m http.server 8765"
echo "  then open http://localhost:8765/lab/index.html?path=Try.ipynb (a private window avoids a saved old copy)"
echo "Then commit and push plottery.org."
