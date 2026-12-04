# Q1 – Linux System Profile (CO1)

## Aim
Practise common Linux commands and record basic information about the system used for the lab.

## Commands to demonstrate

| Command | What it does |
|---|---|
| `pwd` | Prints the current directory |
| `ls -la` | Lists files, including hidden files |
| `whoami` | Prints the current username |
| `date` | Prints the system date and time |
| `uname -a` | Shows kernel and system details |
| `df -h` | Shows filesystem disk usage |
| `free -h` | Shows memory information (where supported) |
| `uptime` | Shows how long the system has been running |
| `mkdir` | Creates a directory |
| `rmdir` | Removes an empty directory |

## Generate a system report

From the repository root, run:

```bash
bash Linux/collect_system_info.sh
```

The script writes `system_info.txt` in this folder. The report is generated on the computer where the script is run, so its contents will reflect that machine.
