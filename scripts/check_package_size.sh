#!/usr/bin/env bash
# Hex rejects packages above 16 MiB compressed / 128 MiB uncompressed (enforced by
# `mix hex.build` itself); this warns early at 75% of each limit.
set -euo pipefail

WORK=$(mktemp -d "${RUNNER_TEMP:-/tmp}/pkgsize.XXXXXX")
mix hex.build -o "$WORK/adyen_ex.tar" > /dev/null
tar -xf "$WORK/adyen_ex.tar" -C "$WORK" contents.tar.gz

MIB=1048576
COMPRESSED=$(wc -c < "$WORK/adyen_ex.tar")
UNCOMPRESSED=$(gzip -dc "$WORK/contents.tar.gz" | wc -c)
MSG="Package: $((COMPRESSED / MIB)) MiB compressed (limit 16), $((UNCOMPRESSED / MIB)) MiB uncompressed (limit 128)"
echo "$MSG"
[ -z "${GITHUB_STEP_SUMMARY:-}" ] || echo "$MSG" >> "$GITHUB_STEP_SUMMARY"

[ "$COMPRESSED" -le $((12 * MIB)) ] || echo "::warning::Hex package is over 75% of the 16 MiB compressed limit"
[ "$UNCOMPRESSED" -le $((96 * MIB)) ] || echo "::warning::Hex package is over 75% of the 128 MiB uncompressed limit"
rm -rf "$WORK"
