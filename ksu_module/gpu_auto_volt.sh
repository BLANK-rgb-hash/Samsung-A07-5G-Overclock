#!/system/bin/sh
# MT6835: the vendor driver clamps every commit to 900 mV (signoff), and no
# per-chip curve above 1.1 GHz has been measured yet. Use the signoff voltage.
t="${1:-}"
case "$t" in ''|*[!0-9]*) echo "ERR: target kHz required"; exit 1 ;; esac
if [ "$t" -lt 1000000 ] || [ "$t" -gt 1300000 ]; then echo "ERR: target outside [1000000, 1300000]"; exit 1; fi
echo 90000
