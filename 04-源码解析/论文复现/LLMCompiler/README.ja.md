# LLMCompiler · 論文とコード

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ プロジェクト](../../../README.ja.md) · [チュートリアル一覧](../../../02-框架学习/LangGraph/官方教程/README.ja.md) · [オフライン閲覧](../../../02-框架学习/LangGraph/官方教程/index.html)

**An LLM Compiler for Parallel Function Calling**

[論文・出典索引](../../../03-核心技术/07-Planning/LLMCompiler/01-技术文档/LLMCompiler原始论文索引.md) · [用語集](../../../03-核心技术/07-Planning/LLMCompiler/01-技术文档/LLMCompiler技术术语表.md)

- [LLMCompiler框架解析-CSDN.md](../../../03-核心技术/07-Planning/LLMCompiler/01-技术文档/LLMCompiler框架解析-CSDN.md)

索引は論文、チュートリアル、ローカル実験の違いを示します。主要な仕組みを再現し、論文のベンチマークは再実行していません。

**LLMCompiler で独立したタスクを並行実行し、再計画する**

[中英対訳](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LLMCompiler/LLMCompiler中英对照.html) · [コード解説](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LLMCompiler/003%20LLMCompiler代码逐段精讲.ipynb) · [動作検証](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LLMCompiler/004%20LLMCompiler执行流程验证.ipynb)

[原理](../../../03-核心技术/07-Planning/LLMCompiler/README.ja.md) · [Python 実装](../../../03-核心技术/07-Planning/LLMCompiler/03-独立实现/001%20原生Python实现LLMCompiler.ipynb)

- [001 流式解析与任务编号.ipynb](../../../03-核心技术/07-Planning/LLMCompiler/02-原理解析/001%20流式解析与任务编号.ipynb)
- [002 依赖图与参数解析.ipynb](../../../03-核心技术/07-Planning/LLMCompiler/02-原理解析/002%20依赖图与参数解析.ipynb)
- [003 就绪调度与实际并发.ipynb](../../../03-核心技术/07-Planning/LLMCompiler/02-原理解析/003%20就绪调度与实际并发.ipynb)
- [004 汇总决策与增量重规划.ipynb](../../../03-核心技术/07-Planning/LLMCompiler/02-原理解析/004%20汇总决策与增量重规划.ipynb)
