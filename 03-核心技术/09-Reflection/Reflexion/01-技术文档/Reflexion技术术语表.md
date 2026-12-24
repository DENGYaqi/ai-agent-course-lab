# Reflexion 技术术语表

[学习目录](../README.zh-CN.md) · [论文与实现对照](Reflexion原始论文索引.md) · [官方教程原件](../../../../02-框架学习/LangGraph/官方教程/03-规划与推理/Reflexion/001%20Reflexion官方原版.ipynb)

| 英文或代码标识 | 中文含义 | 结合本篇示例理解 |
| --- | --- | --- |
| Reflexion | 以语言经验改进行动的方法 | 一次尝试的反馈影响下次行动。 |
| Verbal reinforcement learning | 语言强化学习 | 用自然语言表达可复用的反馈。 |
| Actor | 行动者 | 根据当前轨迹与以往经验选择行动。 |
| Evaluator | 评估器 | 按照任务规则评估尝试结果。 |
| Self-reflection | 自我反思 | 把失败原因和下一步建议写成文本。 |
| Trajectory | 轨迹 | 当前尝试中已经采取的行动与观察。 |
| Episodic memory | 情景记忆 | 保存过去尝试的反思，供后续尝试参考。 |
| External feedback | 外部反馈 | 来自工具、程序检查或环境的反馈。 |
| `AnswerQuestion` | 初答结构 | 同时提供答案、反思和搜索请求。 |
| `ReviseAnswer` | 修订结构 | 在初答结构上增加参考资料。 |
| `search_queries` | 检索词列表 | 用于把缺失信息转成具体查询。 |
| `ToolNode` | 工具节点 | 根据模型发出的工具请求执行批量查询。 |
| `ValidationError` | 结构校验错误 | 说明返回结构需要修复，不能直接推出事实错误。 |
| `event_loop` | 修订后的路由 | 依据最近连续的工具和模型消息数量判断是否继续。 |
| Citation | 文内引文 | 将主张与可核查的参考资料对应，编号本身仍需验证。 |
