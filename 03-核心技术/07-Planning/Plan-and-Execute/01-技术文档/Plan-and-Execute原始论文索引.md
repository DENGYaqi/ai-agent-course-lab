# Plan-and-Execute 原始论文索引

[核心技术目录](../README.zh-CN.md) · [技术术语表](Plan-and-Execute技术术语表.md) · [本地官方教程原件](../../../../02-框架学习/LangGraph/官方教程/03-规划与推理/Plan-and-Execute/001%20Plan-and-Execute官方原版.ipynb) · [官方代码的 MIT 许可](../../../../02-框架学习/LangGraph/官方教程/03-规划与推理/Plan-and-Execute/LICENSE)

## 论文及版本

**Plan-and-Solve Prompting: Improving Zero-Shot Chain-of-Thought Reasoning by Large Language Models**

中文题名译作《计划后求解提示：改进大语言模型的零样本思维链推理》。作者为 Lei Wang、Wanyu Xu、Yihuai Lan、Zhiqiang Hu、Yunshi Lan、Roy Ka-Wei Lee、Ee-Peng Lim。

2023-05-06 首次提交，2023-05-26 更新至 v3。[ACL 2023 论文及出版信息](https://aclanthology.org/2023.acl-long.147/) · [论文作者代码](https://github.com/AGI-Edgerunners/Plan-and-Solve-Prompting) · [arXiv 版本记录](https://arxiv.org/abs/2305.04091) · [论文 PDF](https://arxiv.org/pdf/2305.04091)

[Plan-and-Solve 中文文章及七幅图的译注](Plan-and-Solve论文解析-CSDN.md) · [LangChain 的架构说明](https://www.langchain.com/blog/planning-agents) · [BabyAGI 项目](https://github.com/yoheinakajima/babyagi)

## 论文、中文文章与实现的对应关系

下文的单元号从 1 开始，按 [LangGraph 固定提交中的原始文件](https://github.com/langchain-ai/langgraph/blob/23961cff61a42b52525f3b20b4094d8d2fba1744/docs/docs/tutorials/plan-and-execute/plan-and-execute.ipynb) 计算，Markdown 和代码都计数。运行时的执行计数不用于定位。

**为什么此处会出现两个英文名称？** Plan-and-Solve（PS）是论文研究的提示方法。Plan-and-Execute 是 LangGraph 里的智能体工作流。该教程第 1 单元同时列出 PS 论文和 BabyAGI 为设计来源。读者可以用“计划由谁执行、结果如何进入下一步”来区分两者。

| 层次 | 计划如何出现 | 解题过程 |
| --- | --- | --- |
| PS | 提示要求先制定步骤 | 模型按计划生成解法。原图 03 另有抽取最终答案的提示。 |
| PS+ | 增加提取变量、关注计算与常识等指令 | 对照原图 04，检查中间计算能否让错误更容易发现。 |
| Plan-and-Execute | 第 16、17 单元把计划表示为步骤列表 | 第 22 单元把完整计划放入任务说明，本轮只执行当前列表的第一项，将步骤和返回文本追加到历史。 |

### 下一步由什么决定

第 20 单元的结构化决策可以装下新计划或直接回复。第 22 单元的 `replan_step` 分别写入 plan 或 response。第 23 单元将重新规划节点交给条件边。只有 response 存在且非空时才返回 END，其余情况回到 agent。执行器内部可能另有工具循环，不能把内部一次模型返回当作外层工作的完成。

论文中的问题集衡量提示策略的推理效果。若要测试工作流，另需检查历史是否写入、已完成的任务是否重复、重新规划有没有真正修改剩余步骤。

## 使用范围

本页提供原始资料入口和源码阅读定位。论文作者的实验、教程保存的输出、中文作者的演示各有自己的条件。本页没有重新执行论文评测，也没有使用截图中的外部模型或服务。
