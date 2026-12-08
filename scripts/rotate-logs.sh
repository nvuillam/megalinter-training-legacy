#!/bin/sh
LOGS=$1
for f in "$LOGS"/*.log; do
	# Without any log file, the pattern stays as it is
	[ -e "$f" ] || continue
	gzip "$f"
done
echo "Rotated logs in $LOGS"
