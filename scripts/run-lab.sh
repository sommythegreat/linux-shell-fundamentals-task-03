#!/usr/bin/env bash
set -euo pipefail
[[ "$(uname -s)" == Linux && "$(id -u)" -ne 0 ]] || { echo 'Use a regular account on the Linux VM.' >&2; exit 1; }
repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
if [[ "$(id -un)" != GH05T ]]; then
  echo "Note: expected terminal label GH05T@labvm; detected $(id -un)@$(hostname)." >&2
fi
for f in cyops_folder1 cyops_folder2 cyops_folder3 some_text_file.txt; do
  [[ ! -e "$HOME/$f" ]] || { echo "Existing $HOME/$f; stopping to protect files." >&2; exit 1; }
done
cd "$HOME"
mkdir cyops_folder1 cyops_folder2 cyops_folder3
mkdir cyops_folder3/cyops_folder4
# Exercise redirection and append.
echo 'This is a message echoed to the terminal by echo.' > some_text_file.txt
echo 'This is a DIFFERENT message, once again echoed to the terminal by echo.' > some_text_file.txt
echo 'This is another line of text. It will be APPENDED to the output file.' >> some_text_file.txt
# Copy, delete and move safely while preserving the requested final state.
cp some_text_file.txt cyops_folder2/
rm some_text_file.txt
rmdir cyops_folder1  # Safe for a freshly created, empty demonstration folder.
mv cyops_folder2/some_text_file.txt .
[[ -f some_text_file.txt && -d cyops_folder3/cyops_folder4 && ! -f cyops_folder2/some_text_file.txt ]]
echo 'File operations completed. Answer manual-page and observation questions separately.'
