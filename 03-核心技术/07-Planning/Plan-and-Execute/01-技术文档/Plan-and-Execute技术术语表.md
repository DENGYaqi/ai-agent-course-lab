# Plan-and-Execute 技术术语表

[学习目录](../README.zh-CN.md) · [论文与实现对照](Plan-and-Execute原始论文索引.md) · [官方教程原件](../../../../02-框架学习/LangGraph/官方教程/03-规划与推理/Plan-and-Execute/001%20Plan-and-Execute官方原版.ipynb)

| 英文或代码标识 | 中文含义 | 结合本篇示例理解 |
| --- | --- | --- |
| Plan-and-Solve (PS) | 先规划再求解 | 用提示要求模型先分解问题，再按步骤解答。 |
| PS+ | 带详细约束的计划求解提示 | 进一步明确变量、数值及中间结果。 |
| Zero-shot | 零样本 | 提示中没有预先提供同类题的完整示范。 |
| Chain of Thought (CoT) | 思维链 | 在本文中指提示生成逐步解题过程的基线。 |
| Answer extraction | 答案抽取 | 从较长解法中取出最终答案。 |
| Plan-and-Execute | 规划与执行工作流 | 将计划、执行、更新计划组织成可控制的节点。 |
| Planner | 规划器 | 返回有序的任务列表。 |
| `plan[0]` | 当前第一步 | 每次执行读取的是最新计划中的第一项。 |
| Executor | 执行器 | 接收具体任务并调用所需能力。 |
| `past_steps` | 已完成的步骤 | 保存任务说明及其执行结果。 |
| Replanner | 重新规划器 | 结合原始目标、当前计划以及结果选择下一步。 |
| `Response` | 答复类型 | 重新规划器可以用此类型直接提供最终回复。 |
| `should_end` | 停止条件 | 根据 response 的存在性及内容决定是否结束。 |
| Step missing error | 遗漏步骤错误 | 漏掉必要的中间步骤，和算术本身出错不同。 |
