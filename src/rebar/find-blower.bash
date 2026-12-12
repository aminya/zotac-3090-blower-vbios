#!/usr/bin/env bash
set -euo pipefail

matches=()
for device in /sys/bus/pci/devices/*; do
	[[ -r $device/vendor && -r $device/subsystem_device ]] || continue
	if [[ $(<"$device/vendor") == 0x10de && $(<"$device/device") == 0x2204 &&
		$(<"$device/subsystem_vendor") == 0x19da && $(<"$device/subsystem_device") == 0x1625 ]]; then
		matches+=("${device##*/}")
	fi
done
if (( ${#matches[@]} != 1 )); then
	echo "Expected exactly one Zotac RTX 3090 blower, found ${#matches[@]}" >&2
	exit 1
fi
printf '%s\n' "${matches[0]}"
