# ReAct 原始论文索引

[核心技术目录](../README.zh-CN.md) · [技术术语表](ReAct技术术语表.md) · [本地官方教程原件](../../../../02-框架学习/LangGraph/官方教程/03-规划与推理/ReAct/001%20ReAct官方原版.ipynb) · [官方代码的 MIT 许可](../../../../02-框架学习/LangGraph/官方教程/03-规划与推理/ReAct/LICENSE)

## 论文及版本

**ReAct: Synergizing Reasoning and Acting in Language Models**

中文题名译作《ReAct：在语言模型中协同推理与行动》。作者为 Shunyu Yao、Jeffrey Zhao、Dian Yu、Nan Du、Izhak Shafran、Karthik Narasimhan、Yuan Cao。

2022-10-06 首次提交，2023-03-10 更新至 v3。[ICLR 2023 会议论文](https://openreview.net/forum?id=WE_vluYUL-X) · [作者项目](https://react-lm.github.io/) · [arXiv 版本记录](https://arxiv.org/abs/2210.03629) · [论文 PDF](https://arxiv.org/pdf/2210.03629)

[ReAct 论文解析及图表译注](ReAct论文解析-CSDN.md) · [旧版 LangChain 实现与日志对照](LangChain中ReAct的实现原理浅析-CSDN.md)

## 论文、中文文章与实现的对应关系

下文的单元号从 1 开始，按 [LangGraph 固定提交中的原始文件](https://github.com/langchain-ai/langgraph/blob/23961cff61a42b52525f3b20b4094d8d2fba1744/docs/docs/how-tos/react-agent-from-scratch.ipynb) 计算，Markdown 和代码都计数。运行时的执行计数不用于定位。

**为什么模型回复已经结束，应用却还在向外搜索？** 在电影查询日志中，模型三次调用的结束原因都是 `stop`。前两次生成的是搜索请求，第三次才给出影片和导演。因此判断整个任务是否完成，需要检查哪一层在返回，以及返回了什么。

| 对照对象 | 当前这一步产生什么 | 继续或停止的证据 |
| --- | --- | --- |
| 论文中的问答示例 | 思考、搜索、查找及环境返回的观察 | 用观察修正下一项行动，最后明确提交答案。 |
| 文章中的旧版文档检索智能体 | `Search[…]`、`Lookup[…]` 或 `Finish[…]` 文本 | 对照图 09、11、14，前两次模型结束后出现工具调用，第三次提交后执行器才返回。 |
| 固定教程的天气查询 | 结构化的 `tool_calls` 列表 | 第 10 单元的 `should_continue` 看最后一条消息有没有工具调用，第 12 单元把返回的字符串映射到工具或结束节点。 |

### 对着代码读一次

1. 第 6 单元定义状态，第 8 单元注册天气工具。先确认模型可请求的名称。
2. 第 10 单元里 `call_model` 产生消息，`tool_node` 用名称查表并传入参数，返回带原调用编号的消息。对照图 03–05 的文本草稿，就能分清两种实现各自如何保留上下文。
3. 第 12 单元在工具执行后再次进入模型。即使模型没有显式打印 Thought，仍可追踪结构化请求、观察、下一步选择和最终回复。
4. 回到论文结果，区分完全匹配、准确率、任务成功率和多次尝试中的最佳值。各自的任务、分母和比较对象不同。

## 使用范围

本页提供原始资料入口和源码阅读定位。论文作者的实验、教程保存的输出、中文作者的演示各有自己的条件。本页没有重新执行论文评测，也没有使用截图中的外部模型或服务。
