# Reflection · 原理

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ プロジェクト](../../../README.ja.md) · [チュートリアル一覧](../../../02-框架学习/LangGraph/官方教程/README.ja.md) · [オフライン閲覧](../../../02-框架学习/LangGraph/官方教程/index.html)

**Reflection で下書きを執筆者と批評者の間で改訂する**

[中英対訳](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/Reflection/Reflection中英对照.html) · [コード解説](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/Reflection/003%20Reflection代码逐段精讲.ipynb) · [動作検証](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/Reflection/004%20Reflection执行流程验证.ipynb)

[論文と実装の対応](../../../04-源码解析/论文复现/Reflection/README.ja.md)

[論文・出典索引](01-技术文档/Reflection原始论文索引.md) · [用語集](01-技术文档/Reflection技术术语表.md)

- [Reflection框架解析-CSDN.md](../Reflexion/01-技术文档/Reflection框架解析-CSDN.md)

## 順に検証する

各ノートはローカルデータで独立して実行できます。分岐と停止条件を予測し、出力とアサーションを確認した後、Python 実装で全体を追います。

- [001 同一模型的两个角色.ipynb](02-原理解析/001%20同一模型的两个角色.ipynb)
- [002 批评者视角与消息转换.ipynb](02-原理解析/002%20批评者视角与消息转换.ipynb)
- [003 反馈驱动的逐轮修订.ipynb](02-原理解析/003%20反馈驱动的逐轮修订.ipynb)
- [004 迭代边界与会话隔离.ipynb](02-原理解析/004%20迭代边界与会话隔离.ipynb)

**[Python の独立実装](03-独立实现/001%20原生Python实现Reflection.ipynb)**
