#!/bin/bash
set -eu
umask 077

cd /home/noirbit/Programs/ekreta-caldav
mkdir -p -m 700 logs
chmod 700 logs
LOG="logs/wrapper.log"
exec >>"$LOG" 2>&1
chmod 600 "$LOG"

echo "===== $(date '+%Y-%m-%d %H:%M:%S') START ====="

source /home/noirbit/miniconda3/etc/profile.d/conda.sh
conda activate ekreta

cd /home/noirbit/Programs/ekreta-caldav || exit 1

STATUS=0
python -u /home/noirbit/Programs/ekreta-caldav/sync.py || STATUS=$?

echo "===== $(date '+%Y-%m-%d %H:%M:%S') END exit=$STATUS ====="
echo

exit "$STATUS"
