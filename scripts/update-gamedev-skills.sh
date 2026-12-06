#!/usr/bin/env bash
# Re-download / update the awesome-gamedev-agent-skills vendored in .agents/skills/
# Source: https://github.com/gamedev-skills/awesome-gamedev-agent-skills
# Install layout follows upstream docs/INSTALLATION.md (flattened copy):
#   skills/<category>/<name>/SKILL.md  ->  .agents/skills/<name>/SKILL.md
#   router/                            ->  .agents/skills/router/
set -eu

REPO_URL="https://github.com/gamedev-skills/awesome-gamedev-agent-skills.git"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DEST="$ROOT/.agents/skills"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

echo "Cloning $REPO_URL ..."
git clone --depth 1 "$REPO_URL" "$TMP/upstream"
COMMIT="$(git -C "$TMP/upstream" rev-parse HEAD)"
echo "Upstream commit: $COMMIT"

rm -rf "$DEST"
mkdir -p "$DEST"

find "$TMP/upstream/skills" -name SKILL.md -type f -exec dirname {} \; | sort | while read -r d; do
  cp -R "$d" "$DEST/$(basename "$d")"
done
cp -R "$TMP/upstream/router" "$DEST/router"

cp "$TMP/upstream/LICENSE" "$ROOT/GAMEDEV-SKILLS-LICENSE.txt"
cp "$TMP/upstream/NOTICE" "$ROOT/GAMEDEV-SKILLS-NOTICE.txt" 2>/dev/null || true

{
  echo "source_url: https://github.com/gamedev-skills/awesome-gamedev-agent-skills"
  echo "upstream_commit: $COMMIT"
  echo "installed_at: $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "skill_count: $(find "$DEST" -maxdepth 2 -name SKILL.md | wc -l | tr -d ' ')"
} > "$ROOT/GAMEDEV-SKILLS-SOURCE.txt"

echo "Installed $(find "$DEST" -maxdepth 2 -name SKILL.md | wc -l | tr -d ' ') skills (incl. router) into .agents/skills/"
echo "Review the diff, then commit GAMEDEV-SKILLS-SOURCE.txt together with .agents/skills/."
