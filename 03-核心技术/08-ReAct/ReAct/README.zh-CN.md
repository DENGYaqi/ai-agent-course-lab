# ReAct · 原理解析

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ 项目首页](../../../README.zh-CN.md) · [教程目录](../../../02-框架学习/LangGraph/官方教程/README.zh-CN.md) · [离线阅读](../../../02-框架学习/LangGraph/官方教程/index.html)

**工具返回以后，ReAct 凭什么决定继续调用还是结束？**

[中英对照](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/ReAct/ReAct中英对照.html) · [代码逐段精讲](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/ReAct/003%20ReAct代码逐段精讲.ipynb) · [执行流程验证](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/ReAct/004%20ReAct执行流程验证.ipynb)

[论文与实现对照](../../../04-源码解析/论文复现/ReAct/README.zh-CN.md)

[论文与来源索引](01-技术文档/ReAct原始论文索引.md) · [技术术语表](01-技术文档/ReAct技术术语表.md)

- [LangChain中ReAct的实现原理浅析-CSDN.md](01-技术文档/LangChain中ReAct的实现原理浅析-CSDN.md)
- [ReAct论文解析-CSDN.md](01-技术文档/ReAct论文解析-CSDN.md)

## 按步骤验证

每份笔记使用独立的本地数据，可在新的 Python 内核中运行。先预测分支和停止条件，再检查打印值与断言。最后运行原生 Python 实现，连起来看各步骤怎样传递状态。

- [001 消息状态与增量合并.ipynb](02-原理解析/001%20消息状态与增量合并.ipynb)
- [002 工具绑定与调用请求.ipynb](02-原理解析/002%20工具绑定与调用请求.ipynb)
- [003 多工具执行与消息配对.ipynb](02-原理解析/003%20多工具执行与消息配对.ipynb)
- [004 条件路由与循环终止.ipynb](02-原理解析/004%20条件路由与循环终止.ipynb)

**[原生 Python 完整实现](03-独立实现/001%20原生Python实现ReAct.ipynb)**
