# plottery.org

In Typora, take the main branch's README.md and save to HTML with styles as index.html in the gh-pages branch. Then commit (except for the change to the `<title>`) and push. On my computer, I have two clones of plottery to make this convenient (`plottery` is main and `plottery.org` is gh-pages).

The README.md is a little cluttered because it needs to support both Github, which does not play video, and plottery.org, which does. Github strips the inline `style="display:none"` off the animated PNGs and displays those instead.

## Updating the browser-only demo (`jupyterlite/`)

To put the current Plottery into the JupyterLite demo, run this from the `plottery` (main) clone:

```bash
scripts/update_jupyterlite.sh
```

It builds a wheel from that checkout and copies Plottery into `../plottery.org/jupyterlite`: the wheel into `static/pyodide/` (updating `pyodide-lock.json`) and the labextension into `extensions/plottery_jupyter/` (updating `jupyter-lite.json`). If this clone lives somewhere else, pass `--lite path/to/plottery.org/jupyterlite`.

It also refreshes `api/contents/all.json`, JupyterLite's listing of `files/`. Rerun the script after editing the demo's files (`files/Try.ipynb`, `files/penguins.csv`, or new ones), or they'll show the wrong size and date, and new files won't appear.

To try the demo locally before committing:

```bash
cd jupyterlite && python3 -m http.server 8765
```

Then open <http://localhost:8765/lab/index.html?path=Try.ipynb> in a private window. A normal window may show a copy of `Try.ipynb` saved on an earlier visit. Then commit and push this clone as usual.

