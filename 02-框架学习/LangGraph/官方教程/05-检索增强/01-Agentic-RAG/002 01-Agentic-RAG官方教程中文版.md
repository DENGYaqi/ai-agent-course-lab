# 智能体RAG

> **中译说明**　正文由机器辅助翻译，结合代码校订。示例、提示词与历史输出保留原文。展开各节的中英对照可查注释、字符串、输出和图示。L 表示该段代码或输出内的行号。注、文、出依次指注释、文本和输出。 代码块按原文顺序编号。

<details class="terms"><summary>图中标注与图意 · 2 张</summary>
<p><b>agentic-rag-output.png</b>　生成查询或直接回答。需要检索时调用工具，随后生成答案或改写问题。改写后返回首节点，直接答复和生成答案均能结束。</p>
<p><b>screenshot_2024_02_14_3_43_58_pm.png</b>　智能体决定是否调用函数检索文档。无需检索则结束，需要则调用检索工具。检查返回的文档是否相关，相关时生成答案，否则改写问题，再交给智能体。菱形表示条件边，圆形表示节点。</p>
</details>

<details class="terms"><summary>示例 8 · 1 条</summary>
<table><thead><tr><th>行号</th><th>原文</th><th>中文对照</th></tr></thead><tbody>
<tr><td>L6 · 文</td><td lang="en">Search and return information about Lilian Weng blog posts.</td><td>搜索并返回有关 Lilian Weng 博客文章的信息。</td></tr>
</tbody></table>
</details>

<details class="terms"><summary>示例 9 · 1 条</summary>
<table><thead><tr><th>行号</th><th>原文</th><th>中文对照</th></tr></thead><tbody>
<tr><td>L1 · 文</td><td lang="en">types of reward hacking</td><td>奖励投机（reward hacking）的类型</td></tr>
</tbody></table>
</details>

<details class="terms"><summary>示例 10 · 2 条</summary>
<table><thead><tr><th>行号</th><th>原文</th><th>中文对照</th></tr></thead><tbody>
<tr><td>L8 · 文</td><td lang="en">Call the model to generate a response based on the current state. Given</td><td>调用模型根据当前状态生成响应。给定</td></tr>
<tr><td>L8 · 文</td><td lang="en">the question, it will decide to retrieve using the retriever tool, or simply respond to the user.</td><td>当用户提出问题时，它会决定使用检索器工具进行检索，还是简单地响应用户。</td></tr>
</tbody></table>
</details>

<details class="terms"><summary>示例 11 · 1 条</summary>
<table><thead><tr><th>行号</th><th>原文</th><th>中文对照</th></tr></thead><tbody>
<tr><td>L1 · 文</td><td lang="en">hello!</td><td>你好！</td></tr>
</tbody></table>
</details>

<details class="terms"><summary>示例 12 · 2 条</summary>
<table><thead><tr><th>行号</th><th>原文</th><th>中文对照</th></tr></thead><tbody>
<tr><td>L1 · 出</td><td lang="en">Ai Message</td><td>AI 消息</td></tr>
<tr><td>L3 · 出</td><td lang="en">Hello! How can I help you today?</td><td>你好！今天我能为你提供什么帮助？</td></tr>
</tbody></table>
</details>

<details class="terms"><summary>示例 13 · 1 条</summary>
<table><thead><tr><th>行号</th><th>原文</th><th>中文对照</th></tr></thead><tbody>
<tr><td>L5 · 文</td><td lang="en">What does Lilian Weng say about types of reward hacking?</td><td>Lilian Weng 对奖励投机（reward hacking）的类型有何看法？</td></tr>
</tbody></table>
</details>

<details class="terms"><summary>示例 14 · 4 条</summary>
<table><thead><tr><th>行号</th><th>原文</th><th>中文对照</th></tr></thead><tbody>
<tr><td>L1 · 出</td><td lang="en">Ai Message</td><td>AI 消息</td></tr>
<tr><td>L2 · 出</td><td lang="en">Tool Calls:</td><td>工具调用</td></tr>
<tr><td>L4 · 出</td><td lang="en">Call ID: call_tYQxgfIlnQUDMdtAhdbXNwIM</td><td>来电号码：call_tYQxgfIlnQUDMdtAhdbXNwIM</td></tr>
<tr><td>L6 · 出</td><td lang="en">query: types of reward hacking</td><td>查询：奖励投机（reward hacking）的类型</td></tr>
</tbody></table>
</details>

