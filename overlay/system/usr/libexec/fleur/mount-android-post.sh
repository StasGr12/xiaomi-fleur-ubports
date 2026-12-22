#!/bin/sh

# Prevent libhybris from loading the generic gralloc.default.so.
# This is best-effort: a missing vendor gralloc or bind failure must never
# fail mount-android-partitions.service.

target=/vendor/lib64/hw/gralloc.default.so

if [ -e "$target" ]; then
    if ! mountpoint -q "$target" 2>/dev/null; then
        mount --bind /dev/null "$target" 2>/dev/null || true
    fi
fi

exit 0
