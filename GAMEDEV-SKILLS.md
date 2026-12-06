# Game-dev agent skills — provenance

The skills in [`.agents/skills/`](./.agents/skills/) are vendored from the
open-source project **[awesome-gamedev-agent-skills](https://github.com/gamedev-skills/awesome-gamedev-agent-skills)**
by Abhishek Barali / gamedev-skills (Apache-2.0 — see
[`GAMEDEV-SKILLS-LICENSE.txt`](./GAMEDEV-SKILLS-LICENSE.txt) and
[`GAMEDEV-SKILLS-NOTICE.txt`](./GAMEDEV-SKILLS-NOTICE.txt)).

| | |
|---|---|
| Source | https://github.com/gamedev-skills/awesome-gamedev-agent-skills |
| Installed layout | `.agents/skills/<skill-name>/SKILL.md` (flattened, per upstream `docs/INSTALLATION.md`) |
| Contents | 79 skills + `router` = 80 `SKILL.md` files |
| Engines covered | Godot, Unity, Unreal, Ebitengine, Phaser, PixiJS, three.js, Bevy, pygame, LÖVE, Defold, Roblox |
| Also includes | disciplines (AI, shaders, save systems, audio, level design, …), genres (platformer, roguelike, RPG, FPS, …), workflows (game jam, prototype, Steam/itch publish, docs) |

Exact upstream commit and install date for this copy are recorded in
[`GAMEDEV-SKILLS-SOURCE.txt`](./GAMEDEV-SKILLS-SOURCE.txt).

## How to use

Just describe the task to your coding agent, e.g. *"add a double jump to my
Godot player"* or *"make an inventory for my Unity RPG"*. The `router` skill
detects the engine from project files, classifies the task, and loads only
the matching 2–3 skills. You never need to name a skill directly — see
`.agents/skills/router/SKILL.md`.

`.agents/skills/` is the shared location read by Codex, Gemini CLI, GitHub
Copilot, Cursor, Windsurf, Cline, Kiro and other Agent-Skills-compatible
tools, so one copy serves every agent. (Claude Code users can alternatively
install upstream as a plugin — see the upstream README.)

## Updating

Re-download the latest upstream and re-install over `.agents/skills/`:

```bash
bash scripts/update-gamedev-skills.sh
git diff --stat   # review, then commit .agents/skills/ + GAMEDEV-SKILLS-SOURCE.txt
```

Or use the official installer instead (requires Node.js 22.20+):

```bash
npx skills add gamedev-skills/awesome-gamedev-agent-skills
```

## Removing

```bash
rm -rf .agents/skills scripts/update-gamedev-skills.sh \
       GAMEDEV-SKILLS.md GAMEDEV-SKILLS-SOURCE.txt \
       GAMEDEV-SKILLS-LICENSE.txt GAMEDEV-SKILLS-NOTICE.txt
```
