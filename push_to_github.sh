#!/usr/bin/env bash
# One-shot: initialize the iMOD v1.04 Linux folder as a git repo and push it
# to https://github.com/ts387/iMOD. Safe to re-run — it resets local git state.
#
# Auth: HTTPS. On first push, git will prompt for your GitHub username and
# password. Use your username (ts387) and a Personal Access Token (with `repo`
# scope) as the password. Apple Git on macOS caches it in the Keychain, so
# subsequent pushes won't prompt.
#   Generate a token at: https://github.com/settings/tokens/new?scopes=repo
#
# Run from this directory:  bash push_to_github.sh

set -euo pipefail

REPO_URL="https://github.com/ts387/iMOD.git"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$HERE"

echo ">> working dir: $HERE"

# Clean up any prior partial state from the sandbox
if [ -d .git ]; then
  echo ">> removing existing .git/ (was created by Cowork sandbox)"
  rm -rf .git
fi
rm -f .DS_Store

# Init, commit, push
git init -q -b main
git add .
git -c user.email="taha.shahid05@gmail.com" -c user.name="ts387" \
  commit -q -m "Initial commit: iMOD v1.04 Linux release

iMOD is a toolkit for Internal Coordinates Normal Mode Analysis from
Chacon's lab (Jan 12, 2016). Contents:

- bin/        pre-compiled binaries (Intel static, Intel MKL, GNU gcc) for
              imode, imove, imodview, imc, imorph
- imod_test/  example PDB structures, density maps, and function tables
- README      overview and usage notes"

git remote add origin "$REPO_URL" 2>/dev/null || git remote set-url origin "$REPO_URL"
echo ">> pushing... if prompted, enter username 'ts387' and your PAT as the password"
git push -u origin main

echo
echo ">> done. View at: https://github.com/ts387/iMOD"
