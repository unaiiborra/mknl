#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"

QEMU_BIN="${QEMU_BIN:-qemu-system-aarch64}"
GDB_BIN="${GDB_BIN:-gdb}"
KERNEL="${KERNEL:-${SCRIPT_DIR}/../build/aarch64/kernel/smk_kernel.elf}"
GDB_SCRIPT="${GDB_SCRIPT:-${SCRIPT_DIR}/gdb/kernel.gdb}"

"${QEMU_BIN}" \
	-machine virt,virtualization=on,gic-version=3,secure=off \
	-cpu cortex-a72 \
	-smp 4 \
	-m 1G \
	-nographic \
	-kernel "${KERNEL}" \
	-s -S &
QEMU_PID=$!

cleanup() {
	if kill -0 "${QEMU_PID}" 2>/dev/null; then
		kill "${QEMU_PID}" 2>/dev/null || true
		wait "${QEMU_PID}" 2>/dev/null || true
	fi
}
trap cleanup EXIT INT TERM

sleep 0.5

"${GDB_BIN}" -x "${GDB_SCRIPT}"
