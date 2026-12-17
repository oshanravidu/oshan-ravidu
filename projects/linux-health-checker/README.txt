Linux Health Checker
=====================

Requirements
------------
Bash on a Linux system. The script uses common Linux commands: uname, uptime, df, and optionally free and systemctl.

Run it
------
bash health_check.sh
bash health_check.sh ssh cron

The optional arguments are systemd service names to check. Set REPORT_DIR to change where the daily report is saved, for example:
REPORT_DIR="$HOME/health-reports" bash health_check.sh

Learning points
---------------
Bash variables, arguments, conditionals, command checks, exit codes, and piping output to a log with tee.
