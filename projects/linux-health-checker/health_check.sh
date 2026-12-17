#!/usr/bin/env bash
set -Eeuo pipefail

REPORT_DIR=${REPORT_DIR:-"./reports"}
mkdir -p -- "$REPORT_DIR"
REPORT_FILE="$REPORT_DIR/health-$(date +%F).log"

{
  printf '%s
' "Linux system health report"
  printf 'Generated: %s
' "$(date --iso-8601=seconds 2>/dev/null || date)"
  printf '
%s
' "-- Host --"
  uname -a
  printf '
%s
' "-- Uptime --"
  uptime
  printf '
%s
' "-- Filesystems --"
  df -h

  if command -v free >/dev/null 2>&1; then
    printf '
%s
' "-- Memory --"
    free -h
  else
    printf '
%s
' "Memory summary unavailable (free command not found)."
  fi

  if (($# > 0)); then
    printf '
%s
' "-- Requested systemd services --"
    if command -v systemctl >/dev/null 2>&1; then
      for service in "$@"; do
        if systemctl is-active --quiet "$service"; then
          printf '%s: active
' "$service"
        else
          status=$?
          printf '%s: not active (systemctl exit %s)
' "$service" "$status"
        fi
      done
    else
      printf '%s
' "systemctl is not available on this system."
    fi
  fi
} | tee -a "$REPORT_FILE"

printf '
Report saved to %s
' "$REPORT_FILE"
