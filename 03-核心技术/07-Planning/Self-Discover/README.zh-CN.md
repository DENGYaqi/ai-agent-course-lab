# Self-Discover · 原理解析

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ 项目首页](../../../README.zh-CN.md) · [教程目录](../../../02-框架学习/LangGraph/官方教程/README.zh-CN.md) · [离线阅读](../../../02-框架学习/LangGraph/官方教程/index.html)

**Self-Discover 怎样选择推理模块，再用它们解答具体问题？**

[中英对照](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/Self-Discover/Self-Discover中英对照.html) · [代码逐段精讲](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/Self-Discover/003%20Self-Discover代码逐段精讲.ipynb) · [执行流程验证](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/Self-Discover/004%20Self-Discover执行流程验证.ipynb)

[论文与实现对照](../../../04-源码解析/论文复现/Self-Discover/README.zh-CN.md)

[论文与来源索引](01-技术文档/Self-Discover原始论文索引.md) · [技术术语表](01-技术文档/Self-Discover技术术语表.md)

## 按步骤验证

每份笔记使用独立的本地数据，可在新的 Python 内核中运行。先预测分支和停止条件，再检查打印值与断言。最后运行原生 Python 实现，连起来看各步骤怎样传递状态。

- [001 通用模块的选择与适配.ipynb](02-原理解析/001%20通用模块的选择与适配.ipynb)
- [002 任务结构的生成与执行.ipynb](02-原理解析/002%20任务结构的生成与执行.ipynb)
- [003 四阶段状态传递.ipynb](02-原理解析/003%20四阶段状态传递.ipynb)

**[原生 Python 完整实现](03-独立实现/001%20原生Python实现Self-Discover.ipynb)**
