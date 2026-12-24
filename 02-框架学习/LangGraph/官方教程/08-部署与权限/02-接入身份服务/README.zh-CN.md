# LangGraph · 接入身份服务

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ 项目首页](../../../../../README.zh-CN.md) · [教程目录](../../README.zh-CN.md) · [离线阅读](../../index.html)

**如何用真实身份服务替换固定令牌，并保留原有授权规则？**

**[中英对照](02-接入身份服务中英对照.html)**

在 JupyterLab 中选择 **AI Agent Course Lab (Python 3.12)**。先运行 003，再在新内核中运行 004。两者都不需要密钥。保留 001 的文件名和内容，便于回查。

| 文件 | 阅读与验证 |
| --- | --- |
| [001 上游原件](001%2002-接入身份服务官方原版.md) | 固定提交的原始文件。Markdown 原件，共 13 个围栏代码块。 |
| [002 中文全译](002%2002-接入身份服务官方教程中文版.md) | 正文按原顺序翻译。展开对照栏查看注释、提示词、图示和结果。 |
| [003 代码逐段精讲](003%2002-接入身份服务代码逐段精讲.ipynb) | 校验 001 的 SHA-256，按行追踪原件。6 个代码单元。 |
| [004 执行流程验证](004%2002-接入身份服务执行流程验证.ipynb) | 用真实 LangGraph 和固定输入检查行为。7 个代码单元。 |

001 与 002 保留上游示例。执行前先检查依赖安装、网络访问、文件写入及 API 费用。003 与 004 的本地结果单独保存，外部服务和模型返回由固定样本代替。

[GitHub · 23961cff](https://github.com/langchain-ai/langgraph/blob/23961cff61a42b52525f3b20b4094d8d2fba1744/docs/docs/tutorials/auth/add_auth_server.md) · [来源与版本](来源与版本说明.md) · [本地依赖](requirements.txt) · [MIT · LangChain, Inc.](LICENSE)
