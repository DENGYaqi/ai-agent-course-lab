# LangGraph · ローカル版 CRAG

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ プロジェクト](../../../../../README.ja.md) · [チュートリアル一覧](../../README.ja.md) · [オフライン閲覧](../../index.html)

**ローカル版 CRAG がウェブ検索に移る条件を調べる**

**[中英対訳](05-本地纠错RAG中英对照.html)** · [原理と独立実装](../../../../../03-核心技术/05-RAG/CRAG/README.ja.md) · [論文とコード](../../../../../04-源码解析/论文复现/CRAG/README.ja.md)

JupyterLab で **AI Agent Course Lab (Python 3.12)** を選び、003 と 004 を新しいカーネルで順に実行します。キーは不要です。001 の名前と内容は変更しないでください。

| ファイル | 確認内容 |
| --- | --- |
| [001 原本](001%2005-本地纠错RAG官方原版.ipynb) | 指定コミットの原本。本文 12 セル、コード 13 セル、保存済み出力 7 件。 |
| [002 中国語全訳](002%2005-本地纠错RAG官方教程中文版.ipynb) | 原文順の中国語訳。注釈、プロンプト、図、結果の対訳を展開できます。 |
| [003 コード解説](003%2005-本地纠错RAG代码逐段精讲.ipynb) | 001 の SHA-256 を確認し、6 個のコードセルで該当箇所を追います。 |
| [004 動作検証](004%2005-本地纠错RAG执行流程验证.ipynb) | LangGraph と固定入力で検証します。コードは 7 セルです。 |

001 と 002 の実行前に、依存関係、通信、ファイル書き込み、API 料金を確認してください。003 と 004 の結果は別に保存し、外部サービスやモデル応答には固定例を使っています。

[GitHub · 23961cff](https://github.com/langchain-ai/langgraph/blob/23961cff61a42b52525f3b20b4094d8d2fba1744/docs/docs/tutorials/rag/langgraph_crag_local.ipynb) · [出典と版](来源与版本说明.md) · [ローカル依存関係](requirements.txt) · [MIT · LangChain, Inc.](LICENSE)
