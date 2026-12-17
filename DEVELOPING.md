# Developing

## Layout

~~~text
skills/<skill-name>/
├── SKILL.md              # 必須。frontmatter の name はディレクトリ名と一致させる
├── agents/openai.yaml    # 必須。UI 用の display_name・short_description（日本語）
└── references/ scripts/  # 任意。その skill だけが使う資料・スクリプト
~~~

## Writing a Skill

- `SKILL.md` の frontmatter（`name`・`description`）と見出しは英語、本文は日本語で書く。コード・パス・コマンドは変えない
- `description` には「何をするか」と「使う場面・使わない場面」を書く
- skill は単体で導入できるようにする。他の skill やリポジトリルートへの相対依存を作らない
- 特定のサービス・アプリや業務ドメインに紐づく skill は、このリポジトリには入れない

## Naming

- skill 名は小文字・数字・ハイフンのみ（kebab-case）
- 動詞や主題から始める（例: `declutter-repo-docs`）

## Validation

~~~bash
scripts/validate-skills.sh
pre-commit run --all-files
~~~

## Commits and Branches

- コミットメッセージは Conventional Commits 形式
- 新規 skill の追加・既存 skill の大規模改修は PR 経由、軽微な修正は憲章の定めに従う
