#!/usr/bin/env bash
set -euo pipefail
[[ "$(uname -s)" == Linux ]] || { echo 'Linux VM only.' >&2; exit 1; }
repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[[ -f "$HOME/some_text_file.txt" && -d "$HOME/cyops_folder2" ]] || { echo 'Complete file operations first.' >&2; exit 1; }
mkdir -p "$repo/evidence"
{ whoami; hostname; pwd; printf 'HOME=%s
' "$HOME"; id; } > "$repo/evidence/identity.txt"
{ ls -ld "$HOME"/cyops_folder2 "$HOME"/cyops_folder3 "$HOME"/cyops_folder3/cyops_folder4; ls -la "$HOME/cyops_folder2"; ls -la "$HOME/cyops_folder3"; } > "$repo/evidence/directories.txt"
ls -l "$HOME" > "$repo/evidence/listing-normal.txt"
ls -la "$HOME" > "$repo/evidence/listing-all.txt"
{ ls -l "$HOME/some_text_file.txt"; cat "$HOME/some_text_file.txt"; } > "$repo/evidence/final-file.txt"
echo 'Saved real local outputs. Review sensitive file names before uploading.'
