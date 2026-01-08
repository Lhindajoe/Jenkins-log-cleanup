#!/bin/bash

LOG_DIR="/var/log"
BACKUP_DIR="$HOME/log-backups"
DAYS_OLD=7
REPORT="cleanup_report.txt"

mkdir -p "$BACKUP_DIR"

echo "===== LOG CLEANUP REPORT =====" > $REPORT
date >> $REPORT
echo >> $REPORT

echo "Archiving log files older than $DAYS_OLD days..." >> $REPORT

find "$LOG_DIR" -type f -name "*.log" -mtime +$DAYS_OLD -exec cp {} "$BACKUP_DIR" \; >> $REPORT 2>&1

tar -czf log_backup_$(date +%F).tar.gz -C "$BACKUP_DIR" . >> $REPORT 2>&1

echo "Cleanup completed." >> $REPORT
echo >> $REPORT

echo "Backup archive created:" >> $REPORT
ls -lh log_backup_*.tar.gz >> $REPORT

echo "===== END OF REPORT =====" >> $REPORT
