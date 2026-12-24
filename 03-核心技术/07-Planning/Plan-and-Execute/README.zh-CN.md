# Plan-and-Execute · 原理解析

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ 项目首页](../../../README.zh-CN.md) · [教程目录](../../../02-框架学习/LangGraph/官方教程/README.zh-CN.md) · [离线阅读](../../../02-框架学习/LangGraph/官方教程/index.html)

**执行一项任务后，怎样利用结果修改剩余计划？**

[中英对照](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/Plan-and-Execute/Plan-and-Execute中英对照.html) · [代码逐段精讲](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/Plan-and-Execute/003%20Plan-and-Execute代码逐段精讲.ipynb) · [执行流程验证](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/Plan-and-Execute/004%20Plan-and-Execute执行流程验证.ipynb)

[论文与实现对照](../../../04-源码解析/论文复现/Plan-and-Execute/README.zh-CN.md)

[论文与来源索引](01-技术文档/Plan-and-Execute原始论文索引.md) · [技术术语表](01-技术文档/Plan-and-Execute技术术语表.md)

- [Plan-and-Solve论文解析-CSDN.md](01-技术文档/Plan-and-Solve论文解析-CSDN.md)

## 按步骤验证

每份笔记使用独立的本地数据，可在新的 Python 内核中运行。先预测分支和停止条件，再检查打印值与断言。最后运行原生 Python 实现，连起来看各步骤怎样传递状态。

- [001 目标拆解与有序计划.ipynb](02-原理解析/001%20目标拆解与有序计划.ipynb)
- [002 单步执行与历史累积.ipynb](02-原理解析/002%20单步执行与历史累积.ipynb)
- [003 根据观察重规划.ipynb](02-原理解析/003%20根据观察重规划.ipynb)
- [004 响应路由与终止保护.ipynb](02-原理解析/004%20响应路由与终止保护.ipynb)

**[原生 Python 完整实现](03-独立实现/001%20原生Python实现Plan-and-Execute.ipynb)**
