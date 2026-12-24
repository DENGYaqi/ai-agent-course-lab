# ReAct · 原理

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ プロジェクト](../../../README.ja.md) · [チュートリアル一覧](../../../02-框架学习/LangGraph/官方教程/README.ja.md) · [オフライン閲覧](../../../02-框架学习/LangGraph/官方教程/index.html)

**ReAct はいつツール呼び出しを終えるのか。**

[中英対訳](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/ReAct/ReAct中英对照.html) · [コード解説](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/ReAct/003%20ReAct代码逐段精讲.ipynb) · [動作検証](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/ReAct/004%20ReAct执行流程验证.ipynb)

[論文と実装の対応](../../../04-源码解析/论文复现/ReAct/README.ja.md)

[論文・出典索引](01-技术文档/ReAct原始论文索引.md) · [用語集](01-技术文档/ReAct技术术语表.md)

- [LangChain中ReAct的实现原理浅析-CSDN.md](01-技术文档/LangChain中ReAct的实现原理浅析-CSDN.md)
- [ReAct论文解析-CSDN.md](01-技术文档/ReAct论文解析-CSDN.md)

## 順に検証する

各ノートはローカルデータで独立して実行できます。分岐と停止条件を予測し、出力とアサーションを確認した後、Python 実装で全体を追います。

- [001 消息状态与增量合并.ipynb](02-原理解析/001%20消息状态与增量合并.ipynb)
- [002 工具绑定与调用请求.ipynb](02-原理解析/002%20工具绑定与调用请求.ipynb)
- [003 多工具执行与消息配对.ipynb](02-原理解析/003%20多工具执行与消息配对.ipynb)
- [004 条件路由与循环终止.ipynb](02-原理解析/004%20条件路由与循环终止.ipynb)

**[Python の独立実装](03-独立实现/001%20原生Python实现ReAct.ipynb)**
