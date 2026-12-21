# Step-by-step activity guide

Run commands in the Linux VM terminal, where the illustrative prompt is `[GH05T@labvm ~]$`. Do **not** type the prompt itself.

## Part 1: Shell Basics

1. **Access terminal:** run `whoami`, `hostname` and `pwd`. Capture a real screen.
2. **Manual pages:** run `man man` then press `q`; run `man cp`, `man pwd` and `man ls`; answer questions in `answers.md`.
3. **Directories:** run `cd ~`, `ls -l`, `mkdir cyops_folder1`, `mkdir cyops_folder2`, `mkdir cyops_folder3`, `ls -l`. Enter folder3 via `cd "$HOME/cyops_folder3"`, run `pwd`, then `cd ~`. Make `mkdir "$HOME/cyops_folder3/cyops_folder4"`. Review `ls -la "$HOME/cyops_folder3"`. Experiment with `cd .` and `cd ..` and `pwd` after each command.
4. **Redirect:** from `$HOME`, run `echo 'This is a message echoed to the terminal by echo.' > some_text_file.txt`. Inspect with `ls -l some_text_file.txt` and `cat some_text_file.txt`. Redirect the *different* message using `>` and check how it changes.
5. **Append:** run `echo 'This is another line of text. It will be APPENDED to the output file.' >> some_text_file.txt`, then `cat some_text_file.txt`.
6. **Hidden files:** run `ls -l` then `ls -la` in `$HOME`. Count real entries and inspect `man ls` for the `-a` option. Avoid exposing secrets in screenshots.

## Part 2: Copying, Deleting and Moving

1. From your home directory: `cp some_text_file.txt cyops_folder2/`, then `ls cyops_folder2/` and check the source still exists.
2. Run `rm some_text_file.txt`; confirm source is gone. The source worksheet uses `rm -r cyops_folder1`; use it only once you confirm it isn't holding valued data. For an empty folder, `rmdir cyops_folder1` is safer.
3. Run `mv cyops_folder2/some_text_file.txt .`; then check `ls -l cyops_folder2/` and `ls -l some_text_file.txt`.
4. Complete the reflection and add actual evidence.

**Reminder:** the scripts demonstrate many operations, but typing and observing commands yourself may be expected by the assessor.
