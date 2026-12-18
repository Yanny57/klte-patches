#!/usr/bin/env bash
#
# Applies the Galaxy S2 LOS 24.0 platform patches (patches/galaxys2-patches,
# pinned in klte.xml) and then the klte patches in patches/ on top of a synced
# LineageOS 24.0 tree.
#
# Usage: patches/klte-patches/LOS-24.0/apply.sh [source-root]
#   source-root defaults to the current directory

set -uo pipefail

HERE="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd -- "${1:-.}" && pwd)"
S2="$ROOT/patches/galaxys2-patches/LOS-24.0"

[ -d "$ROOT/.repo" ] || { echo "error: $ROOT is not a repo checkout" >&2; exit 1; }
[ -x "$S2/apply.sh" ] || { echo "error: $S2/apply.sh not found (repo sync first)" >&2; exit 1; }

echo "==> Galaxy S2 platform patches"
bash "$S2/apply.sh" "$ROOT" || { echo "error: galaxys2-patches failed to apply" >&2; exit 1; }

echo "==> klte patches"
rc=0
for dir in "$HERE"/patches/*/; do
    name=$(basename "$dir")
    case $name in
        hardware_qcom-caf_wlan)       path=hardware/qcom-caf/wlan ;;
        system_tools_mkbootimg)       path=system/tools/mkbootimg ;;
        vendor_qcom_opensource_power) path=vendor/qcom/opensource/power ;;
        *)                            path=${name/_//} ;;
    esac
    if git -C "$ROOT/$path" am --3way "$dir"/*.patch > /dev/null 2>&1; then
        echo "    ok      $path"
    else
        echo "    FAILED  $path (resolve with git am in that repo)"
        rc=1
    fi
done
exit $rc
