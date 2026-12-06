# Lab 7 — CLI dojo

Author: Shakhzoda Donayeva
Pair: None
Date: 06.12.2026
Started: 06:48 PM
Finished: 07:05 PM
Environment: VirtualBox guest VM, Windows 11 (Command Prompt only, no GUI, no PowerShell)
Host / User: SHAKHZODA (`C:\Users\Shakhzoda`)

Note on time: Guest Windows 11 clock uses 12-hour `PM` format (Almaty time, UTC+5).

## Challenge Log

| # | Task | Command Used | Time |
|---|---|---|---|
| 1 | Print current directory full path | `cd` | 06:48 PM |
| 2 | Create nested directory `C:\dojo\a\b\c` in one command | `mkdir C:\dojo\a\b\c` | 06:49 PM |
| 3 | Write current date into `C:\dojo\info.txt` | `date /t > C:\dojo\info.txt` | 06:49 PM |
| 4 | Append computer name to `info.txt` and display its contents | `echo %COMPUTERNAME% >> C:\dojo\info.txt` and `type C:\dojo\info.txt` | 06:50 PM |
| 5 | Print home folder and computer name via environment variables | `echo %USERPROFILE%` and `echo %COMPUTERNAME%` | 06:50 PM |
| 6 | List `.exe` files in `C:\Windows\System32` starting with `"net"` | `dir C:\Windows\System32\net*.exe` | 06:51 PM |
| 7 | Count `.dll` files in `System32` (single number output) | `dir /b C:\Windows\System32\*.dll \| find /c /v ""` | 06:51 PM |
| 8 | Filter `ipconfig` for IPv4 address and default gateway only | `ipconfig \| findstr /i "IPv4 Gateway"` | 06:52 PM |
| 9 | Display network adapter MAC address | `getmac` | 06:53 PM |
| 10 | Ping default gateway twice | `ping -n 2 10.0.2.2` | 06:53 PM |
| 11 | Resolve IP address of `ubuntu.com` and check answering DNS | `nslookup ubuntu.com` | 06:54 PM |
| 12 | Trace route to `8.8.8.8` without DNS name resolution | `tracert -d 8.8.8.8` | 06:55 PM |
| 13 | Identify PID listening on TCP port 135 | `netstat -ano \| findstr :135` | 06:56 PM |
| 14 | Map that PID to its executable name in one command | `tasklist /fi "PID eq 712"` | 06:56 PM |
| 15 | Launch Notepad and terminate it from the CLI | `start notepad` and `taskkill /im notepad.exe` | 06:57 PM |
| 16 | List all `svchost.exe` instances along with hosted services | `tasklist /svc /fi "IMAGENAME eq svchost.exe"` | 06:58 PM |
| 17 | Find files under `C:\Windows\Logs` modified within the last 7 days | `forfiles /p C:\Windows\Logs /s /d -7` | 06:59 PM |
| 18 | Display last boot timestamp in one line (Administrator) | `systeminfo \| findstr /i "Boot Time"` | 07:00 PM |
| 19 | Mirror `C:\dojo` to `C:\dojo-copy` excluding `*.txt` and write log | `robocopy C:\dojo C:\dojo-copy /MIR /XF *.txt /LOG:C:\dojo\robocopy.log` | 07:01 PM |
| 20 | Verify protected system files without modifying them (Administrator) | `sfc /verifyonly` | 07:05 PM |

## Notes from `/?` Help Pages

- **Challenge 17 (`forfiles /?`):** Used `/p C:\Windows\Logs` to define the starting folder, `/s` to recurse into subdirectories, and `/d -7` to filter files by date offset relative to the current date.
- **Challenge 19 (`robocopy /?`):** Used `/MIR` to mirror the directory tree, `/XF *.txt` to exclude `.txt` files from copying, and `/LOG:C:\dojo\robocopy.log` to write output to a log file.

## System Integrity Verification (Challenge 20)

Running `sfc /verifyonly` in an elevated Command Prompt completed verification at 100% and reported: `Windows Resource Protection did not find any integrity violations.` All protected system files are intact.

## Hardest Five Challenges Output

All outputs for the five hardest tasks (13, 14, 17, 18, and 20) were collected into [evidence/output-for-five-hardest.txt](evidence/output-for-five-hardest.txt) using `>>` redirection without screenshots:

- **13 (`netstat -ano | findstr :135`):** Found PID `712` listening on TCP port `135`.
- **14 (`tasklist /fi "PID eq 712"`):** Mapped PID `712` to `svchost.exe`.
- **17 (`forfiles /p C:\Windows\Logs /s /d -7`):** Listed matching log and trace files under `C:\Windows\Logs` and subfolders.
- **18 (`systeminfo | findstr /i "Boot Time"`):** Checked system boot time (`12/6/2026, 6:44:15 PM`) on `SHAKHZODA` in an elevated Command Prompt.
- **20 (`sfc /verifyonly`):** Checked protected Windows system files in read-only mode in an elevated Command Prompt.

## Issues Encountered on First Attempt

1. **Administrator rights for tasks 18 and 20:** `systeminfo` and `sfc /verifyonly` were run in a separate elevated Command Prompt (`Run as administrator`) so privileged system checks worked cleanly.
2. **Quiet console during `sfc /verifyonly >>` redirection:** Redirecting `sfc /verifyonly` output into `output-for-five-hardest.txt` kept progress updates off-screen until the scan finished at 100%.

## Evidence File

- [evidence/output-for-five-hardest.txt](evidence/output-for-five-hardest.txt)