<details class="terms"><summary>示例 15 · 9 条</summary>
<table><thead><tr><th>行号</th><th>原文</th><th>中文对照</th></tr></thead><tbody>
<tr><td>L5 · 文</td><td lang="en">You are a grader assessing relevance of a retrieved document to a user question.</td><td>你是一名评分者，正在评估检索到的文档与用户问题的相关性。</td></tr>
<tr><td>L6 · 文</td><td lang="en">Here is the retrieved document:</td><td>这是检索到的文档：</td></tr>
<tr><td>L7 · 文</td><td lang="en">Here is the user question: {question}</td><td>这是用户问题：{question}</td></tr>
<tr><td>L8 · 文</td><td lang="en">If the document contains keyword(s) or semantic meaning related to the user question, grade it as relevant.</td><td>如果文档包含与用户问题相关的关键字或语义，请将其评级为相关。</td></tr>
<tr><td>L9 · 文</td><td lang="en">Give a binary score &#x27;yes&#x27; or &#x27;no&#x27; score to indicate whether the document is relevant to the question.</td><td>给出二进制分数“是”或“否”分数以指示文档是否与问题相关。</td></tr>
<tr><td>L15 · 文</td><td lang="en">Grade documents using a binary score for relevance check.</td><td>使用二进制分数对文档进行相关性检查。</td></tr>
<tr><td>L18 · 文</td><td lang="en">Relevance score: &#x27;yes&#x27; if relevant, or &#x27;no&#x27; if not relevant</td><td>相关性得分：如果相关则为“是”，如果不相关则为“否”</td></tr>
<tr><td>L28 · 文</td><td lang="en">Determine whether the retrieved documents are relevant to the question.</td><td>确定检索到的文档是否与问题相关。</td></tr>
<tr><td>L42 · 文</td><td lang="en">yes</td><td>是</td></tr>
</tbody></table>
</details>

<details class="terms"><summary>示例 16 · 3 条</summary>
<table><thead><tr><th>行号</th><th>原文</th><th>中文对照</th></tr></thead><tbody>
<tr><td>L8 · 文</td><td lang="en">What does Lilian Weng say about types of reward hacking?</td><td>Lilian Weng 对奖励投机（reward hacking）的类型有何看法？</td></tr>
<tr><td>L17 · 文</td><td lang="en">types of reward hacking</td><td>奖励投机（reward hacking）的类型</td></tr>
<tr><td>L21 · 文</td><td lang="en">tool</td><td>工具</td></tr>
</tbody></table>
</details>

<details class="terms"><summary>示例 17 · 4 条</summary>
<table><thead><tr><th>行号</th><th>原文</th><th>中文对照</th></tr></thead><tbody>
<tr><td>L6 · 文</td><td lang="en">What does Lilian Weng say about types of reward hacking?</td><td>Lilian Weng 对奖励投机（reward hacking）的类型有何看法？</td></tr>
<tr><td>L15 · 文</td><td lang="en">types of reward hacking</td><td>奖励投机（reward hacking）的类型</td></tr>
<tr><td>L20 · 文</td><td lang="en">tool</td><td>工具</td></tr>
<tr><td>L21 · 文</td><td lang="en">reward hacking can be categorized into two types: environment or goal misspecification, and reward tampering</td><td>奖励投机（reward hacking）可以分为两种类型：环境或目标错误指定，以及奖励篡改</td></tr>
</tbody></table>
</details>

<details class="terms"><summary>示例 18 · 4 条</summary>
<table><thead><tr><th>行号</th><th>原文</th><th>中文对照</th></tr></thead><tbody>
<tr><td>L2 · 文</td><td lang="en">Look at the input and try to reason about the underlying semantic intent / meaning.</td><td>查看输入并尝试推理潜在的语义意图/含义。</td></tr>
<tr><td>L3 · 文</td><td lang="en">Here is the initial question:</td><td>这是最初的问题：</td></tr>
<tr><td>L7 · 文</td><td lang="en">Formulate an improved question:</td><td>提出一个改进的问题：</td></tr>
<tr><td>L12 · 文</td><td lang="en">Rewrite the original user question.</td><td>重写原来的用户问题。</td></tr>
</tbody></table>
</details>

<details class="terms"><summary>示例 19 · 3 条</summary>
<table><thead><tr><th>行号</th><th>原文</th><th>中文对照</th></tr></thead><tbody>
<tr><td>L6 · 文</td><td lang="en">What does Lilian Weng say about types of reward hacking?</td><td>Lilian Weng 对奖励投机（reward hacking）的类型有何看法？</td></tr>
<tr><td>L15 · 文</td><td lang="en">types of reward hacking</td><td>奖励投机（reward hacking）的类型</td></tr>
<tr><td>L19 · 文</td><td lang="en">tool</td><td>工具</td></tr>
</tbody></table>
</details>

