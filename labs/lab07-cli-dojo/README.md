# Lab 7 — CLI dojo

**Pair:** none (solo run) · **Started:** 18:48 · **Finished:** 19:05 · **Date:** 6 Dec 2026

Student: Shakhzoda Donayeva
Setup: Windows 11 guest in VirtualBox, host name `SHAKHZODA`, user `C:\Users\Shakhzoda`.
Rules followed: Command Prompt only (no PowerShell, no File Explorer / Settings / Task Manager). Challenges 18 and 20 ran in a second window opened with *Run as administrator*. Working folder: `C:\dojo`, evidence in `C:\dojo\evidence`.

The guest clock shows 12-hour time with AM/PM; I converted it to 24-hour below (06:48 PM = 18:48).

## Table of challenges

| # | Challenge | Command that worked | Time |
|---|-----------|---------------------|------|
| 1 | Full path of current folder | `cd` | 18:48 |
| 2 | Make `C:\dojo\a\b\c` in one command | `mkdir C:\dojo\a\b\c` | 18:49 |
| 3 | Today's date into `info.txt` | `date /t > C:\dojo\info.txt` | 18:49 |
| 4 | Append computer name, print file | `echo %COMPUTERNAME% >> C:\dojo\info.txt`, then `type C:\dojo\info.txt` | 18:50 |
| 5 | Home folder + computer name from variables | `echo %USERPROFILE%`, `echo %COMPUTERNAME%` | 18:50 |
| 6 | `net*.exe` in System32 | `dir C:\Windows\System32\net*.exe` | 18:51 |
| 7 | Count `.dll` files in System32 | `dir /b C:\Windows\System32\*.dll \| find /c /v ""` | 18:51 |
| 8 | Only IPv4 and gateway lines | `ipconfig \| findstr /i "IPv4 Gateway"` | 18:52 |
| 9 | MAC address | `getmac` | 18:53 |
| 10 | Ping gateway twice | `ping -n 2 10.0.2.2` | 18:53 |
| 11 | IP of ubuntu.com and answering DNS server | `nslookup ubuntu.com` | 18:54 |
| 12 | Route to 8.8.8.8, no name lookups | `tracert -d 8.8.8.8` | 18:55 |
| 13 | PID listening on port 135 | `netstat -ano \| findstr :135` | 18:56 |
| 14 | PID → program name | `tasklist /fi "PID eq 712"` | 18:56 |
| 15 | Start Notepad, then end it | `start notepad`, then `taskkill /im notepad.exe` | 18:57 |
| 16 | Every `svchost.exe` with its services | `tasklist /svc /fi "IMAGENAME eq svchost.exe"` | 18:58 |
| 17 | Files in `C:\Windows\Logs` changed in last 7 days | `forfiles /p C:\Windows\Logs /s /d -7` | 18:59 |
| 18 | Last boot time, one line (admin) | `systeminfo \| findstr /i "Boot Time"` | 19:00 |
| 19 | Mirror `C:\dojo` to `C:\dojo-copy`, skip `*.txt`, write log | `robocopy C:\dojo C:\dojo-copy /MIR /XF *.txt /LOG:C:\dojo\robocopy.log` | 19:01 |
| 20 | Check system files without repair (admin) | `sfc /verifyonly` | 19:05 |

## Read the help

**17 — `forfiles /?`**
- `/p` sets the start folder, `/s` goes into subfolders.
- `/d -7` is the date filter: a negative number means "modified at least that many days ago or later", counted back from today.

**19 — `robocopy /?`**
- `/MIR` mirrors the tree (copy + remove extras at the destination).
- `/XF *.txt` excludes files matching the pattern.
- `/LOG:<file>` writes the output to a file instead of the screen.

## Five hardest

Chosen: **13, 14, 17, 18, 20**. Output was appended with `>>` into
[`evidence/output-for-five-hardest.txt`](evidence/output-for-five-hardest.txt), each block under its own `=== n: ... ===` header. No screenshots.

| # | What the output shows |
|---|-----------------------|
| 13 | TCP port 135 (IPv4 and IPv6) is LISTENING under PID 712 |
| 14 | PID 712 is `svchost.exe` |
| 17 | Log, trace and `.etl` files plus a few folders under `C:\Windows\Logs` |
| 18 | System Boot Time `12/6/2026, 6:44:15 PM`; time zone reported as UTC+06:00 Bishkek |
| 20 | Scan reached 100 %; "Windows Resource Protection did not find any integrity violations" |

Challenge 20 means: `sfc /verifyonly` only inspects, it does not repair, and nothing was found to repair — the protected system files are intact.

## What did not work the first time

- **18 and 20 need Administrator.** In a normal window they fail with "Access is denied"; the fix was a separate elevated Command Prompt, not a different command.
- **Silent console on 20.** With `sfc /verifyonly >> ...` the progress counter goes into the file, so the screen stays empty until the scan ends. The file also comes out in UTF-16 (letters separated by spaces), which is how `sfc` writes its text.

## AI use

Claude (Anthropic) was used only to reformat and reword this README. All commands, times and outputs come from my own run in the guest.
