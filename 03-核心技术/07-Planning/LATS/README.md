# LATS · Search and planning

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ Project](../../../README.md) · [LangGraph tutorial](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LATS/README.md) · [Paper and implementation](../../../04-源码解析/论文复现/LATS/README.md)

Which video is longer, P8 or P9? By how much? These nine Chinese exercises and one independent Python implementation use fixed course data and local feedback. They run independently with the standard library. Predict each output before executing it.

[CSDN article in Chinese](01-技术文档/LATS框架解析-CSDN.md) · [Glossary](01-技术文档/LATS技术术语表.md) · [Paper index](01-技术文档/LATS原始论文索引.md)

## Follow the search tree

- [001 Represent a tree and its nodes](02-原理解析/001%20树结构与节点定义.ipynb)
- [002 Monte Carlo tree search](02-原理解析/002%20蒙特卡洛树搜索原理.ipynb)
- [003 Select a node with UCT](02-原理解析/003%20节点选择机制.ipynb)
- [004 Generate candidate actions](02-原理解析/004%20候选节点生成机制.ipynb)
- [005 Execute actions and tools](02-原理解析/005%20Agent行动与工具执行.ipynb)
- [006 Reflect and score](02-原理解析/006%20反思与评分机制.ipynb)
- [007 Backpropagate rewards](02-原理解析/007%20奖励反向传播机制.ipynb)
- [008 Check when to stop](02-原理解析/008%20搜索终止条件.ipynb)
- [009 Select the best result](02-原理解析/009%20最优结果选择机制.ipynb)

**[Full example in plain Python](03-独立实现/001%20原生Python实现LATS.ipynb)**

The local example uses 3,350 s and 1,756 s. P8 is longer by **26 min 34 s**. The five-node tree illustrates the algorithm with fixed observations. It does not measure a live model.

[Read English and Chinese side by side](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LATS/LATS中英对照.html) · [Annotated walkthrough](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LATS/003%20LATS代码逐段精讲.ipynb) · [Offline LangGraph experiment](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LATS/004%20LATS执行流程验证.ipynb)

Course examples and local tests are separate from upstream results. The CSDN article keeps its own attribution and license.
