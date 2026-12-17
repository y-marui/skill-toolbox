---
description: "汎用 Agent Skills 集 skill-toolbox の AI 向けコンテキスト。skill の置き方と独立性、公開リポジトリとして書いてはいけない情報、憲章の参照手順、検証コマンドを定める"
---
# skill-toolbox — AI Context

汎用の Agent Skills を集めたリポジトリ。skill は `skills/<name>/` に置き、Claude Code と Codex の両方で使う。

## Reference Order

AI はタスク開始時に以下の順で参照する:

1. [README.md](README.md)（概要・インストール）
2. [DEVELOPING.md](DEVELOPING.md)（skill の書き方・検証・命名規則）

必要に応じて以下を参照する:
- [CONTRIBUTING.md](CONTRIBUTING.md)（PR・Issue ルール）
- [docs/architecture.md](docs/architecture.md)（構成）

## Rules

- skill は単体で使えるようにする。必要なスクリプト・参照文書は各 skill ディレクトリ内に置き、兄弟 skill やリポジトリルートへ依存しない
- 特定のサービス・業務ドメインに依存する skill は入れない（汎用のものだけ）
- 認証情報・個人情報・個人のパスやホスト名を書かない（公開リポジトリ）
- skill を追加・改名・削除したら、README と README-jp.md の Skills 表を同じ作業で更新する
- `docs/dev-charter/` は `git subtree` で導入したもので、直接編集しない

## Charter Lookup

憲章参照: [docs/dev-charter/CHARTER_INDEX.md](docs/dev-charter/CHARTER_INDEX.md) でトピックを特定してから該当ファイルのみ読む。

作業の着手前に、次のいずれかに該当するか確認する。該当する場合は、編集の前に手順に従う。

- CI/ワークフロー・リリース・依存関係・ライセンス・PR/ブランチ運用を変更する
- 判断に迷う、または憲章に関係する不明点がある

1. `docs/dev-charter/CHARTER_INDEX.md` で該当トピックのファイル（原則 1〜2 件）を特定し、そのファイルだけ読む
2. 参照後にユーザーへ提案・確認を行う

## Document Sync Rule

仕様・ルール・構成に変更が生じたとき、変更と同じ作業内で関連ドキュメントを更新する。
対象は docs/ 内のファイルに限らず、AI_CONTEXT.md・README.md 等のルートファイルも含む。

## AI Tool Assignments

- 使用ツール: Claude Code、Codex
- 標準担当の正本: `docs/dev-charter/AI_COLLABORATION_RULES.md` の「AI Tool Responsibilities」と「Rules for Multi-AI Usage」
- プロジェクト固有の上書き: なし

## Validation

`scripts/validate-skills.sh` と `pre-commit run --all-files` を実行する。