<details class="terms"><summary>示例 20 · 1 条</summary>
<table><thead><tr><th>行号</th><th>原文</th><th>中文对照</th></tr></thead><tbody>
<tr><td>L1 · 出</td><td lang="en">What are the different types of reward hacking described by Lilian Weng, and how does she explain them?</td><td>Lilian Weng 描述了哪些不同类型的奖励投机（reward hacking）行为，她如何解释它们？</td></tr>
</tbody></table>
</details>

<details class="terms"><summary>示例 21 · 7 条</summary>
<table><thead><tr><th>行号</th><th>原文</th><th>中文对照</th></tr></thead><tbody>
<tr><td>L2 · 文</td><td lang="en">You are an assistant for question-answering tasks.</td><td>你是问答任务的助手。</td></tr>
<tr><td>L3 · 文</td><td lang="en">Use the following pieces of retrieved context to answer the question.</td><td>使用以下检索到的上下文来回答问题。</td></tr>
<tr><td>L4 · 文</td><td lang="en">If you don&#x27;t know the answer, just say that you don&#x27;t know.</td><td>如果你不知道答案，就说你不知道。</td></tr>
<tr><td>L5 · 文</td><td lang="en">Use three sentences maximum and keep the answer concise.</td><td>最多使用三个句子并保持答案简洁。</td></tr>
<tr><td>L6 · 文</td><td lang="en">Question: {question}</td><td>问题：{question}</td></tr>
<tr><td>L7 · 文</td><td lang="en">Context: {context}</td><td>上下文：{context}</td></tr>
<tr><td>L12 · 文</td><td lang="en">Generate an answer.</td><td>生成答案。</td></tr>
</tbody></table>
</details>

<details class="terms"><summary>示例 22 · 4 条</summary>
<table><thead><tr><th>行号</th><th>原文</th><th>中文对照</th></tr></thead><tbody>
<tr><td>L6 · 文</td><td lang="en">What does Lilian Weng say about types of reward hacking?</td><td>Lilian Weng 对奖励投机（reward hacking）的类型有何看法？</td></tr>
<tr><td>L15 · 文</td><td lang="en">types of reward hacking</td><td>奖励投机（reward hacking）的类型</td></tr>
<tr><td>L20 · 文</td><td lang="en">tool</td><td>工具</td></tr>
<tr><td>L21 · 文</td><td lang="en">reward hacking can be categorized into two types: environment or goal misspecification, and reward tampering</td><td>奖励投机（reward hacking）可以分为两种类型：环境或目标错误指定，以及奖励篡改</td></tr>
</tbody></table>
</details>

<details class="terms"><summary>示例 23 · 2 条</summary>
<table><thead><tr><th>行号</th><th>原文</th><th>中文对照</th></tr></thead><tbody>
<tr><td>L1 · 出</td><td lang="en">Ai Message</td><td>AI 消息</td></tr>
<tr><td>L3 · 出</td><td lang="en">Lilian Weng categorizes reward hacking into two types: environment or goal misspecification, and reward tampering. She considers reward hacking as a broad concept that includes both of these categories. Reward hacking occurs when an agent exploits flaws or ambiguities in the reward function to achieve high rewards without performing the intended behaviors.</td><td>Lilian Weng 将奖励投机（reward hacking）行为分为两种类型：环境或目标错误指定以及奖励篡改。她认为奖励投机（reward hacking）是一个广泛的概念，包括这两个类别。当智能体利用奖励函数中的缺陷或模糊性来获得高额奖励而不执行预期行为时，奖励投机（reward hacking）就会发生。</td></tr>
</tbody></table>
</details>

