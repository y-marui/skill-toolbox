---
name: declutter-repo-docs
description: "Declutter a repository's documentation (charter, AI context files, README, operating rules) so an AI reads less and decides without hesitation. Removes statements that tool defaults already satisfy and duplicates across files at once, and proposes the rest item by item for the user's decision. Use when the user asks for 断捨離, pruning, slimming, or deduplicating repository docs or AI instructions; do not use to write new documentation or to change a project's rules."
---

# Declutter Repo Docs

リポジトリのドキュメント類（憲章・AI コンテキスト・README・運用ルール）から不要な記述を減らし、AI が迷わず動ける状態にする。

削る基準は「消しても AI の動きが変わらない」か「消したほうが動きやすい」こと。AI が読むコストを下げ、判断のぶれを減らすのが目的で、規則そのものを変えるのが目的ではない。

## Start: Ask First

作業の前に、次の 2 点をまとめて 1 回だけ聞く。前提が変わると削る範囲が大きく動くため、推測で進めない。

- 対象範囲: どのリポジトリ・ディレクトリ・ファイルを対象にするか
- 最近変わった運用前提: 環境・インフラ・使用ツール・ワークフローの変更（例: runner の移行、CI の変更、使わなくなったツール）

回答後、対象ファイルを全文読み、参照関係（索引・リンク・manifest・日英ペアなど）も把握してから分類に入る。

## Phase 1: Act Now and Report

次の 2 種類は、確認なしで削除して報告する。

- 標準動作で満たされる記述: 使用ツール（Claude Code・git・GitHub など）のデフォルト挙動と同じことを述べているもの
- 他ファイルとの重複: 正本が別にあるのに同じ内容を写しているもの。正本側を残し、重複側を削る

削るのは明らかに該当するものだけ。判断が割れるものは Phase 2 に回す。

## Phase 2: Propose, Do Not Execute

次の 3 種類は、提案だけして実行しない。

- 細かすぎるもの
- 一般的な開発フローから外れているもの
- 削ると効率が上がるもの

ファイルの統廃合も提案してよい。各項目に次を付ける。

- ID（`D1`、`D2`…）
- 対象（ファイルと箇所）
- おすすめ（削除 / 圧縮 / 統合 / 残す）
- 理由（削っても動きが変わらない根拠、または動きやすくなる根拠）

ユーザーが項目ごとに答えたら、その答えのとおりに実行する。答えのない項目は実行しない。

## Rules

- 削除と圧縮を区別する。圧縮では、拘束力のある規則（MUST・禁止・判定条件）を落とさない。
- 削除するときに、新しい説明文を足さない。
- 「残す」と決まった項目は決定ログに記録し、次回から再提案しない。決定ログの置き場所が既にあればそこに追記し、なければ最初に置き場所をユーザーに確認する。
- 削除・改名の前に、参照元（索引・リンク・manifest・日英ペアなど）を日本語と英語の両方のキーワードで grep し、同期更新する。
- 統合が仕組み上できない場合（生成・配布の都合など）は、無理に進めず理由を報告する。

## Verify

- リポジトリの lint や pre-commit を通す。
- Markdown に埋め込んだコードブロック（YAML・シェルなど）は機械検査されないため、削った箇所の前後を目視で確認する。
- 完了前に、別視点のレビュー（advisor など）を 1 回通す。使えるレビュー手段がなければ、その旨を最終報告に書く。

## Progress

- 区切りごとにコミットする。
- push と PR 作成は、ユーザーの指示があるまで行わない。

## Final Report

最終報告は次の 3 つに分けて書く。

- 実行した内容
- 見送った内容と理由
- 検証できた範囲と未検証の範囲
