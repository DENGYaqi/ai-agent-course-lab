# ReWOO 技术术语表

[学习目录](../README.zh-CN.md) · [论文与实现对照](ReWOO原始论文索引.md) · [官方教程原件](../../../../02-框架学习/LangGraph/官方教程/03-规划与推理/ReWOO/001%20ReWOO官方原版.ipynb)

| 英文或代码标识 | 中文含义 | 结合本篇示例理解 |
| --- | --- | --- |
| Reasoning Without Observation | 不等观察的推理 | 在执行前预先写出后续步骤与证据变量。 |
| Augmented Language Model (ALM) | 增强语言模型 | 借助外部工具取得信息的语言模型。 |
| Planner | 规划器 | 把问题拆成按编号关联的任务。 |
| Worker | 执行器 | 用已有证据填入工具参数，然后真正调用工具。 |
| Solver | 求解器 | 将问题与计划、证据一起交给模型得出答案。 |
| Evidence | 证据 | 由工具返回，支持后续任务的具体材料。 |
| Evidence variable | 证据变量 | 例如 #E1 是占位符，运行后才得到具体内容。 |
| Variable substitution | 变量替换 | 将工具输入中的编号替换成已得到的值。 |
| Plan–Evidence pair | 计划与证据对 | 将预定动作与该步的实际结果配对。 |
| TAO | 思考、行动、观察 | 图 03 计算交替推理中历史记录被重复输入的次数。 |
| Prompt redundancy | 提示冗余 | 问题、示例和历史在多次模型调用中重复出现。 |
| `steps` | 步骤列表 | 第 14 单元解析的四元组序列。 |
| `results` | 证据映射 | 以证据编号为键存储工具结果。 |
| `_route` | 路由函数 | 步骤均完成后进入 solve，否则回到 tool。 |