<details class="terms"><summary>示例 24 · 10 条</summary>
<table><thead><tr><th>行号</th><th>原文</th><th>中文对照</th></tr></thead><tbody>
<tr><td>L7 · 注</td><td lang="en">Define the nodes we will cycle between</td><td>定义我们将在其之间循环的节点</td></tr>
<tr><td>L9 · 文</td><td lang="en">retrieve</td><td>检索</td></tr>
<tr><td>L15 · 注</td><td lang="en">Decide whether to retrieve</td><td>决定是否检索</td></tr>
<tr><td>L18 · 注</td><td lang="en">Assess LLM decision (call `retriever_tool` tool or respond to the user)</td><td>评估大语言模型决策（调用`retriever_tool`工具或响应用户）</td></tr>
<tr><td>L21 · 注</td><td lang="en">Translate the condition outputs to nodes in our graph</td><td>将条件输出转换为图中的节点</td></tr>
<tr><td>L22 · 文</td><td lang="en">tools</td><td>工具</td></tr>
<tr><td>L22 · 文</td><td lang="en">retrieve</td><td>检索</td></tr>
<tr><td>L27 · 注</td><td lang="en">Edges taken after the `action` node is called.</td><td>调用 `action` 节点后获取的边。</td></tr>
<tr><td>L29 · 文</td><td lang="en">retrieve</td><td>检索</td></tr>
<tr><td>L30 · 注</td><td lang="en">Assess agent decision</td><td>评估 智能体决策</td></tr>
</tbody></table>
</details>

<details class="terms"><summary>示例 26 · 2 条</summary>
<table><thead><tr><th>行号</th><th>原文</th><th>中文对照</th></tr></thead><tbody>
<tr><td>L6 · 文</td><td lang="en">What does Lilian Weng say about types of reward hacking?</td><td>Lilian Weng 对奖励投机（reward hacking）的类型有何看法？</td></tr>
<tr><td>L12 · 文</td><td lang="en">Update from node</td><td>从节点更新</td></tr>
</tbody></table>
</details>

<details class="terms"><summary>示例 27 · 17 条</summary>
<table><thead><tr><th>行号</th><th>原文</th><th>中文对照</th></tr></thead><tbody>
<tr><td>L1 · 出</td><td lang="en">Update from node generate_query_or_respond</td><td>从节点generate_query_or_respond更新</td></tr>
<tr><td>L2 · 出</td><td lang="en">Ai Message</td><td>AI 消息</td></tr>
<tr><td>L3 · 出</td><td lang="en">Tool Calls:</td><td>工具调用</td></tr>
<tr><td>L5 · 出</td><td lang="en">Call ID: call_NYu2vq4km9nNNEFqJwefWKu1</td><td>来电号码：call_NYu2vq4km9nNNEFqJwefWKu1</td></tr>
<tr><td>L7 · 出</td><td lang="en">query: types of reward hacking</td><td>查询：奖励投机（reward hacking）的类型</td></tr>
<tr><td>L11 · 出</td><td lang="en">Update from node retrieve</td><td>从节点检索更新</td></tr>
<tr><td>L12 · 出</td><td lang="en">Tool Message</td><td>工具消息</td></tr>
<tr><td>L13 · 出</td><td lang="en">Name: retrieve_blog_posts</td><td>姓名：retrieve_blog_posts</td></tr>
<tr><td>L15 · 出</td><td lang="en">(Note: Some work defines reward tampering as a distinct category of misalignment behavior from reward hacking. But I consider reward hacking as a broader concept here.)</td><td>（注：有些工作将奖励篡改定义为与奖励投机（reward hacking）不同的错位行为。但我认为奖励投机（reward hacking）是一个更广泛的概念。）</td></tr>
<tr><td>L16 · 出</td><td lang="en">At a high level, reward hacking can be categorized into two types: environment or goal misspecification, and reward tampering.</td><td>在高层次上，奖励投机（reward hacking）可以分为两种类型：环境或目标错误指定以及奖励篡改。</td></tr>
<tr><td>L18 · 出</td><td lang="en">Why does Reward Hacking Exist?#</td><td>为什么奖励投机（reward hacking）存在？#</td></tr>
<tr><td>L20 · 出</td><td lang="en">Pan et al. (2022) investigated reward hacking as a function of agent capabilities, including (1) model size, (2) action space resolution, (3) observation space noise, and (4) training time. They also proposed a taxonomy of three types of misspecified proxy rewards:</td><td>潘等人。 (2022) 研究了奖励投机（reward hacking）作为智能体能力的函数，包括 (1) 模型大小、(2) 动作空间分辨率、(3) 观察空间噪声和 (4) 训练时间。他们还提出了三种类型的错误指定代理奖励的分类：</td></tr>
<tr><td>L22 · 出</td><td lang="en">Let&#x27;s Define Reward Hacking#</td><td>让我们定义奖励投机（reward hacking）#</td></tr>
<tr><td>L23 · 出</td><td lang="en">Reward shaping in RL is challenging. Reward hacking occurs when an RL agent exploits flaws or ambiguities in the reward function to obtain high rewards without genuinely learning the intended behaviors or completing the task as designed. In recent years, several related concepts have been proposed, all referring to some form of reward hacking:</td><td>强化学习中的奖励塑造具有挑战性。当 RL 智能体利用奖励函数中的缺陷或模糊性来获取高额奖励而没有真正学习预期行为或完成设计的任务时，奖励投机（reward hacking）就会发生。近年来，已经提出了几个相关概念，所有这些概念都指的是某种形式的奖励投机（reward hacking）：</td></tr>
<tr><td>L27 · 出</td><td lang="en">Update from node generate_answer</td><td>从节点generate_answer更新</td></tr>
<tr><td>L28 · 出</td><td lang="en">Ai Message</td><td>AI 消息</td></tr>
<tr><td>L30 · 出</td><td lang="en">Lilian Weng categorizes reward hacking into two types: environment or goal misspecification, and reward tampering. She considers reward hacking as a broad concept that includes both of these categories. Reward hacking occurs when an agent exploits flaws or ambiguities in the reward function to achieve high rewards without performing the intended behaviors.</td><td>Lilian Weng 将奖励投机（reward hacking）行为分为两种类型：环境或目标错误指定以及奖励篡改。她认为奖励投机（reward hacking）是一个广泛的概念，包括这两个类别。当智能体利用奖励函数中的缺陷或模糊性来获得高额奖励而不执行预期行为时，奖励投机（reward hacking）就会发生。</td></tr>
</tbody></table>
</details>



