# LLMCompiler 技术术语表

[学习目录](../README.zh-CN.md) · [论文与实现对照](LLMCompiler原始论文索引.md) · [官方教程原件](../../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LLMCompiler/001%20LLMCompiler官方原版.ipynb)

| 英文或代码标识 | 中文含义 | 结合本篇示例理解 |
| --- | --- | --- |
| Compiler | 编译器 | 把用户请求转成一组可执行的函数调用和依赖关系。 |
| Planner | 规划器 | 为工具选择输入，定义调用编号。 |
| Directed acyclic graph (DAG) | 有向无环图 | 单轮任务有先后依赖，边不构成环。 |
| Dependency | 依赖 | 只有上游结果存在，才能填入下游参数。 |
| Task Fetching Unit | 任务获取单元 | 识别哪些任务可运行并将其交给执行器。 |
| Executor | 执行器 | 实际启动工具调用并取得返回值。 |
| Streaming | 流式传输 | 边收到计划中的任务边处理。 |
| Observation | 观察值 | 按任务编号保存的工具结果。 |
| `_resolve_arg` | 解析参数 | 把占位符换成它引用的观察值。 |
| `schedule_pending_task` | 等待未就绪的任务 | 依赖仍缺失时等待并再次检查。 |
| Joiner | 汇总器 | 判断结果是否足够组织最终答案。 |
| Replan | 重新规划 | 将本次尝试的反馈交给下一轮规划。 |
| Premature exit | 过早退出 | 尚未查完所有候选就做出决定。 |
| Latency | 端到端耗时 | 需要实测，不能由调用次数或图形推定。 |
