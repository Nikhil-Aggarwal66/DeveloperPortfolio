# Q2 – Bash Automation (CO2)

## Aim
Use Bash commands, variables, conditions, and file operations to automate simple tasks.

## Scripts

- `system_report.sh` – prints basic system information.
- `backup.sh` – copies the Linux folder into a backup folder inside this project.

## Run from the repository root

```bash
bash ShellScripts/system_report.sh
bash ShellScripts/backup.sh
```

Using `bash scriptname.sh` avoids needing to change executable permissions. You can also use `chmod +x` and run the scripts directly.

## Backup note
The backup script creates `ShellScripts/backup/Linux/`. It replaces an earlier backup of that same folder so the backup reflects the latest version. Do not store private information in the source folder.
