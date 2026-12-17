---
description: "skill-toolbox の構成。skills/ 配下の各 skill、検証スクリプト、憲章 subtree の役割と、skill の配布方法（固定 ref での取得）を示す"
---
# Architecture

## Overview

`skills/` 配下の各ディレクトリが 1 つの Agent Skill で、互いに独立している。

## Components

| パス | 役割 |
|---|---|
| `skills/<name>/SKILL.md` | skill 本体。frontmatter と手順 |
| `skills/<name>/agents/openai.yaml` | Codex など UI 向けの表示名と説明 |
| `scripts/validate-skills.sh` | skill の構造を検証する（CI と手元で実行） |
| `docs/dev-charter/` | 開発憲章（`git subtree`、直接編集しない） |

## Distribution

skill は固定した ref（コミット SHA）で取得される。取得元の宣言は利用側（dotfiles の `ai/skills/external.json` など）が持ち、
このリポジトリは取得方法を持たない。
