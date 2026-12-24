# Self-Discover 技术术语表

[学习目录](../README.zh-CN.md) · [原始论文索引与实现对照](Self-Discover原始论文索引.md)

| 英文或代码标识 | 中文含义 | 在此方法中的作用 |
| --- | --- | --- |
| Self-Discover | 自主发现推理结构 | 先组织适合任务的方法，再应用于问题。 |
| Reasoning module | 推理模块 | 可供选择的一条通用思考策略。 |
| Module library | 模块库 | 本例由 reasoning_modules 保存候选策略。 |
| Task description | 任务描述 | 进入图时待解决的问题文本。 |
| Select | 选择 | 依据任务从候选策略中作取舍。 |
| Adapt | 适配 | 把抽象方法改写成与任务相关的具体方法。 |
| Structure | 组织结构 | 决定选中方法如何组合和衔接。 |
| Reason | 执行推理 | 根据结构给出本题回答。 |
| `SelfDiscoverState` | 工作流状态 | 保存原始任务、各中间结果和答案。 |
| `StrOutputParser` | 文本输出解析器 | 将模型回复转换为后续节点能消费的字符串。 |
| `hub.pull` | 读取远端提示 | 模板来源与 Notebook 源码版本需要分别记录。 |
| `app.stream` | 流式观察图执行 | 可按节点检查状态的逐步更新。 |
