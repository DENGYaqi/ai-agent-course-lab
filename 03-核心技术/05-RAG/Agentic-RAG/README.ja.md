# Agentic-RAG · 原理

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ プロジェクト](../../../README.ja.md) · [チュートリアル一覧](../../../02-框架学习/LangGraph/官方教程/README.ja.md) · [オフライン閲覧](../../../02-框架学习/LangGraph/官方教程/index.html)

**直接回答、検索、質問の書き換えを選び分ける**

[中英対訳](../../../02-框架学习/LangGraph/官方教程/05-检索增强/01-Agentic-RAG/01-Agentic-RAG中英对照.html) · [コード解説](../../../02-框架学习/LangGraph/官方教程/05-检索增强/01-Agentic-RAG/003%2001-Agentic-RAG代码逐段精讲.ipynb) · [動作検証](../../../02-框架学习/LangGraph/官方教程/05-检索增强/01-Agentic-RAG/004%2001-Agentic-RAG执行流程验证.ipynb)

[論文と実装の対応](../../../04-源码解析/论文复现/Agentic-RAG/README.ja.md)

[論文・出典索引](01-技术文档/Agentic-RAG来源索引.md) · [用語集](01-技术文档/Agentic-RAG技术术语表.md)

## 順に検証する

各ノートはローカルデータで独立して実行できます。分岐と停止条件を予測し、出力とアサーションを確認した後、Python 実装で全体を追います。

- [001 模型决策与检索工具.ipynb](02-原理解析/001%20模型决策与检索工具.ipynb)
- [002 消息历史与相关性判定.ipynb](02-原理解析/002%20消息历史与相关性判定.ipynb)
- [003 改写与再次调用模型.ipynb](02-原理解析/003%20改写与再次调用模型.ipynb)

**[Python の独立実装](03-独立实现/001%20原生Python实现Agentic-RAG.ipynb)**
