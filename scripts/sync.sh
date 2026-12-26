#!/usr/bin/env bash
# Brings the animals over from Foreplay, the one place where they are edited.
#
#   scripts/sync.sh              fetches Foreplay's master and copies from it
#   scripts/sync.sh ../foreplay  copies from a clone you already have
#
# Everything under crates/ and docs/fauna is replaced. Never edit it here: a
# change belongs in https://github.com/xirtus/Foreplay and arrives by itself.
set -euo pipefail
cd "$(dirname "$0")/.."

from="${1:-}"
if [ -z "$from" ]; then
    from="$(mktemp -d)/foreplay"
    git clone -q --depth 1 --filter=blob:none --no-checkout https://github.com/xirtus/Foreplay "$from"
fi

# Fauna and every crate of Foreplay that it needs, however far down.
crates=""
next="foreplay-fauna"
while [ -n "$next" ]; do
    crates="$crates $next"
    needs=""
    for crate in $next; do
        needs="$needs $(git -C "$from" show "HEAD:crates/$crate/Cargo.toml" | sed -nE 's|.*path = "\.\./([a-z0-9-]+)".*|\1|p')"
    done
    next=""
    for crate in $needs; do
        case " $crates $next " in *" $crate "*) ;; *) next="${next:+$next }$crate" ;; esac
    done
done

# Only what git knows there, so that nothing unfinished slips in.
rm -rf crates docs/fauna
# shellcheck disable=SC2086
git -C "$from" archive HEAD docs/fauna Cargo.toml $(printf 'crates/%s ' $crates) | tar -x -f - -C . \
    --transform='s|^Cargo.toml$|.foreplay.toml|'

# Links to papers that live only in Foreplay lead there.
find crates -name '*.md' -exec sed -i -E \
    -e 's#\]\((\.\./)+docs/#](https://github.com/xirtus/Foreplay/blob/master/docs/#g' \
    -e 's#https://github.com/xirtus/Foreplay/blob/master/docs/fauna/#https://github.com/xirtus/fauna/blob/main/docs/fauna/#g' {} +

# The workspace, with the versions Foreplay uses.
{
    echo "# Written by scripts/sync.sh."
    echo "[workspace]"
    echo 'resolver = "3"'
    echo 'members = ["crates/*"]'
    echo
    sed -n '/^\[workspace.package\]/,/^$/p' .foreplay.toml
    echo "[workspace.dependencies]"
    cat crates/*/Cargo.toml | sed -nE 's/^([A-Za-z0-9_-]+)( *= *\{.*workspace *= *true.*)/\1/p' | sort -u |
        while read -r name; do grep -E "^$name = " .foreplay.toml; done
    echo
    sed -n '/^\[workspace.lints.rust\]/,/^$/p;/^\[workspace.lints.clippy\]/,/^$/p' .foreplay.toml
} > Cargo.toml
rm .foreplay.toml
git -C "$from" rev-parse HEAD > .foreplay-commit
cargo update --workspace --quiet
echo "Foreplay $(cut -c1-10 .foreplay-commit)"
