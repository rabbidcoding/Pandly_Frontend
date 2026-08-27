#!/usr/bin/env bash
# Ω0 evidence-collection harness.
# Usage: bash scripts/omega0_collect.sh <SCENARIO_ID> <DURATION_SECONDS>
# Requires: one physical device attached (`adb devices -l`), pandly profile/release installed.
# Preserves raw receipts under omega0_evidence/<ts>_<scenario>/.
set -euo pipefail

SCENARIO="${1:?scenario id required}"
DUR="${2:-30}"
STAMP="$(date +%Y%m%d_%H%M%S)"
OUT="omega0_evidence/${STAMP}_${SCENARIO}"
mkdir -p "$OUT"

PKG="com.synthamour.pandly.pandly"

echo "== device identity ==" | tee "$OUT/identity.log"
adb devices -l | tee -a "$OUT/identity.log"
for p in ro.product.model ro.product.brand ro.build.version.release ro.build.version.sdk \
         ro.hardware ro.board.platform ro.soc.manufacturer ro.soc.model; do
  echo "$p=$(adb shell getprop "$p" | tr -d '\r')" | tee -a "$OUT/identity.log"
done
adb shell dumpsys display | grep -iE "mRefreshRate|renderFrameRate|fps" | head -5 | tee -a "$OUT/identity.log" || true
adb shell cat /proc/meminfo | head -3 | tee -a "$OUT/identity.log"
adb shell getprop ro.config.low_ram | tr -d '\r' | xargs echo "low_ram=" | tee -a "$OUT/identity.log"

snap_mem() {
  adb shell dumpsys meminfo "$PKG" | tee "$OUT/meminfo_$1.txt"
}

echo "== thermal/battery start ==" | tee "$OUT/env_start.log"
adb shell dumpsys thermalservice 2>/dev/null | head -20 >> "$OUT/env_start.log" || true
adb shell dumpsys battery >> "$OUT/env_start.log"

case "$SCENARIO" in
  MEM_SNAPSHOT)
    snap_mem "$SCENARIO" ;;
  PERFETTO)
    OUT_TRACE="$OUT/${SCENARIO}_${DUR}s.perfetto-trace"
    adb shell perfetto -o /data/misc/perfetto-traces/omega0 --time "${DUR}s" \
        -b 256mb sched freq idle am wm gfx view input &
    PFPID=$!
    sleep 2
    echo ">>> RUN SCENARIO NOW (${DUR}s window) <<<"
    sleep "$DUR"
    kill $PFPID 2>/dev/null || true
    sleep 3
    adb pull /data/misc/perfetto-traces/omega0 "$OUT_TRACE" || true ;;
  FRAME_LOG)
    echo ">>> attach 'flutter run --profile' separately; this mode records logcat GC/ANR/chatter"
    adb logcat -c
    timeout "$DUR" adb logcat -v time > "$OUT/logcat.txt" || true ;;
  *)
    echo "unknown scenario"; exit 1 ;;
esac

echo "== thermal/battery end ==" | tee "$OUT/env_end.log"
adb shell dumpsys thermalservice 2>/dev/null | head -20 >> "$OUT/env_end.log" || true
adb shell dumpsys battery >> "$OUT/env_end.log"

echo "evidence dir: $OUT"
