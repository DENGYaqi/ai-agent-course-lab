# LLMCompiler · 原理

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ プロジェクト](../../../README.ja.md) · [チュートリアル一覧](../../../02-框架学习/LangGraph/官方教程/README.ja.md) · [オフライン閲覧](../../../02-框架学习/LangGraph/官方教程/index.html)

**LLMCompiler で独立したタスクを並行実行し、再計画する**

[中英対訳](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LLMCompiler/LLMCompiler中英对照.html) · [コード解説](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LLMCompiler/003%20LLMCompiler代码逐段精讲.ipynb) · [動作検証](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LLMCompiler/004%20LLMCompiler执行流程验证.ipynb)

[論文と実装の対応](../../../04-源码解析/论文复现/LLMCompiler/README.ja.md)

[論文・出典索引](01-技术文档/LLMCompiler原始论文索引.md) · [用語集](01-技术文档/LLMCompiler技术术语表.md)

- [LLMCompiler框架解析-CSDN.md](01-技术文档/LLMCompiler框架解析-CSDN.md)

## 順に検証する

各ノートはローカルデータで独立して実行できます。分岐と停止条件を予測し、出力とアサーションを確認した後、Python 実装で全体を追います。

- [001 流式解析与任务编号.ipynb](02-原理解析/001%20流式解析与任务编号.ipynb)
- [002 依赖图与参数解析.ipynb](02-原理解析/002%20依赖图与参数解析.ipynb)
- [003 就绪调度与实际并发.ipynb](02-原理解析/003%20就绪调度与实际并发.ipynb)
- [004 汇总决策与增量重规划.ipynb](02-原理解析/004%20汇总决策与增量重规划.ipynb)

**[Python の独立実装](03-独立实现/001%20原生Python实现LLMCompiler.ipynb)**
