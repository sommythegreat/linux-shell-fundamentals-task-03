# Linux Shell Fundamentals | Task 03 | GH05T@labvm

A practical GitHub repository I use to document the **Getting Familiar with the Linux Shell** activity. The exercises cover command-line help, directory navigation, file creation, output redirection, hidden files, and copying, deleting and moving files.

## My lab environment
- Terminal display name: **`GH05T@labvm`** (username `GH05T`, machine `labvm`).
- Original Cisco CyberOps worksheet uses another sample account and host. This project adapts the terminal prompt to my lab setup. **Check `whoami`, `hostname`, and `$HOME` on the real VM**, since prompt styling is configurable.
- The adapted source PDF is in `reference/` with the changed prompt examples. Other original sample directory paths may remain: use your real home directory rather than copying sample absolute paths blindly.

## Getting started
Perform the practical inside the **Linux VM**, not Windows Git Bash. The project scripts are optional support tools; an assessor may expect me to type the commands myself.

1. Extract this ZIP, open a Linux terminal, and enter the extracted project folder.
2. Review `docs/step-by-step.md` for each step and the prompts I should answer.
3. If I prefer an automated demonstration, run `bash scripts/run-lab.sh` **once**, only after checking its effects. It refuses existing target folders/files rather than overwriting them.
4. Run `bash scripts/capture-evidence.sh` after the exercise to collect actual command output in `evidence/`. Keep authentic screenshots in `screenshots/` and complete `docs/answers.md` myself.
5. Review captured listings for personal/private files before making the GitHub repository public.

## Task coverage
| Section | Work | Files |
|---|---|---|
| Part 1 Step 1 | Terminal and login | screenshots, identity evidence |
| Part 1 Step 2 | `man man`, `man cp`, `man pwd`, `man ls` | answers, screenshots |
| Part 1 Step 3 | `pwd`, `ls -l`, directories and `cd`, `.`, `..`, `~` | directory inventory |
| Part 1 Steps 4-5 | `echo`, `>`, `>>`, `cat` | final text content |
| Part 1 Step 6 | `ls -l`, `ls -la`, hidden files | comparison and answers |
| Part 2 Steps 1-3 | `cp`, `rm`, `rm -r`, `mv` | final inventory |
| Reflection | Benefits of the CLI | answers |

## Expected state after Part 2
- `~/cyops_folder1` is removed.
- `~/cyops_folder2` is empty after the text file is moved back.
- `~/cyops_folder3/cyops_folder4` exists.
- `~/some_text_file.txt` exists with the replaced and appended messages.

## GitHub Actions
`.github/workflows/validate.yml` runs on push, pull request or manual trigger and verifies the documentation and Bash syntax. It **does not** confirm I completed the work on my VM; actual evidence belongs in `evidence/` and `screenshots/`.

## Upload to GitHub
From the **extracted project folder** (check with `pwd` and `ls -la`, not your Windows home directory):

```bash
git init -b main
git add .
git commit -m "Document Linux shell fundamentals lab"
git remote add origin YOUR_REPOSITORY_HTTPS_URL
git push -u origin main
```

Use the actual GitHub URL of an **empty** repository. If it already has commits, clone it and copy these files into the clone instead.

## Checklist
- [ ] Linux VM account and terminal verified.
- [ ] Man pages used and questions answered in my own words.
- [ ] Created directories and tested `cd` paths.
- [ ] Demonstrated overwrite (`>`) and append (`>>`).
- [ ] Identified real hidden files via `ls -la`.
- [ ] Copied, removed and moved the exercise file.
- [ ] Completed the reflection.
- [ ] Added genuine screenshots and reviewed evidence.

## Attribution
Adapted for study from the user-supplied Cisco Networking Academy *4.2.7 Lab - Getting Familiar with the Linux Shell* (2018-2020). The modified reference lab is identified as an adaptation, not an official Cisco revision.
