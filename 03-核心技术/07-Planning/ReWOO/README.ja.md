# ReWOO · 原理

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ プロジェクト](../../../README.ja.md) · [チュートリアル一覧](../../../02-框架学习/LangGraph/官方教程/README.ja.md) · [オフライン閲覧](../../../02-框架学习/LangGraph/官方教程/index.html)

**ReWOO で実行前に証拠変数を使って計画を立てる**

[中英対訳](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/ReWOO/ReWOO中英对照.html) · [コード解説](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/ReWOO/003%20ReWOO代码逐段精讲.ipynb) · [動作検証](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/ReWOO/004%20ReWOO执行流程验证.ipynb)

[論文と実装の対応](../../../04-源码解析/论文复现/ReWOO/README.ja.md)

[論文・出典索引](01-技术文档/ReWOO原始论文索引.md) · [用語集](01-技术文档/ReWOO技术术语表.md)

- [ReWOO框架解析-CSDN.md](01-技术文档/ReWOO框架解析-CSDN.md)

## 順に検証する

各ノートはローカルデータで独立して実行できます。分岐と停止条件を予測し、出力とアサーションを確認した後、Python 実装で全体を追います。

- [001 一次规划与步骤解析.ipynb](02-原理解析/001%20一次规划与步骤解析.ipynb)
- [002 证据变量与引用替换.ipynb](02-原理解析/002%20证据变量与引用替换.ipynb)
- [003 工作节点与进度路由.ipynb](02-原理解析/003%20工作节点与进度路由.ipynb)
- [004 求解器与证据核验.ipynb](02-原理解析/004%20求解器与证据核验.ipynb)

**[Python の独立実装](03-独立实现/001%20原生Python实现ReWOO.ipynb)**
