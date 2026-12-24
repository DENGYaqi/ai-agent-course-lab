# Plan-and-Execute · 原理

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ プロジェクト](../../../README.ja.md) · [チュートリアル一覧](../../../02-框架学习/LangGraph/官方教程/README.ja.md) · [オフライン閲覧](../../../02-框架学习/LangGraph/官方教程/index.html)

**一つのタスクが終わるたびに残りの計画を更新する**

[中英対訳](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/Plan-and-Execute/Plan-and-Execute中英对照.html) · [コード解説](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/Plan-and-Execute/003%20Plan-and-Execute代码逐段精讲.ipynb) · [動作検証](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/Plan-and-Execute/004%20Plan-and-Execute执行流程验证.ipynb)

[論文と実装の対応](../../../04-源码解析/论文复现/Plan-and-Execute/README.ja.md)

[論文・出典索引](01-技术文档/Plan-and-Execute原始论文索引.md) · [用語集](01-技术文档/Plan-and-Execute技术术语表.md)

- [Plan-and-Solve论文解析-CSDN.md](01-技术文档/Plan-and-Solve论文解析-CSDN.md)

## 順に検証する

各ノートはローカルデータで独立して実行できます。分岐と停止条件を予測し、出力とアサーションを確認した後、Python 実装で全体を追います。

- [001 目标拆解与有序计划.ipynb](02-原理解析/001%20目标拆解与有序计划.ipynb)
- [002 单步执行与历史累积.ipynb](02-原理解析/002%20单步执行与历史累积.ipynb)
- [003 根据观察重规划.ipynb](02-原理解析/003%20根据观察重规划.ipynb)
- [004 响应路由与终止保护.ipynb](02-原理解析/004%20响应路由与终止保护.ipynb)

**[Python の独立実装](03-独立实现/001%20原生Python实现Plan-and-Execute.ipynb)**
