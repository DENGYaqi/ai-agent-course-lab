# LATS 技术术语表

[原理笔记目录](../README.zh-CN.md) · [官方译本](../../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LATS/002%20LATS官方教程中文版.ipynb) · [逐段精讲](../../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LATS/003%20LATS代码逐段精讲.ipynb)

将原始 Notebook 的 Markdown 与代码单元一起从 1 编号。表中 C07 表示第 7 单元。阅读时，先看术语出现在哪个对象上，再判断它控制的是一次搜索还是一次图执行。

| 英文 | 中文 | 对照代码与含义 |
| --- | --- | --- |
| Language Agent Tree Search, LATS | 语言智能体树搜索 | C01。用树保留多条可能路径，结合反馈选择下一步。 |
| Monte Carlo Tree Search, MCTS | 蒙特卡洛树搜索 | C06。反复选择、扩展、评价并更新搜索树。 |
| Tree state | 搜索树状态 | C09 的 `TreeState` 只显式声明 `input` 和 `root`。其他树节点通过引用相连。 |
| Search node | 搜索树节点 | C07 的 `Node`，某个候选在树中的记录，含消息、分数和父子关系。 |
| Graph node | 执行图节点 | C27 的 `start` 和 `expand`，是 LangGraph 调用的处理函数。 |
| Root / Parent / Child | 根节点、父节点、子节点 | C07。父指针用于向上回传，子列表用于向下选择。 |
| Leaf / Terminal | 叶节点、终端节点 | C07 的 `is_terminal` 只检查有无子节点。未扩展的失败候选也可能是叶节点。 |
| Depth / Height | 深度、树高 | `depth` 从根向下计数，`height` 从当前节点向最深的叶节点计数。单个节点两者均为 1。 |
| Visit count | 访问次数 | `visits` 记录本节点收到多少次奖励更新。创建节点时已经回传一次。 |
| Value / Reward | 节点价值、奖励 | `reward` 是单次回传的值，`value` 是该节点收到的奖励的运行均值。 |
| Selection | 选择 | C25 的 `select` 从根开始，每层挑一个子节点，直到到达叶节点。 |
| Upper confidence bound, UCB | 置信上界 | C07 的 `upper_confidence_bound` 同时考虑已有表现和访问较少带来的探索机会。 |
| UCT | 树搜索中的置信上界策略 | 原件的具体计算式见下方。它只对有父节点的节点有定义。 |
| Exploitation / Exploration | 利用、探索 | 利用已有高价值轨迹，探索搜索次数较少的分支。 |
| Expansion | 扩展 | C25 的 `expand` 在选中节点下面生成候选、执行工具并添加子节点。 |
| Candidate / Width | 候选、候选宽度 | C22 的 `N` 默认取 5。即使请求了 5 个候选，也可能得到重复文本。 |
| Rollout | 推演 | 沿候选路径进一步尝试。教程日志的 `rolled out` 后显示的是当前树高。 |
| Action / Observation | 行动、观察 | 模型可提出调用工具的行动，工具返回的内容形成新的观察。 |
| Tool call / Tool message | 工具调用请求、工具结果消息 | C20、C25。调用标识将请求和响应对应起来。 |
| Reflection | 反思 | C07、C15。结构化记录对候选的评价、分数与完成标志。 |
| Score / Normalized score | 原始分数、归一化分数 | 示例希望得分在 0 到 10 之间，并用 `score / 10.0` 转换。 |
| Found solution / Is solved | 候选已解、子树已解 | 当前候选的 `found_solution` 与向祖先传递的 `is_solved` 含义不同。 |
| Backpropagation | 奖励反向传播、回传 | C07。沿父指针更新访问次数和价值，不涉及模型梯度训练。 |
| Trajectory | 搜索轨迹 | `get_trajectory` 汇集从根到当前节点的消息。输出最终答案时可排除反思消息。 |
| Batch | 批处理 | C25 的解析和反思操作处理多个输入。工具调用的执行顺序要单独查看。 |
| Conditional edge | 条件边 | C27 在起始节点和扩展节点之后调用 `should_loop`，决定下一步。 |
| Termination | 终止 | 根的解标志为真或树高大于 5 时返回 `END`。停止可能只因为预算耗尽。 |
| Stream | 流式返回 | C30、C32 中，`graph.stream` 让调用方依次看到图节点更新。 |
| Best solution | 最优解 | C07 的选择键把未解节点及非叶节点的权重变为 0。所有权重均为 0 时，仍需验证返回对象。 |

## 在纸上核算一个节点

设本节点先后接到奖励 0.8 与 0.2，父节点已被访问 6 次。累计两次后，当前 `value` 为 0.5，`visits` 为 2。

- **回传**　新均值等于（旧均值 × 旧访问次数 ＋ 本次奖励）÷ 新访问次数。
- **选择**　原件 C07 计算 `value / visits + exploration_weight * sqrt(log(parent.visits) / visits)`。因此本例的利用项是 0.25，默认探索项是 `sqrt(log(6) / 2)`。
- **对照**　若直接把已更新的均值作为利用项，它就是 0.5。两种写法可能改变选中的节点，详见[节点选择实验](../02-原理解析/003%20节点选择机制.ipynb)。
