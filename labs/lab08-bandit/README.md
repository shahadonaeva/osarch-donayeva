# Lab 8 — OverTheWire Bandit 0–12 and Bash script

**Student:** Donayeva Shakhzoda  
**Computer:** Acer Nitro ANV15-41  
**Operating system:** Windows 10 Pro  
**Processor:** AMD Ryzen 7 7735HS  
**RAM:** 16 GB  
**Terminal:** Git Bash (UCRT64)  
**Git:** 2.56.1.windows.2  
**OpenSSH:** 10.6p2

## Goal

Practise remote SSH access, basic Linux file operations, and create a Bash helper script that connects to a selected Bandit account.

## Environment check

The following commands were run in Git Bash:

```bash
git --version
ssh -V
```

Reported versions: Git 2.56.1.windows.2 and OpenSSH_10.6p2.

## Work recorded so far

The terminal output supplied for this report confirms these steps:

| Transition | Command(s) | Recorded result |
|---|---|---|
| Bandit 0 → 1 | `whoami`, `ls`, `cat readme` | Logged in as `bandit0`; found and read `readme`. |
| Bandit 1 → 2 | `whoami`, `ls`, `cat ./-` | Logged in as `bandit1`; read the file named `-` using `./-`. |

The remaining Bandit transitions (2 → 3 through 12 → 13) are not recorded in the supplied terminal output and should only be marked complete after they have actually been performed.

## Bash connection script

The script in `scripts/bandit.sh` accepts one level number from 0 through 12 and starts an SSH connection to the matching Bandit account.

Make it executable and run it from the lab folder:

```bash
chmod +x scripts/bandit.sh
./scripts/bandit.sh 0
```

For another account, replace `0` with the required level number. SSH will prompt for that account's password.

## Script validation

The script rejects missing arguments, extra arguments, non-numeric values, values outside 0–12, and numbers with leading zeroes. Run these checks locally:

```bash
./scripts/bandit.sh
./scripts/bandit.sh abc
./scripts/bandit.sh 13
./scripts/bandit.sh 05
```

These are validation examples; their results should be captured from the local terminal before being reported as completed tests.

If ShellCheck is installed, validate the script with:

```bash
shellcheck scripts/bandit.sh
```

## Evidence

The `evidence/` folder contains a transcript of the Bandit 0 and Bandit 1 terminal output supplied for this lab. Password values are intentionally omitted. Additional script-test and ShellCheck evidence should be added after those checks are run on this computer.

## Conclusion

Git Bash and OpenSSH are available, and SSH access to the OverTheWire Bandit server was confirmed. The supplied terminal transcript demonstrates the first two transitions. Further level results and local script checks must be added from actual runs.
