#!/bin/sh
# install.sh -- install project-harness-skill into an agent skills directory.
# Downloads the packaged archive from the latest GitHub Release (no git needed).
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/zerokkkk/project-harness-skill/main/install.sh | sh
# Optional: set PROJECT_HARNESS_INSTALL_DIR to a skills directory to override the
# default (~/.codex/skills). This skill is agent-agnostic; other agents just point
# the variable at their own skills location.
set -eu

REPO="zerokkkk/project-harness-skill"
NAME="project-harness-skill"
ASSET="$NAME.tar.gz"
SKILLS_DIR="${PROJECT_HARNESS_INSTALL_DIR:-$HOME/.codex/skills}"

say() { printf '%s\n' "$*" >&2; }
die() { say "error: $*"; exit 1; }

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

json="$(curl -fsSL "https://api.github.com/repos/$REPO/releases/latest" \
        || die "could not fetch the latest release")"
tag="$(printf '%s' "$json" | sed -n 's/.*"tag_name": *"\([^"]*\)".*/\1/p' | head -n1)"
[ -n "$tag" ] || die "could not resolve a release tag"

url="https://github.com/$REPO/releases/download/$tag/$ASSET"
say "==> downloading $tag $ASSET"
curl -fsSL "$url" -o "$tmp/$ASSET" || die "download failed -- does $tag ship $ASSET?"

sum_url="https://github.com/$REPO/releases/download/$tag/$ASSET.sha256"
curl -fsSL "$sum_url" -o "$tmp/$ASSET.sha256" || die "missing checksum asset ($ASSET.sha256)"
expected="$(awk 'NR == 1 {print $1}' "$tmp/$ASSET.sha256")"
if command -v sha256sum >/dev/null 2>&1; then
  actual="$(sha256sum "$tmp/$ASSET" | awk '{print $1}')"
else
  actual="$(shasum -a 256 "$tmp/$ASSET" | awk '{print $1}')"
fi
[ "$expected" = "$actual" ] || die "checksum mismatch"

tar -xzf "$tmp/$ASSET" -C "$tmp" || die "extraction failed"

mkdir -p "$SKILLS_DIR"
dest="$SKILLS_DIR/$NAME"
if [ -d "$dest" ]; then
  say "==> replacing existing install at $dest"
  rm -rf "$dest"
fi
mv "$tmp/$NAME" "$dest" || die "cannot move into $SKILLS_DIR"

say "==> installed $NAME to $dest"
say "==> done. Point your project's AGENTS.md/CLAUDE.md at @project-harness-skill."