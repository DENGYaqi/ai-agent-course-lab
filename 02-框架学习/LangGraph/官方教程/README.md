# LangGraph tutorials and experiments

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ Project](../../../README.md) · **[Open the offline reader](index.html)** · [GitHub · 23961cff](https://github.com/langchain-ai/langgraph/tree/23961cff61a42b52525f3b20b4094d8d2fba1744/docs/docs/tutorials)

39 tutorials and one ReAct guide from the same commit. The collection includes 26 notebooks, 14 Markdown guides, the LATS article and six related articles. The four languages point to the same files.

Read the original in 001 and the Chinese edition in 002. Trace the source in 003 and verify branches and termination in 004. Use a fresh project kernel for each offline experiment. Review 001 and 002 before running them, as they may install packages, call services, write data or incur costs.

Chinese editions use machine-assisted translation with terminology review. Upstream outputs remain separate from local tests. The original screenshot in WebVoyager cell 26 is damaged. See the topic notes.

## 01 · Getting started

| Topic | Files |
| --- | --- |
| [Follow one message through a basic chatbot](01-快速入门/01-基础聊天机器人/README.md) | [Bilingual reader](01-快速入门/01-基础聊天机器人/01-基础聊天机器人中英对照.html) · [Code walkthrough](01-快速入门/01-基础聊天机器人/003%2001-基础聊天机器人代码逐段精讲.ipynb) · [Execution checks](01-快速入门/01-基础聊天机器人/004%2001-基础聊天机器人执行流程验证.ipynb) |
| [Route a search call and return its result to the model](01-快速入门/02-添加工具/README.md) | [Bilingual reader](01-快速入门/02-添加工具/02-添加工具中英对照.html) · [Code walkthrough](01-快速入门/02-添加工具/003%2002-添加工具代码逐段精讲.ipynb) · [Execution checks](01-快速入门/02-添加工具/004%2002-添加工具执行流程验证.ipynb) |
| [Track conversation memory across thread IDs](01-快速入门/03-添加记忆/README.md) | [Bilingual reader](01-快速入门/03-添加记忆/03-添加记忆中英对照.html) · [Code walkthrough](01-快速入门/03-添加记忆/003%2003-添加记忆代码逐段精讲.ipynb) · [Execution checks](01-快速入门/03-添加记忆/004%2003-添加记忆执行流程验证.ipynb) |
| [Pause a graph for human input and resume it](01-快速入门/04-人工介入/README.md) | [Bilingual reader](01-快速入门/04-人工介入/04-人工介入中英对照.html) · [Code walkthrough](01-快速入门/04-人工介入/003%2004-人工介入代码逐段精讲.ipynb) · [Execution checks](01-快速入门/04-人工介入/004%2004-人工介入执行流程验证.ipynb) |
| [Write extracted fields back to graph state](01-快速入门/05-自定义状态/README.md) | [Bilingual reader](01-快速入门/05-自定义状态/05-自定义状态中英对照.html) · [Code walkthrough](01-快速入门/05-自定义状态/003%2005-自定义状态代码逐段精讲.ipynb) · [Execution checks](01-快速入门/05-自定义状态/004%2005-自定义状态执行流程验证.ipynb) |
| [Replay from a checkpoint and preserve earlier runs](01-快速入门/06-时间旅行/README.md) | [Bilingual reader](01-快速入门/06-时间旅行/06-时间旅行中英对照.html) · [Code walkthrough](01-快速入门/06-时间旅行/003%2006-时间旅行代码逐段精讲.ipynb) · [Execution checks](01-快速入门/06-时间旅行/004%2006-时间旅行执行流程验证.ipynb) |
| [Compare chains, parallelism, routing, orchestration, evaluation and agent loops](01-快速入门/07-工作流与智能体/README.md) | [Bilingual reader](01-快速入门/07-工作流与智能体/07-工作流与智能体中英对照.html) · [Code walkthrough](01-快速入门/07-工作流与智能体/003%2007-工作流与智能体代码逐段精讲.ipynb) · [Execution checks](01-快速入门/07-工作流与智能体/004%2007-工作流与智能体执行流程验证.ipynb) |

## 02 · Conversation and extraction

| Topic | Files |
| --- | --- |
| [Collect requirements before generating a prompt](02-对话与抽取/01-采集需求生成提示词/README.md) | [Bilingual reader](02-对话与抽取/01-采集需求生成提示词/01-采集需求生成提示词中英对照.html) · [Code walkthrough](02-对话与抽取/01-采集需求生成提示词/003%2001-采集需求生成提示词代码逐段精讲.ipynb) · [Execution checks](02-对话与抽取/01-采集需求生成提示词/004%2001-采集需求生成提示词执行流程验证.ipynb) |
| [Repair invalid fields and bound extraction retries](02-对话与抽取/02-结构化抽取与重试/README.md) | [Bilingual reader](02-对话与抽取/02-结构化抽取与重试/02-结构化抽取与重试中英对照.html) · [Code walkthrough](02-对话与抽取/02-结构化抽取与重试/003%2002-结构化抽取与重试代码逐段精讲.ipynb) · [Execution checks](02-对话与抽取/02-结构化抽取与重试/004%2002-结构化抽取与重试执行流程验证.ipynb) |

## 03 · Planning and reasoning

| Topic | Files |
| --- | --- |
| [How does ReAct decide when to stop calling tools?](03-规划与推理/ReAct/README.md) | [Bilingual reader](03-规划与推理/ReAct/ReAct中英对照.html) · [Code walkthrough](03-规划与推理/ReAct/003%20ReAct代码逐段精讲.ipynb) · [Execution checks](03-规划与推理/ReAct/004%20ReAct执行流程验证.ipynb) |
| [Plan before tool results arrive using ReWOO evidence variables](03-规划与推理/ReWOO/README.md) | [Bilingual reader](03-规划与推理/ReWOO/ReWOO中英对照.html) · [Code walkthrough](03-规划与推理/ReWOO/003%20ReWOO代码逐段精讲.ipynb) · [Execution checks](03-规划与推理/ReWOO/004%20ReWOO执行流程验证.ipynb) |
| [Schedule independent tasks and replan with LLMCompiler](03-规划与推理/LLMCompiler/README.md) | [Bilingual reader](03-规划与推理/LLMCompiler/LLMCompiler中英对照.html) · [Code walkthrough](03-规划与推理/LLMCompiler/003%20LLMCompiler代码逐段精讲.ipynb) · [Execution checks](03-规划与推理/LLMCompiler/004%20LLMCompiler执行流程验证.ipynb) |
| [Revise the remaining plan after each completed task](03-规划与推理/Plan-and-Execute/README.md) | [Bilingual reader](03-规划与推理/Plan-and-Execute/Plan-and-Execute中英对照.html) · [Code walkthrough](03-规划与推理/Plan-and-Execute/003%20Plan-and-Execute代码逐段精讲.ipynb) · [Execution checks](03-规划与推理/Plan-and-Execute/004%20Plan-and-Execute执行流程验证.ipynb) |
| [Pass a draft between writer and critic in Reflection](03-规划与推理/Reflection/README.md) | [Bilingual reader](03-规划与推理/Reflection/Reflection中英对照.html) · [Code walkthrough](03-规划与推理/Reflection/003%20Reflection代码逐段精讲.ipynb) · [Execution checks](03-规划与推理/Reflection/004%20Reflection执行流程验证.ipynb) |
| [Use criticism, evidence and citations to revise an answer with Reflexion](03-规划与推理/Reflexion/README.md) | [Bilingual reader](03-规划与推理/Reflexion/Reflexion中英对照.html) · [Code walkthrough](03-规划与推理/Reflexion/003%20Reflexion代码逐段精讲.ipynb) · [Execution checks](03-规划与推理/Reflexion/004%20Reflexion执行流程验证.ipynb) |
| [Trace tree search, reward propagation and answer selection](03-规划与推理/LATS/README.md) | [Bilingual reader](03-规划与推理/LATS/LATS中英对照.html) · [Code walkthrough](03-规划与推理/LATS/003%20LATS代码逐段精讲.ipynb) · [Execution checks](03-规划与推理/LATS/004%20LATS执行流程验证.ipynb) |
| [Follow expansion, scoring and pruning in the Game of 24](03-规划与推理/ToT/README.md) | [Bilingual reader](03-规划与推理/ToT/ToT中英对照.html) · [Code walkthrough](03-规划与推理/ToT/003%20ToT代码逐段精讲.ipynb) · [Execution checks](03-规划与推理/ToT/004%20ToT执行流程验证.ipynb) |
| [Select and adapt reasoning modules with Self-Discover](03-规划与推理/Self-Discover/README.md) | [Bilingual reader](03-规划与推理/Self-Discover/Self-Discover中英对照.html) · [Code walkthrough](03-规划与推理/Self-Discover/003%20Self-Discover代码逐段精讲.ipynb) · [Execution checks](03-规划与推理/Self-Discover/004%20Self-Discover执行流程验证.ipynb) |

## 04 · Multi-agent systems

| Topic | Files |
| --- | --- |
| [Exchange messages between research and chart agents](04-多智能体/03-多智能体协作/README.md) | [Bilingual reader](04-多智能体/03-多智能体协作/03-多智能体协作中英对照.html) · [Code walkthrough](04-多智能体/03-多智能体协作/003%2003-多智能体协作代码逐段精讲.ipynb) · [Execution checks](04-多智能体/03-多智能体协作/004%2003-多智能体协作执行流程验证.ipynb) |
| [Hand work to research and math agents and return control](04-多智能体/01-主管调度/README.md) | [Bilingual reader](04-多智能体/01-主管调度/01-主管调度中英对照.html) · [Code walkthrough](04-多智能体/01-主管调度/003%2001-主管调度代码逐段精讲.ipynb) · [Execution checks](04-多智能体/01-主管调度/004%2001-主管调度执行流程验证.ipynb) |
| [Coordinate research and writing teams through a hierarchy](04-多智能体/02-分层团队/README.md) | [Bilingual reader](04-多智能体/02-分层团队/02-分层团队中英对照.html) · [Code walkthrough](04-多智能体/02-分层团队/003%2002-分层团队代码逐段精讲.ipynb) · [Execution checks](04-多智能体/02-分层团队/004%2002-分层团队执行流程验证.ipynb) |

## 05 · Retrieval-augmented generation

| Topic | Files |
| --- | --- |
| [Choose between an answer, retrieval and query rewriting](05-检索增强/01-Agentic-RAG/README.md) | [Bilingual reader](05-检索增强/01-Agentic-RAG/01-Agentic-RAG中英对照.html) · [Code walkthrough](05-检索增强/01-Agentic-RAG/003%2001-Agentic-RAG代码逐段精讲.ipynb) · [Execution checks](05-检索增强/01-Agentic-RAG/004%2001-Agentic-RAG执行流程验证.ipynb) |
| [Route retrieval and check evidence with Adaptive RAG](05-检索增强/02-自适应RAG/README.md) | [Bilingual reader](05-检索增强/02-自适应RAG/02-自适应RAG中英对照.html) · [Code walkthrough](05-检索增强/02-自适应RAG/003%2002-自适应RAG代码逐段精讲.ipynb) · [Execution checks](05-检索增强/02-自适应RAG/004%2002-自适应RAG执行流程验证.ipynb) |
| [Compare local Adaptive RAG routing and retries](05-检索增强/03-本地自适应RAG/README.md) | [Bilingual reader](05-检索增强/03-本地自适应RAG/03-本地自适应RAG中英对照.html) · [Code walkthrough](05-检索增强/03-本地自适应RAG/003%2003-本地自适应RAG代码逐段精讲.ipynb) · [Execution checks](05-检索增强/03-本地自适应RAG/004%2003-本地自适应RAG执行流程验证.ipynb) |
| [Repair weak retrieval with Corrective RAG](05-检索增强/04-纠错RAG/README.md) | [Bilingual reader](05-检索增强/04-纠错RAG/04-纠错RAG中英对照.html) · [Code walkthrough](05-检索增强/04-纠错RAG/003%2004-纠错RAG代码逐段精讲.ipynb) · [Execution checks](05-检索增强/04-纠错RAG/004%2004-纠错RAG执行流程验证.ipynb) |
| [Inspect the web search trigger in local CRAG](05-检索增强/05-本地纠错RAG/README.md) | [Bilingual reader](05-检索增强/05-本地纠错RAG/05-本地纠错RAG中英对照.html) · [Code walkthrough](05-检索增强/05-本地纠错RAG/003%2005-本地纠错RAG代码逐段精讲.ipynb) · [Execution checks](05-检索增强/05-本地纠错RAG/004%2005-本地纠错RAG执行流程验证.ipynb) |
| [Distinguish unsupported claims from off-topic answers in Self-RAG](05-检索增强/06-自反思RAG/README.md) | [Bilingual reader](05-检索增强/06-自反思RAG/06-自反思RAG中英对照.html) · [Code walkthrough](05-检索增强/06-自反思RAG/003%2006-自反思RAG代码逐段精讲.ipynb) · [Execution checks](05-检索增强/06-自反思RAG/004%2006-自反思RAG执行流程验证.ipynb) |
| [Grade retrieval, factual support and usefulness locally](05-检索增强/07-本地自反思RAG/README.md) | [Bilingual reader](05-检索增强/07-本地自反思RAG/07-本地自反思RAG中英对照.html) · [Code walkthrough](05-检索增强/07-本地自反思RAG/003%2007-本地自反思RAG代码逐段精讲.ipynb) · [Execution checks](05-检索增强/07-本地自反思RAG/004%2007-本地自反思RAG执行流程验证.ipynb) |

## 06 · Applications

| Topic | Files |
| --- | --- |
| [Decide which airline support actions need confirmation](06-应用实战/01-航空客服/README.md) | [Bilingual reader](06-应用实战/01-航空客服/01-航空客服中英对照.html) · [Code walkthrough](06-应用实战/01-航空客服/003%2001-航空客服代码逐段精讲.ipynb) · [Execution checks](06-应用实战/01-航空客服/004%2001-航空客服执行流程验证.ipynb) |
| [Generate code from documentation and correct it using test feedback](06-应用实战/02-代码助手/README.md) | [Bilingual reader](06-应用实战/02-代码助手/02-代码助手中英对照.html) · [Code walkthrough](06-应用实战/02-代码助手/003%2002-代码助手代码逐段精讲.ipynb) · [Execution checks](06-应用实战/02-代码助手/004%2002-代码助手执行流程验证.ipynb) |
| [Trace schema discovery, SQL checks and query execution](06-应用实战/03-SQL智能体/README.md) | [Bilingual reader](06-应用实战/03-SQL智能体/03-SQL智能体中英对照.html) · [Code walkthrough](06-应用实战/03-SQL智能体/003%2003-SQL智能体代码逐段精讲.ipynb) · [Execution checks](06-应用实战/03-SQL智能体/004%2003-SQL智能体执行流程验证.ipynb) |
| [Build a taxonomy and train a classifier with TNT-LLM](06-应用实战/04-TNT-LLM/README.md) | [Bilingual reader](06-应用实战/04-TNT-LLM/04-TNT-LLM中英对照.html) · [Code walkthrough](06-应用实战/04-TNT-LLM/003%2004-TNT-LLM代码逐段精讲.ipynb) · [Execution checks](06-应用实战/04-TNT-LLM/004%2004-TNT-LLM执行流程验证.ipynb) |
| [Map WebVoyager screenshot labels to browser actions](06-应用实战/05-WebVoyager/README.md) | [Bilingual reader](06-应用实战/05-WebVoyager/05-WebVoyager中英对照.html) · [Code walkthrough](06-应用实战/05-WebVoyager/003%2005-WebVoyager代码逐段精讲.ipynb) · [Execution checks](06-应用实战/05-WebVoyager/004%2005-WebVoyager执行流程验证.ipynb) |

## 07 · Simulation and evaluation

| Topic | Files |
| --- | --- |
| [Simulate an airline refund request and decide when to end the dialogue](07-模拟与评测/01-对话模拟/README.md) | [Bilingual reader](07-模拟与评测/01-对话模拟/01-对话模拟中英对照.html) · [Code walkthrough](07-模拟与评测/01-对话模拟/003%2001-对话模拟代码逐段精讲.ipynb) · [Execution checks](07-模拟与评测/01-对话模拟/004%2001-对话模拟执行流程验证.ipynb) |
| [Compare simulated conversations in LangSmith](07-模拟与评测/02-LangSmith对话评测/README.md) | [Bilingual reader](07-模拟与评测/02-LangSmith对话评测/02-LangSmith对话评测中英对照.html) · [Code walkthrough](07-模拟与评测/02-LangSmith对话评测/003%2002-LangSmith对话评测代码逐段精讲.ipynb) · [Execution checks](07-模拟与评测/02-LangSmith对话评测/004%2002-LangSmith对话评测执行流程验证.ipynb) |
| [Inspect USACO test feedback, retrieval and human hints](07-模拟与评测/03-USACO编程评测/README.md) | [Bilingual reader](07-模拟与评测/03-USACO编程评测/03-USACO编程评测中英对照.html) · [Code walkthrough](07-模拟与评测/03-USACO编程评测/003%2003-USACO编程评测代码逐段精讲.ipynb) · [Execution checks](07-模拟与评测/03-USACO编程评测/004%2003-USACO编程评测执行流程验证.ipynb) |

## 08 · Deployment and access

| Topic | Files |
| --- | --- |
| [Connect a local server, a graph and a client](08-部署与权限/00-本地服务/README.md) | [Bilingual reader](08-部署与权限/00-本地服务/00-本地服务中英对照.html) · [Code walkthrough](08-部署与权限/00-本地服务/003%2000-本地服务代码逐段精讲.ipynb) · [Execution checks](08-部署与权限/00-本地服务/004%2000-本地服务执行流程验证.ipynb) |
| [Identify the user behind each request](08-部署与权限/01-身份认证入门/README.md) | [Bilingual reader](08-部署与权限/01-身份认证入门/01-身份认证入门中英对照.html) · [Code walkthrough](08-部署与权限/01-身份认证入门/003%2001-身份认证入门代码逐段精讲.ipynb) · [Execution checks](08-部署与权限/01-身份认证入门/004%2001-身份认证入门执行流程验证.ipynb) |
| [Restrict access to each user’s own conversations](08-部署与权限/03-资源授权/README.md) | [Bilingual reader](08-部署与权限/03-资源授权/03-资源授权中英对照.html) · [Code walkthrough](08-部署与权限/03-资源授权/003%2003-资源授权代码逐段精讲.ipynb) · [Execution checks](08-部署与权限/03-资源授权/004%2003-资源授权执行流程验证.ipynb) |
| [Connect an identity provider without changing resource permissions](08-部署与权限/02-接入身份服务/README.md) | [Bilingual reader](08-部署与权限/02-接入身份服务/02-接入身份服务中英对照.html) · [Code walkthrough](08-部署与权限/02-接入身份服务/003%2002-接入身份服务代码逐段精讲.ipynb) · [Execution checks](08-部署与权限/02-接入身份服务/004%2002-接入身份服务执行流程验证.ipynb) |

## Methods and references

- **ReAct** · [Principles and implementation](../../../03-核心技术/08-ReAct/ReAct/README.md) · [Research and code](../../../04-源码解析/论文复现/ReAct/README.md) · [LangChain中ReAct的实现原理浅析-CSDN](../../../03-核心技术/08-ReAct/ReAct/01-技术文档/LangChain中ReAct的实现原理浅析-CSDN.md) · [ReAct论文解析-CSDN](../../../03-核心技术/08-ReAct/ReAct/01-技术文档/ReAct论文解析-CSDN.md)
- **ReWOO** · [Principles and implementation](../../../03-核心技术/07-Planning/ReWOO/README.md) · [Research and code](../../../04-源码解析/论文复现/ReWOO/README.md) · [ReWOO框架解析-CSDN](../../../03-核心技术/07-Planning/ReWOO/01-技术文档/ReWOO框架解析-CSDN.md)
- **LLMCompiler** · [Principles and implementation](../../../03-核心技术/07-Planning/LLMCompiler/README.md) · [Research and code](../../../04-源码解析/论文复现/LLMCompiler/README.md) · [LLMCompiler框架解析-CSDN](../../../03-核心技术/07-Planning/LLMCompiler/01-技术文档/LLMCompiler框架解析-CSDN.md)
- **Plan-and-Execute** · [Principles and implementation](../../../03-核心技术/07-Planning/Plan-and-Execute/README.md) · [Research and code](../../../04-源码解析/论文复现/Plan-and-Execute/README.md) · [Plan-and-Solve论文解析-CSDN](../../../03-核心技术/07-Planning/Plan-and-Execute/01-技术文档/Plan-and-Solve论文解析-CSDN.md)
- **Reflection** · [Principles and implementation](../../../03-核心技术/09-Reflection/Reflection/README.md) · [Research and code](../../../04-源码解析/论文复现/Reflection/README.md)
- **Reflexion** · [Principles and implementation](../../../03-核心技术/09-Reflection/Reflexion/README.md) · [Research and code](../../../04-源码解析/论文复现/Reflexion/README.md) · [Reflection框架解析-CSDN](../../../03-核心技术/09-Reflection/Reflexion/01-技术文档/Reflection框架解析-CSDN.md)
- **LATS** · [Principles and implementation](../../../03-核心技术/07-Planning/LATS/README.md) · [Research and code](../../../04-源码解析/论文复现/LATS/README.md) · [LATS框架解析-CSDN](../../../03-核心技术/07-Planning/LATS/01-技术文档/LATS框架解析-CSDN.md)
- **ToT** · [Principles and implementation](../../../03-核心技术/07-Planning/ToT/README.md) · [Research and code](../../../04-源码解析/论文复现/ToT/README.md)
- **Self-Discover** · [Principles and implementation](../../../03-核心技术/07-Planning/Self-Discover/README.md) · [Research and code](../../../04-源码解析/论文复现/Self-Discover/README.md)
- **Adaptive-RAG** · [Principles and implementation](../../../03-核心技术/05-RAG/Adaptive-RAG/README.md) · [Research and code](../../../04-源码解析/论文复现/Adaptive-RAG/README.md)
- **CRAG** · [Principles and implementation](../../../03-核心技术/05-RAG/CRAG/README.md) · [Research and code](../../../04-源码解析/论文复现/CRAG/README.md)
- **Self-RAG** · [Principles and implementation](../../../03-核心技术/05-RAG/Self-RAG/README.md) · [Research and code](../../../04-源码解析/论文复现/Self-RAG/README.md)
- **Agentic-RAG** · [Principles and implementation](../../../03-核心技术/05-RAG/Agentic-RAG/README.md) · [Research and code](../../../04-源码解析/论文复现/Agentic-RAG/README.md)
- **TNT-LLM** · [Principles and implementation](../../../03-核心技术/02-Prompt-Engineering/TNT-LLM/README.md) · [Research and code](../../../04-源码解析/论文复现/TNT-LLM/README.md)
