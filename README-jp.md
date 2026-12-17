# skill-toolbox

> **このファイルは正本（日本語版）です。**
> 英語版（参照）は [README.md](README.md) を参照してください。

特定のサービスや業務ドメインに依存しない、汎用の Agent Skills を集めたリポジトリ。
Claude Code と Codex で同じ skill を使えるよう、`SKILL.md` 形式で管理する。

## Skills

| Skill | 用途 |
|---|---|
| [declutter-repo-docs](skills/declutter-repo-docs/SKILL.md) | 断捨離。リポジトリの文書（憲章・AI コンテキスト・README・運用ルール）から不要な記述を減らし、AI が迷わず動ける状態にする |

## Installation

skill は `skills/<name>/` として単体で使える。各 skill のディレクトリに必要なファイルをすべて置く。

- Claude Code: `skills/<name>` を `~/.claude/skills/<name>` へ置く（シンボリックリンクでよい）
- Codex: `skills/<name>` を `~/.agents/skills/<name>` へ置く

[dotfiles](https://github.com/y-marui/dotfiles) を使う環境では、`ai/skills/external.json` の宣言により
`dots claude apply --skill-only` / `dots codex apply --skill-only` で自動的に導入される。

## Development

- 構成と規約: [DEVELOPING.md](DEVELOPING.md)
- 構造: [docs/architecture.md](docs/architecture.md)
- 検証: `scripts/validate-skills.sh` と `pre-commit run --all-files`

## License

[MIT](LICENSE)

---
*この文書には英語版 [README.md](README.md) があります。編集時は同一コミットで更新してください。*
