#!/bin/bash

set -euo pipefail

RESULT_DIR="${1:-results}"
DURATION="${DURATION:-5m}"
INTERVAL="${INTERVAL:-1000}"
THREADS="${THREADS:-4}"

mkdir -p "${RESULT_DIR}"

KERNEL_NAME="$(uname -r)"
DATE_TAG="$(date +%Y%m%d_%H%M%S)"

echo "[INFO] Kernel: ${KERNEL_NAME}"
echo "[INFO] Results folder: ${RESULT_DIR}"
echo "[INFO] Duration: ${DURATION}"
echo ""

run_test() {
    POLICY="$1"
    OUTPUT_FILE="${RESULT_DIR}/${DATE_TAG}_${KERNEL_NAME}_${POLICY}.txt"

    echo "[INFO] Running cyclictest with policy: ${POLICY}"

    if [ "${POLICY}" = "other" ]; then
        cyclictest \
            --policy=other \
            --interval="${INTERVAL}" \
            --duration="${DURATION}" \
            --mlockall \
            --smp \
            --threads="${THREADS}" \
            --histogram=1000 \
            > "${OUTPUT_FILE}"
    else
        sudo cyclictest \
            --policy="${POLICY}" \
            --priority=80 \
            --interval="${INTERVAL}" \
            --duration="${DURATION}" \
            --mlockall \
            --smp \
            --threads="${THREADS}" \
            --histogram=1000 \
            > "${OUTPUT_FILE}"
    fi

    echo "[OK] Saved: ${OUTPUT_FILE}"
    echo ""
}

run_test other
run_test fifo
run_test rr

echo "[OK] All cyclictest runs finished."