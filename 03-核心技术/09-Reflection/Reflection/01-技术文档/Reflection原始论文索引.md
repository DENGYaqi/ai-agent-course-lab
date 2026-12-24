# Reflection 原始论文索引

[核心技术目录](../README.zh-CN.md) · [技术术语表](Reflection技术术语表.md) · [本地官方教程原件](../../../../02-框架学习/LangGraph/官方教程/03-规划与推理/Reflection/001%20Reflection官方原版.ipynb) · [官方代码的 MIT 许可](../../../../02-框架学习/LangGraph/官方教程/03-规划与推理/Reflection/LICENSE)

## 论文及版本

**Self-Refine: Iterative Refinement with Self-Feedback**

中文题名译作《Self-Refine：利用自我反馈反复改进输出》。作者为 Aman Madaan、Niket Tandon、Prakhar Gupta、Skyler Hallinan、Luyu Gao、Sarah Wiegreffe、Uri Alon、Nouha Dziri、Shrimai Prabhumoye、Yiming Yang、Shashank Gupta、Bodhisattwa Prasad Majumder、Katherine Hermann、Sean Welleck、Amir Yazdanbakhsh、Peter Clark。

2023-03-30 首次提交，2023-05-25 更新至 v2。[NeurIPS 2023 正式版](https://proceedings.neurips.cc/paper_files/paper/2023/hash/91edff07232fb1b55a505a9e9f6c0ff3-Abstract-Conference.html) · [作者项目](https://selfrefine.info/) · [arXiv 版本记录](https://arxiv.org/abs/2303.17651) · [论文 PDF](https://arxiv.org/pdf/2303.17651)

[LangChain 的 Simple Reflection 说明](https://www.langchain.com/blog/reflection-agents) · [标题为 Reflection、实际介绍 Reflexion 的中文文章](../../Reflexion/01-技术文档/Reflection框架解析-CSDN.md) · [Reflexion 论文索引](../../Reflexion/01-技术文档/Reflexion原始论文索引.md)

## 论文、中文文章与实现的对应关系

下文的单元号从 1 开始，按 [LangGraph 固定提交中的原始文件](https://github.com/langchain-ai/langgraph/blob/23961cff61a42b52525f3b20b4094d8d2fba1744/docs/docs/tutorials/reflection/reflection.ipynb) 计算，Markdown 和代码都计数。运行时的执行计数不用于定位。

**只让模型重写一遍，和把具体意见交给它再改，有什么区别？** 基础反思循环把上轮稿件和审阅意见带入下一次生成。这个页面将 Self-Refine 作为相关研究来读。Reflection 是一类做法，不能给所有实现指定唯一一篇“原始论文”。

| 资料 | 反馈如何获得 | 下一轮使用什么 |
| --- | --- | --- |
| Self-Refine 论文 | 同一语言模型可承担生成、反馈和改写任务 | 以前的输出和针对该输出的反馈。 |
| LangGraph 基础 Reflection | 第 7–13 单元以作文和评语演示生成、批改、再写 | 第 15 单元保留第一条用户请求，切换后续消息在批改视角中的角色，再将批语作为 HumanMessage 提交给写作者。 |
| 标题为 Reflection 的中文解读 | 文章实际引用 Shinn 等人的 Reflexion，涉及外部评估、记忆和搜索 | 对照相邻 Reflexion 目录，避免把两个教程混作同一段源码。 |

### 用消息数验证结束条件

第 15 单元只在 generate 之后判断消息总数是否大于 6。以一条用户请求为起点，每个节点追加一条消息时，检查依次发生在 2、4、6、8 条消息处。第 6 条时条件仍为假。到第 8 条时结束，合计 4 次生成、3 次评论。若复用旧会话并加载既有消息，起始数量会改变。阅读时可对照第 16–19 单元的线程编号与最终状态。

## 使用范围

本页提供原始资料入口和源码阅读定位。论文作者的实验、教程保存的输出、中文作者的演示各有自己的条件。本页没有重新执行论文评测，也没有使用截图中的外部模型或服务。
