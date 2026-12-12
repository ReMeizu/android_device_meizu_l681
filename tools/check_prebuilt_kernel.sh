#!/bin/sh
# Verify the prebuilt against the supplied MD5/VERSION expectations.
# Success is silent; stdout on mismatch makes BoardConfig reject the input.
# Usage: check_prebuilt_kernel.sh IMAGE EXPECTATIONS

set -u
IMG=$1
EXP=$2

# Details go to stderr (shown in the build log); stdout gets a short marker that
# BoardConfig turns into $(error).
[ -f "$IMG" ] || { echo "Missing file: $IMG" >&2; echo "prebuilt-kernel: missing input"; exit 0; }
[ -f "$EXP" ] || { echo "Missing file: $EXP" >&2; echo "prebuilt-kernel: missing input"; exit 0; }

want_md5=$(awk '$1=="MD5"{print $2}' "$EXP")
have_md5=$(md5sum "$IMG" | cut -d' ' -f1)
[ "$want_md5" = "$have_md5" ] && exit 0

want_ver=$(sed -n 's/^VERSION //p' "$EXP")
have_ver=$(python3 - "$IMG" <<'PY' 2>/dev/null
import sys, zlib, re
d = open(sys.argv[1], 'rb').read()
i = d.find(b'\x1f\x8b\x08')
raw = b''
if i >= 0:
    try:
        raw = zlib.decompressobj(16 + zlib.MAX_WBITS).decompress(d[i:])
    except Exception:
        pass
m = re.search(rb'Linux version [0-9][^\x00]{0,140}', raw)
print(m.group(0).decode('utf-8', 'replace').strip() if m else 'version unavailable')
PY
)

cat >&2 <<MSG
Kernel does not match $EXP
  file:     $IMG
  expected: $want_md5  $want_ver
  found:    $have_md5  $have_ver
Use a kernel with the L681 panel drivers. M681 images target a different board.
Update the expected digest only after verifying the replacement image.
Matching the digest identifies the image but does not establish that it boots.
MSG
echo "prebuilt-kernel: unexpected MD5 ($have_md5 instead of $want_md5)"
