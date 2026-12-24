# Agentic-RAG 技术术语表

[学习目录](../README.zh-CN.md) · [来源索引与实现对照](Agentic-RAG来源索引.md)

| 英文或代码标识 | 中文含义 | 在此方法中的作用 |
| --- | --- | --- |
| Agentic RAG | 智能体式检索增强生成 | 由智能体决定是否使用检索工具，并根据结果选择下一步。 |
| Parametric memory | 参数化记忆 | 模型训练时写入参数的信息。 |
| Non-parametric memory | 非参数化记忆 | 可在模型外单独访问的资料索引。 |
| Retriever | 检索器 | 根据查询从索引中召回资料。 |
| Retriever tool | 检索工具 | 将检索器包装成模型可请求的操作。 |
| `bind_tools` | 绑定工具 | 把可用操作暴露给模型，实际执行另有节点负责。 |
| `tools_condition` | 工具调用条件 | 看到工具请求才将流程送到检索节点。 |
| `ToolNode` | 工具执行节点 | 处理模型发出的工具请求，产生可检查的结果。 |
| `grade_documents` | 评估资料 | 根据原始问题及检索上下文给出相关性判断。 |
| `binary_score` | 二元评分 | 为 yes 时进入答案生成，否则进行问题重写。 |
| `rewrite_question` | 改写问题 | 把重新组织的问题追加到消息历史中。 |
| `generate_answer` | 基于资料作答 | 使用原始问题与当前上下文生成答案。 |
| `MessagesState` | 消息状态 | 对照首条任务、后续问题和末条工具消息理解流程。 |
