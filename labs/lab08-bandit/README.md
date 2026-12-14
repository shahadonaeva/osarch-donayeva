# Lab 8 — OverTheWire Bandit 0–12 and Bash script

**Student:** Donayeva Shakhzoda  
**Computer:** Acer Nitro ANV15-41  
**Operating system:** Windows 10 Pro  
**Processor:** AMD Ryzen 7 7735HS  
**RAM:** 16 GB  
**Terminal:** Git Bash (UCRT64)  
**Git:** 2.56.1.windows.2  
**OpenSSH:** 10.6p2

## What I did

I used [OverTheWire Bandit](https://overthewire.org/wargames/bandit/) to practise finding, reading and decoding files. I started each connection from Git Bash on Windows. Each row in the table starts in the home directory of the account on the left of the arrow.

```bash
# From labs/lab08-bandit in Git Bash
chmod +x scripts/bandit.sh
./scripts/bandit.sh 0
# In the remote shell
whoami
exit
```

## Result

The first 12 answers opened the next accounts in sequence. At level 12, unpacking the last layer revealed the answer for level 13. The two script tests returned `bandit0` and `bandit5`.

| Level | Command | Why it works |
|---|---|---|
| 0 → 1 | `cat readme` | The first clue names a file in the home directory, so a relative path is enough to read it. |
| 1 → 2 | `cat ./-` | A bare dash tells `cat` to read standard input, while `./-` identifies a file in the current directory. |
| 2 → 3 | `cat "./--spaces in this filename--"` | Quotes keep the spaces inside one argument and the leading `./` stops option parsing for this name. |
| 3 → 4 | `ls -la inhere` then `find inhere -maxdepth 1 -type f -name ".*" -exec cat {} \;` | The listing revealed `...Hiding-From-You`, and restricting the dot pattern to regular files skipped the directory entries. |
| 4 → 5 | `file inhere/*` then `cat "$(file inhere/* \| sed -n "s/:.*ASCII text.*//p")"` | Only `-file07` was ASCII text, so stripping the description from that line gave the path to read safely. |
| 5 → 6 | `find inhere -type f -size 1033c ! -executable -exec cat {} \;` | Matching exactly 1,033 bytes and excluding executable files narrowed the search to `inhere/maybehere07/.file2`, which `file` identified as ASCII text. |
| 6 → 7 | `find / -type f -user bandit7 -group bandit6 -size 33c -exec cat {} \; 2>/dev/null` | The location was unknown, so I searched from the root by owner, group and byte count, hiding errors from inaccessible directories. |
| 7 → 8 | `grep -w millionth data.txt` | The clue was a whole word, so matching its boundaries selected the line with the value next to it. |
| 8 → 9 | `sort data.txt \| uniq -u` | Sorting brought identical lines together so `uniq -u` could keep only the line that occurred once. |
| 9 → 10 | `strings data.txt \| grep -E "={3,}"` | Extracting printable runs first let me search the binary file for three or more consecutive equals signs. |
| 10 → 11 | `base64 -d data.txt` | The file contained Base64, so decoding restored the original text. |
| 11 → 12 | `tr "A-Za-z" "N-ZA-Mn-za-m" < data.txt` | Rotating each alphabet by another 13 places reverses ROT13 and leaves digits unchanged. |
| 12 → 13 | `xxd -r data.txt`, then [inspect and unpack each layer](#level-12) | The dump describes bytes, so I reconstructed them first and used the detected type of each output to choose the next command. |

### Level 12

The sequence was gzip → bzip2 → gzip → tar → tar → bzip2 → tar → gzip → plain text. The two consecutive tar layers were the reason to check the type again after every extraction.

```bash
(
    set -eu
    work=$(mktemp -d)
    trap 'rm -f -- "$work"/p{0..9}; rmdir -- "$work"' EXIT
    xxd -r data.txt > "$work/p0"
    cd "$work"
    for i in {0..9}; do
        kind=$(file -b --mime-type "p$i")
        echo "p$i $kind" >&2
        case "$kind" in
            application/gzip|application/x-gzip) gzip -dc "p$i" > "p$((i+1))" ;;
            application/x-bzip2) bzip2 -dc "p$i" > "p$((i+1))" ;;
            application/x-tar) tar -xOf "p$i" > "p$((i+1))" ;;
            text/plain) cat "p$i"; break ;;
            *) exit 1 ;;
        esac
    done
)
```

The subshell keeps the directory change local. Its exit trap removes the temporary files, including the decoded result.

## The script

[`bandit.sh`](scripts/bandit.sh) replaces the repeated SSH command. The server and port stay the same, and only the number after `bandit` changes. The other commands I used repeatedly were `cat` and `file`. Their arguments depend on what the previous step revealed, so I kept them in the level notes.

```bash
# These two commands open the same account
ssh -p 2220 bandit5@bandit.labs.overthewire.org
./scripts/bandit.sh 5
```

The script checks the argument count before reading `$1` because `set -u` would otherwise stop it on missing input. The digits check rejects words and signs. The range check accepts only the account suffixes 0 through 12, so a value like `05` cannot build the wrong username. Errors go to stderr with exit code 1. On success, `exec` hands control to SSH, which handles authentication.

## What did not work the first time

I reproduced the level 2 filename locally with a file containing `test line`. Quoting the name kept it together, but `cat` still treated the leading dashes as an option. Adding the directory prefix fixed it.

```text
$ cat "--spaces in this filename--"
cat: unknown option -- spaces in this filename--
Try 'cat --help' for more information.
exit code: 1
$ cat "./--spaces in this filename--"
test line
exit code: 0
```

## Evidence

- [Level 0](evidence/script-run-level-0.txt) and [level 5](evidence/script-run-level-5.txt) show the remote `whoami` result and exit code for each connection. The login banners are omitted.
- [Invalid arguments](evidence/script-run-no-argument.txt) shows seven refusals. Each test checked that stdout was empty and stderr contained a message.
- [ShellCheck](evidence/shellcheck-clean.txt) shows the tool version, the command and exit code 0 with no findings.

## AI assistance

ChatGPT (Codex) ran the level commands over SSH, wrote and tested the script, captured the evidence and drafted this report. The game answers were held in memory during the run and excluded from the repository.
