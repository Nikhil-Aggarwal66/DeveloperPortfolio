#!/usr/bin/env bash
# Print a short report about the current Linux environment.
set -u

echo "--------------------------------"
echo "        SYSTEM REPORT"
echo "--------------------------------"
printf "User: "
whoami
printf "Date: "
date
printf "Operating system: "
uname -s
echo
echo "Disk usage:"
df -h
echo
echo "Memory:"
if command -v free >/dev/null 2>&1; then
    free -h
else
    echo "The free command is not available."
fi
echo
echo "Report finished."
