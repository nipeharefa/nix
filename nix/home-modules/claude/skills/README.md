# Claude Code skills

Own skills, applied by home-manager (`nix/home-modules/claude.nix`) as symlinks
into `~/.claude/skills/<name>`.

## Adding a skill

1. Create `skills/<name>/SKILL.md` with frontmatter `name` (same as the folder)
   and `description`.
2. Extra files the skill references (reference docs, scripts) go in the same
   folder.
3. `git add` it — Nix only sees files tracked by git.

Folders starting with `_` are ignored (`_template` is a copy-me example).
Folders without `SKILL.md` are ignored too.