在本教程中，我们将构建一个 [检索智能体](https://python.langchain.com/docs/tutorials/qa_chat_history)。当你希望大语言模型决定是从向量存储中检索上下文还是直接响应用户时，检索 智能体非常有用。

在本教程结束时，我们将完成以下操作：

1. 获取并预处理将用于检索的文档。
2. 为这些文档建立索引以进行语义搜索，并为智能体创建检索器工具。
3. 构建一个智能体 RAG 系统，可以决定何时使用检索器工具。

![Screenshot 2024-02-14 at 3.43.58 PM.png](assets/screenshot_2024_02_14_3_43_58_pm.png)

## 环境准备

让我们下载所需的包并设置 API 密钥：

```python
%%capture --no-stderr
%pip install -U --quiet langgraph "langchain[openai]" langchain-community langchain-text-splitters
```

```python
import getpass
import os


def _set_env(key: str):
    if key not in os.environ:
        os.environ[key] = getpass.getpass(f"{key}:")


_set_env("OPENAI_API_KEY")
```

!!! tip
    注册 LangSmith 可以快速发现问题并提高 LangGraph 项目的性能。 [LangSmith](https://docs.smith.langchain.com) 允许你使用追踪数据来调试、测试和监控使用 LangGraph 构建的大语言模型应用程序。


## 1. 预处理文档

1. 获取要在我们的 RAG 系统中使用的文档。我们将使用 [Lilian Weng 的优秀博客](https://lilianweng.github.io/) 中的三个最新页面。我们首先使用 `WebBaseLoader` 实用程序获取页面内容：

    ```python
    from langchain_community.document_loaders import WebBaseLoader

    urls = [
        "https://lilianweng.github.io/posts/2024-11-28-reward-hacking/",
        "https://lilianweng.github.io/posts/2024-07-07-hallucination/",
        "https://lilianweng.github.io/posts/2024-04-12-diffusion-video/",
    ]

    docs = [WebBaseLoader(url).load() for url in urls]
    ```

    ```python
    docs[0][0].page_content.strip()[:1000]
    ```

2. 将获取的文档分割成更小的块，以便索引到我们的向量存储中：

    ```python
    from langchain_text_splitters import RecursiveCharacterTextSplitter

    docs_list = [item for sublist in docs for item in sublist]

    text_splitter = RecursiveCharacterTextSplitter.from_tiktoken_encoder(
        chunk_size=100, chunk_overlap=50
    )
    doc_splits = text_splitter.split_documents(docs_list)
    ```

    ```python
    doc_splits[0].page_content.strip()
    ```

## 2. 创建检索工具

现在我们有了分割文档，我们可以将它们索引到向量存储中，用于语义搜索。

1. 使用内存向量存储和 OpenAI 嵌入：

    ```python
    from langchain_core.vectorstores import InMemoryVectorStore
    from langchain_openai import OpenAIEmbeddings

    vectorstore = InMemoryVectorStore.from_documents(
        documents=doc_splits, embedding=OpenAIEmbeddings()
    )
    retriever = vectorstore.as_retriever()
    ```

2. 使用 LangChain 的预构建`create_retriever_tool` 创建检索器工具：

    ```python
    from langchain.tools.retriever import create_retriever_tool

    retriever_tool = create_retriever_tool(
        retriever,
        "retrieve_blog_posts",
        "Search and return information about Lilian Weng blog posts.",
    )
    ```

3. 测试工具：

    ```python
    retriever_tool.invoke({"query": "types of reward hacking"})
    ```

## 3. 生成查询

现在我们将开始为我们的智能体 RAG 图构建组件（[节点](https://github.com/langchain-ai/langgraph/blob/23961cff61a42b52525f3b20b4094d8d2fba1744/docs/docs/concepts/low_level.md#nodes) 和 [边](https://github.com/langchain-ai/langgraph/blob/23961cff61a42b52525f3b20b4094d8d2fba1744/docs/docs/concepts/low_level.md#edges)）。

:::python
请注意，组件将在 [`MessagesState`](https://github.com/langchain-ai/langgraph/blob/23961cff61a42b52525f3b20b4094d8d2fba1744/docs/docs/concepts/low_level.md#messagesstate) — 图状态上运行，其中包含 `messages` 键和[聊天消息](https://python.langchain.com/docs/concepts/messages/) 列表。
:::

:::js
请注意，组件将在 `MessagesZodState` — 图状态上运行，其中包含 `messages` 键和[聊天消息](https://js.langchain.com/docs/concepts/messages/) 列表。
:::

1. 构建一个`generate_query_or_respond`节点。它将调用大语言模型来根据当前图状态（消息列表）生成响应。给定输入消息，它将决定使用检索器工具进行检索，或直接响应用户。请注意，我们让聊天模型可以访问我们之前通过 `.bind_tools` 创建的 `retriever_tool`：

    ```python
    from langgraph.graph import MessagesState
    from langchain.chat_models import init_chat_model

    response_model = init_chat_model("openai:gpt-4.1", temperature=0)


    def generate_query_or_respond(state: MessagesState):
        """Call the model to generate a response based on the current state. Given
        the question, it will decide to retrieve using the retriever tool, or simply respond to the user.
        """
        response = (
            response_model
            # highlight-next-line
            .bind_tools([retriever_tool]).invoke(state["messages"])
        )
        return {"messages": [response]}
    ```

2. 尝试随机输入：

    ```python
    input = {"messages": [{"role": "user", "content": "hello!"}]}
    generate_query_or_respond(input)["messages"][-1].pretty_print()
    ```

    **输出：**
    ```
    ================================== Ai Message ==================================

    Hello! How can I help you today?
    ```

3. 提出一个需要语义搜索的问题：

    ```python
    input = {
        "messages": [
            {
                "role": "user",
                "content": "What does Lilian Weng say about types of reward hacking?",
            }
        ]
    }
    generate_query_or_respond(input)["messages"][-1].pretty_print()
    ```

    **输出：**
    ```
    ================================== Ai Message ==================================
    Tool Calls:
    retrieve_blog_posts (call_tYQxgfIlnQUDMdtAhdbXNwIM)
    Call ID: call_tYQxgfIlnQUDMdtAhdbXNwIM
    Args:
        query: types of reward hacking
    ```

## 4. 评估文档相关性

1. 添加 [条件边](https://github.com/langchain-ai/langgraph/blob/23961cff61a42b52525f3b20b4094d8d2fba1744/docs/docs/concepts/low_level.md#conditional-edges) — `grade_documents` — 以确定检索到的文档是否与问题相关。我们将使用具有结构化输出模式`GradeDocuments`的模型进行文档分级。 `grade_documents`函数将根据评分决策返回要转到的节点的名称（`generate_answer`或`rewrite_question`）：

    ```python
    from pydantic import BaseModel, Field
    from typing import Literal

    GRADE_PROMPT = (
        "You are a grader assessing relevance of a retrieved document to a user question. \n "
        "Here is the retrieved document: \n\n {context} \n\n"
        "Here is the user question: {question} \n"
        "If the document contains keyword(s) or semantic meaning related to the user question, grade it as relevant. \n"
        "Give a binary score 'yes' or 'no' score to indicate whether the document is relevant to the question."
    )


    # highlight-next-line
    class GradeDocuments(BaseModel):
        """Grade documents using a binary score for relevance check."""

        binary_score: str = Field(
            description="Relevance score: 'yes' if relevant, or 'no' if not relevant"
        )


    grader_model = init_chat_model("openai:gpt-4.1", temperature=0)


    def grade_documents(
        state: MessagesState,
    ) -> Literal["generate_answer", "rewrite_question"]:
        """Determine whether the retrieved documents are relevant to the question."""
        question = state["messages"][0].content
        context = state["messages"][-1].content

        prompt = GRADE_PROMPT.format(question=question, context=context)
        response = (
            grader_model
            # highlight-next-line
            .with_structured_output(GradeDocuments).invoke(
                [{"role": "user", "content": prompt}]
            )
        )
        score = response.binary_score

        if score == "yes":
            return "generate_answer"
        else:
            return "rewrite_question"
    ```

2. 使用工具响应中的不相关文档运行此命令：

    ```python
    from langchain_core.messages import convert_to_messages

    input = {
        "messages": convert_to_messages(
            [
                {
                    "role": "user",
                    "content": "What does Lilian Weng say about types of reward hacking?",
                },
                {
                    "role": "assistant",
                    "content": "",
                    "tool_calls": [
                        {
                            "id": "1",
                            "name": "retrieve_blog_posts",
                            "args": {"query": "types of reward hacking"},
                        }
                    ],
                },
                {"role": "tool", "content": "meow", "tool_call_id": "1"},
            ]
        )
    }
    grade_documents(input)
    ```

3. 确认相关文件的分类如下：

    ```python
    input = {
        "messages": convert_to_messages(
            [
                {
                    "role": "user",
                    "content": "What does Lilian Weng say about types of reward hacking?",
                },
                {
                    "role": "assistant",
                    "content": "",
                    "tool_calls": [
                        {
                            "id": "1",
                            "name": "retrieve_blog_posts",
                            "args": {"query": "types of reward hacking"},
                        }
                    ],
                },
                {
                    "role": "tool",
                    "content": "reward hacking can be categorized into two types: environment or goal misspecification, and reward tampering",
                    "tool_call_id": "1",
                },
            ]
        )
    }
    grade_documents(input)
    ```

## 5. 重写问题

1. 构建`rewrite_question`节点。检索器工具可能返回潜在不相关的文档，这表明需要改进原始用户问题。为此，我们将调用 `rewrite_question` 节点：

    ```python
    REWRITE_PROMPT = (
        "Look at the input and try to reason about the underlying semantic intent / meaning.\n"
        "Here is the initial question:"
        "\n ------- \n"
        "{question}"
        "\n ------- \n"
        "Formulate an improved question:"
    )


    def rewrite_question(state: MessagesState):
        """Rewrite the original user question."""
        messages = state["messages"]
        question = messages[0].content
        prompt = REWRITE_PROMPT.format(question=question)
        response = response_model.invoke([{"role": "user", "content": prompt}])
        return {"messages": [{"role": "user", "content": response.content}]}
    ```

2. 尝试一下：

    ```python
    input = {
        "messages": convert_to_messages(
            [
                {
                    "role": "user",
                    "content": "What does Lilian Weng say about types of reward hacking?",
                },
                {
                    "role": "assistant",
                    "content": "",
                    "tool_calls": [
                        {
                            "id": "1",
                            "name": "retrieve_blog_posts",
                            "args": {"query": "types of reward hacking"},
                        }
                    ],
                },
                {"role": "tool", "content": "meow", "tool_call_id": "1"},
            ]
        )
    }

    response = rewrite_question(input)
    print(response["messages"][-1]["content"])
    ```

    **输出：**
    ```
    What are the different types of reward hacking described by Lilian Weng, and how does she explain them?
    ```

## 6. 生成答案

1. 构建`generate_answer`节点：如果我们通过了评分者检查，我们可以根据原始问题和检索到的上下文生成最终答案：

    ```python
    GENERATE_PROMPT = (
        "You are an assistant for question-answering tasks. "
        "Use the following pieces of retrieved context to answer the question. "
        "If you don't know the answer, just say that you don't know. "
        "Use three sentences maximum and keep the answer concise.\n"
        "Question: {question} \n"
        "Context: {context}"
    )


    def generate_answer(state: MessagesState):
        """Generate an answer."""
        question = state["messages"][0].content
        context = state["messages"][-1].content
        prompt = GENERATE_PROMPT.format(question=question, context=context)
        response = response_model.invoke([{"role": "user", "content": prompt}])
        return {"messages": [response]}
    ```

2. 尝试一下：

    ```python
    input = {
        "messages": convert_to_messages(
            [
                {
                    "role": "user",
                    "content": "What does Lilian Weng say about types of reward hacking?",
                },
                {
                    "role": "assistant",
                    "content": "",
                    "tool_calls": [
                        {
                            "id": "1",
                            "name": "retrieve_blog_posts",
                            "args": {"query": "types of reward hacking"},
                        }
                    ],
                },
                {
                    "role": "tool",
                    "content": "reward hacking can be categorized into two types: environment or goal misspecification, and reward tampering",
                    "tool_call_id": "1",
                },
            ]
        )
    }

    response = generate_answer(input)
    response["messages"][-1].pretty_print()
    ```

    **输出：**
    ```
    ================================== Ai Message ==================================

    Lilian Weng categorizes reward hacking into two types: environment or goal misspecification, and reward tampering. She considers reward hacking as a broad concept that includes both of these categories. Reward hacking occurs when an agent exploits flaws or ambiguities in the reward function to achieve high rewards without performing the intended behaviors.
    ```

## 7. 组装图

* 从 `generate_query_or_respond` 开始，确定是否需要调用 `retriever_tool`
* 使用 `tools_condition` 路由到下一步：
    * 如果`generate_query_or_respond`返回`tool_calls`，则调用`retriever_tool`检索上下文 
    * 否则直接回复用户
* 对检索到的文档内容与问题的相关性 (`grade_documents`) 进行评分并进入下一步：
    * 如果不相关，请使用 `rewrite_question` 重写问题，然后再次调用 `generate_query_or_respond`
    * 如果相关，则继续进行 `generate_answer` 并使用 `ToolMessage` 和检索到的文档上下文生成最终响应

```python
from langgraph.graph import StateGraph, START, END
from langgraph.prebuilt import ToolNode
from langgraph.prebuilt import tools_condition

workflow = StateGraph(MessagesState)

# Define the nodes we will cycle between
workflow.add_node(generate_query_or_respond)
workflow.add_node("retrieve", ToolNode([retriever_tool]))
workflow.add_node(rewrite_question)
workflow.add_node(generate_answer)

workflow.add_edge(START, "generate_query_or_respond")

# Decide whether to retrieve
workflow.add_conditional_edges(
    "generate_query_or_respond",
    # Assess LLM decision (call `retriever_tool` tool or respond to the user)
    tools_condition,
    {
        # Translate the condition outputs to nodes in our graph
        "tools": "retrieve",
        END: END,
    },
)

# Edges taken after the `action` node is called.
workflow.add_conditional_edges(
    "retrieve",
    # Assess agent decision
    grade_documents,
)
workflow.add_edge("generate_answer", END)
workflow.add_edge("rewrite_question", "generate_query_or_respond")

# Compile
graph = workflow.compile()
```

可视化图：

```python
from IPython.display import Image, display

display(Image(graph.get_graph().draw_mermaid_png()))
```

![Graph](assets/agentic-rag-output.png)

## 8. 运行智能体RAG

```python
for chunk in graph.stream(
    {
        "messages": [
            {
                "role": "user",
                "content": "What does Lilian Weng say about types of reward hacking?",
            }
        ]
    }
):
    for node, update in chunk.items():
        print("Update from node", node)
        update["messages"][-1].pretty_print()
        print("\n\n")
```

**输出：**
```
Update from node generate_query_or_respond
================================== Ai Message ==================================
Tool Calls:
  retrieve_blog_posts (call_NYu2vq4km9nNNEFqJwefWKu1)
 Call ID: call_NYu2vq4km9nNNEFqJwefWKu1
  Args:
    query: types of reward hacking



Update from node retrieve
================================= Tool Message ==================================
Name: retrieve_blog_posts

(Note: Some work defines reward tampering as a distinct category of misalignment behavior from reward hacking. But I consider reward hacking as a broader concept here.)
At a high level, reward hacking can be categorized into two types: environment or goal misspecification, and reward tampering.

Why does Reward Hacking Exist?#

Pan et al. (2022) investigated reward hacking as a function of agent capabilities, including (1) model size, (2) action space resolution, (3) observation space noise, and (4) training time. They also proposed a taxonomy of three types of misspecified proxy rewards:

Let's Define Reward Hacking#
Reward shaping in RL is challenging. Reward hacking occurs when an RL agent exploits flaws or ambiguities in the reward function to obtain high rewards without genuinely learning the intended behaviors or completing the task as designed. In recent years, several related concepts have been proposed, all referring to some form of reward hacking:



Update from node generate_answer
================================== Ai Message ==================================

Lilian Weng categorizes reward hacking into two types: environment or goal misspecification, and reward tampering. She considers reward hacking as a broad concept that includes both of these categories. Reward hacking occurs when an agent exploits flaws or ambiguities in the reward function to achieve high rewards without performing the intended behaviors.
``` 