# skill-toolbox

> **This is the reference (English) version.**
> The canonical (Japanese) version is [README-jp.md](README-jp.md).

A collection of general-purpose Agent Skills that do not depend on a specific service or business domain.
Each skill is a self-contained `SKILL.md` package that works in both Claude Code and Codex.

## Skills

| Skill | Purpose |
|---|---|
| [declutter-repo-docs](skills/declutter-repo-docs/SKILL.md) | Declutter repository documentation (charter, AI context files, README, operating rules) so an AI reads less and decides without hesitation |

## Installation

Each skill under `skills/<name>/` is usable on its own and ships every file it needs.

- Claude Code: place `skills/<name>` at `~/.claude/skills/<name>` (a symlink is fine)
- Codex: place `skills/<name>` at `~/.agents/skills/<name>`

Environments that use [dotfiles](https://github.com/y-marui/dotfiles) get these skills automatically:
they are declared in `ai/skills/external.json` and installed by
`dots claude apply --skill-only` / `dots codex apply --skill-only`.

## Development

- Layout and conventions: [DEVELOPING.md](DEVELOPING.md)
- Structure: [docs/architecture.md](docs/architecture.md)
- Validation: `scripts/validate-skills.sh` and `pre-commit run --all-files`

## License

[MIT](LICENSE)

---
*This document has a Japanese canonical version [README-jp.md](README-jp.md). Update both in the same commit when editing.*
