# Agentic-RAG 来源索引

[学习目录](../README.zh-CN.md) · [术语表](Agentic-RAG技术术语表.md)

本篇以 LangGraph 的检索智能体教程为直接来源。Agentic RAG 是一种工作流设计。下列论文介绍基础 RAG，不能据此把整个检索决策图归给该论文。

## 背景论文

**Retrieval-Augmented Generation for Knowledge-Intensive NLP Tasks**

中文题名译作《面向知识密集型自然语言处理任务的检索增强生成》。作者为 Patrick Lewis、Ethan Perez、Aleksandra Piktus、Fabio Petroni、Vladimir Karpukhin、Naman Goyal、Heinrich Küttler、Mike Lewis、Wen-tau Yih、Tim Rocktäschel、Sebastian Riedel、Douwe Kiela。

NeurIPS 2020。2020-05-22 首次提交，2021-04-12 更新至 v4 · [arXiv 版本记录](https://arxiv.org/abs/2005.11401) · [论文 PDF](https://arxiv.org/pdf/2005.11401)

## 对照教程

- 检索智能体　[本地官方原版](../../../../02-框架学习/LangGraph/官方教程/05-检索增强/01-Agentic-RAG/001%2001-Agentic-RAG官方原版.md) · [固定版本源码](https://github.com/langchain-ai/langgraph/blob/23961cff61a42b52525f3b20b4094d8d2fba1744/docs/docs/tutorials/rag/langgraph_agentic_rag.md) · [原版 MIT 许可](../../../../02-框架学习/LangGraph/官方教程/05-检索增强/01-Agentic-RAG/LICENSE)

行号以本地原始 Markdown 为准，从第 1 行开始，代码围栏和空行也计数。 这些定位对应 LangGraph 提交 `23961cff61a42b52525f3b20b4094d8d2fba1744`。

## 检索工具什么时候才会执行

基础 RAG 论文研究如何将预训练模型中的参数化记忆与可检索索引中的外部资料结合。教程进一步把检索做成可选工具，再用图控制调用、结果检查与重写。要定位“直接回答还是先查资料”这个选择，应打开上面的 LangGraph 原始 Markdown。

| 章节与行号 | 实际行为 | 可检查的证据 |
| --- | --- | --- |
| §1–2，第 39–109 行 | 获取并预处理材料，构造检索器及工具 | 看检索工具被赋予的名称和用途说明。 |
| §3，第 110–180 行 | 绑定工具后把消息交给模型 | 用问候语与有检索需求的提问比较，查看是否出现工具调用。 |
| §4，第 181–294 行 | 检查最初的问题及最近一次检索内容 | 第 214、215 行分别取第一个和最后一个消息，第 228、230 行返回两个分支。 |
| §5–6，第 295–418 行 | 重写原始问题或依据资料生成答案 | 重写结果追加为用户消息。生成节点仍使用首条问题与末条上下文。 |
| §7，第 419–478 行 | 组装条件边和回路 | 第 445–463 行将工具请求映射到 retrieve，其余直接结束。评分后可生成答案或回到提问决策。 |
| §8，第 479 行起 | 流式执行图 | 从节点更新顺序确认走过了哪些分支。 |

### 三条路径

1. 直接回答。模型没有请求工具，条件边到 END，检索器没有运行。
2. 检索后回答。模型申请工具，ToolNode 执行检索，相关性检查通过，再生成答案。
3. 检索后改写。资料不合适时先重写问题，回到模型决策节点。下一步仍有直接回答或请求检索两种可能。

因此“重写过一次”不能自动推出“检索了两次”。还需观察新一轮模型有没有真的请求工具。

## 证据范围

这里对照了论文记录与上述版本的代码。论文实验、官方文件保存的示例输出和本地执行结果需分别引用。本页不主张已重新运行论文基准或调用外部服务。
