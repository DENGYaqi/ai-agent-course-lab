# LangGraph · 本地自反思RAG

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ 项目首页](../../../../../README.zh-CN.md) · [教程目录](../../README.zh-CN.md) · [离线阅读](../../index.html)

**本地模型怎样评价检索结果、事实依据和回答质量？**

**[中英对照](07-本地自反思RAG中英对照.html)** · [原理与独立实现](../../../../../03-核心技术/05-RAG/Self-RAG/README.zh-CN.md) · [论文与代码对照](../../../../../04-源码解析/论文复现/Self-RAG/README.zh-CN.md)

在 JupyterLab 中选择 **AI Agent Course Lab (Python 3.12)**。先运行 003，再在新内核中运行 004。两者都不需要密钥。保留 001 的文件名和内容，便于回查。

| 文件 | 阅读与验证 |
| --- | --- |
| [001 上游原件](001%2007-本地自反思RAG官方原版.ipynb) | 固定提交的原始文件。10 个正文单元，13 个代码单元，6 组上游输出。 |
| [002 中文全译](002%2007-本地自反思RAG官方教程中文版.ipynb) | 正文按原顺序翻译。展开对照栏查看注释、提示词、图示和结果。 |
| [003 代码逐段精讲](003%2007-本地自反思RAG代码逐段精讲.ipynb) | 校验 001 的 SHA-256，按行追踪原件。6 个代码单元。 |
| [004 执行流程验证](004%2007-本地自反思RAG执行流程验证.ipynb) | 用真实 LangGraph 和固定输入检查行为。7 个代码单元。 |

001 与 002 保留上游示例。执行前先检查依赖安装、网络访问、文件写入及 API 费用。003 与 004 的本地结果单独保存，外部服务和模型返回由固定样本代替。

[GitHub · 23961cff](https://github.com/langchain-ai/langgraph/blob/23961cff61a42b52525f3b20b4094d8d2fba1744/docs/docs/tutorials/rag/langgraph_self_rag_local.ipynb) · [来源与版本](来源与版本说明.md) · [本地依赖](requirements.txt) · [MIT · LangChain, Inc.](LICENSE)
