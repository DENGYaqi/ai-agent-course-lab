# Adaptive-RAG · 论文与代码

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ 项目首页](../../../README.zh-CN.md) · [教程目录](../../../02-框架学习/LangGraph/官方教程/README.zh-CN.md) · [离线阅读](../../../02-框架学习/LangGraph/官方教程/index.html)

**Adaptive-RAG: Learning to Adapt Retrieval-Augmented Large Language Models through Question Complexity**

[论文与来源索引](../../../03-核心技术/05-RAG/Adaptive-RAG/01-技术文档/Adaptive-RAG原始论文索引.md) · [技术术语表](../../../03-核心技术/05-RAG/Adaptive-RAG/01-技术文档/Adaptive-RAG技术术语表.md)

索引说明论文、教程和本地实验之间的差异。这里复现关键机制，未重跑论文的模型评测。

**如何在向量库和网页搜索之间选择，再检查答案是否有依据？**

[中英对照](../../../02-框架学习/LangGraph/官方教程/05-检索增强/02-自适应RAG/02-自适应RAG中英对照.html) · [代码逐段精讲](../../../02-框架学习/LangGraph/官方教程/05-检索增强/02-自适应RAG/003%2002-自适应RAG代码逐段精讲.ipynb) · [执行流程验证](../../../02-框架学习/LangGraph/官方教程/05-检索增强/02-自适应RAG/004%2002-自适应RAG执行流程验证.ipynb)

**改用本地模型后，自适应路由和重试条件如何变化？**

[中英对照](../../../02-框架学习/LangGraph/官方教程/05-检索增强/03-本地自适应RAG/03-本地自适应RAG中英对照.html) · [代码逐段精讲](../../../02-框架学习/LangGraph/官方教程/05-检索增强/03-本地自适应RAG/003%2003-本地自适应RAG代码逐段精讲.ipynb) · [执行流程验证](../../../02-框架学习/LangGraph/官方教程/05-检索增强/03-本地自适应RAG/004%2003-本地自适应RAG执行流程验证.ipynb)

[原理解析](../../../03-核心技术/05-RAG/Adaptive-RAG/README.zh-CN.md) · [原生 Python](../../../03-核心技术/05-RAG/Adaptive-RAG/03-独立实现/001%20原生Python实现Adaptive-RAG.ipynb)

- [001 按问题选择数据源.ipynb](../../../03-核心技术/05-RAG/Adaptive-RAG/02-原理解析/001%20按问题选择数据源.ipynb)
- [002 逐篇过滤与查询改写.ipynb](../../../03-核心技术/05-RAG/Adaptive-RAG/02-原理解析/002%20逐篇过滤与查询改写.ipynb)
- [003 事实核验与问题匹配.ipynb](../../../03-核心技术/05-RAG/Adaptive-RAG/02-原理解析/003%20事实核验与问题匹配.ipynb)
