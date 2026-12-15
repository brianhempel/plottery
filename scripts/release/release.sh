#!/usr/bin/env bash
# Steps 1, 2, 3 and the real PyPI publish in one go, without stopping to ask:
#   scripts/release/release.sh 1.2.2
# Sets the version and commits the bump, builds dist/, checks it, publishes it to PyPI, then tags
# the commit and pushes main and the tag to origin. Stops at the first failure. 5_publish.sh's safety checks
# still apply (on main, nothing uncommitted in packaged files, tag not taken); only its typed
# confirmation is answered for you.
source "$(dirname "$0")/common.sh"

if [[ $# -ne 1 ]]; then
  echo "usage: scripts/release/release.sh VERSION   (currently $(version))" >&2
  exit 2
fi
NEW=$1
RELEASE="$REPO/scripts/release"

echo "=== Step 1: set version to $NEW"
"$RELEASE/1_set_version.sh" "$NEW" >/dev/null
VERSION_FILES=(src/plottery_jupyter/package.json src/plottery_jupyter/package-lock.json)
if git -C "$REPO" diff --quiet HEAD -- "${VERSION_FILES[@]}"; then
  echo "Version was already $NEW; nothing to commit."
else
  git -C "$REPO" commit -m "Version $NEW" -- "${VERSION_FILES[@]}"
fi

echo
echo "=== Step 2: build"
"$RELEASE/2_build.sh"

echo
echo "=== Step 3: check"
"$RELEASE/3_check.sh"

echo
echo "=== Step 5: publish to PyPI"
version | "$RELEASE/5_publish.sh" --pypi  # answers the type-the-version prompt

echo
echo "=== Push main and the tag"
git -C "$REPO" push origin main "v$(version)"

echo
echo "Released $(version). To put it in plottery.org's browser-only demo too, run:"
echo "  scripts/update_jupyterlite.sh --wheel ${DIST#"$REPO/"}/$(basename "$(the_wheel)")"
echo "then commit and push the plottery.org clone (see DEVELOPING.md, \"Updating the browser-only demo\")."
