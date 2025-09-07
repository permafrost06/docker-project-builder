#!/bin/bash
set -euo pipefail

REPO_URL=$1
BRANCH=$2
shift 2
OUTPUT=/output

if [ -z "$REPO_URL" ] || [ -z "$BRANCH" ] || [ $# -eq 0 ]; then
  echo "Usage: build.sh <repo-url> <branch> <zip-path1> [zip-path2 ...]"
  exit 1
fi

echo ">>> Cloning $REPO_URL ..."
git clone "$REPO_URL" repo
cd repo
git checkout "$BRANCH"

# Run the baked-in project build script
echo ">>> Running project-build.sh ..."
chmod +x /usr/local/bin/project-build.sh
/usr/local/bin/project-build.sh

echo ">>> Checking and copying zip files ..."
mkdir -p "$OUTPUT"

for ZIP_PATH in "$@"; do
  if [ ! -f "$ZIP_PATH" ]; then
    echo "Error: expected zip file not found: $ZIP_PATH"
    exit 1
  fi
  cp "$ZIP_PATH" "$OUTPUT/"
  echo ">>> Copied $ZIP_PATH to $OUTPUT/"
done

echo ">>> Done! Output written to $OUTPUT/"
ls -lh "$OUTPUT"

chown -R 1000:1000 /output
