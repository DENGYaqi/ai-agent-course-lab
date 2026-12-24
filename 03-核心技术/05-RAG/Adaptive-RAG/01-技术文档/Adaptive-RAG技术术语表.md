# Adaptive-RAG 技术术语表

[学习目录](../README.zh-CN.md) · [原始论文索引与实现对照](Adaptive-RAG原始论文索引.md)

| 英文或代码标识 | 中文含义 | 在此方法中的作用 |
| --- | --- | --- |
| Query complexity | 问题复杂度 | 论文按此选择检索策略。 |
| Router | 路由器 | 根据问题判断下一步使用哪一种资料来源。 |
| No retrieval | 不检索 | 论文中的一个选项，两个示例入口均未直接提供这一类。 |
| Single-shot retrieval | 单次检索 | 只检索一轮，再使用结果回答。 |
| Iterative retrieval | 迭代检索 | 视中间结果继续补充信息。 |
| Vector store | 向量库 | 在已有索引中检索语义相近的文本。 |
| Web search | 网络搜索 | 补充本地索引没有覆盖的信息。 |
| Document relevance | 文档相关性 | 判断资料是否有助于回答当前问题。 |
| Query transformation | 问题改写 | 改变检索表述以寻找更合适的资料。 |
| Grounding | 证据支撑 | 回答中的主张能否从已知文档得到支持。 |
| Answer usefulness | 答案有效性 | 即使有证据，也可能没有回答原问题。 |
| Retry budget | 重试预算 | 本地版将 loop_step 与 max_retries 比较限制循环。 |
