# Agent 系列之Reflection框架解析

[letsgogo7](https://blog.csdn.net/letsgogo7) · [CSDN 原文](https://blog.csdn.net/letsgogo7/article/details/138392568) · 2024-05-03 · [回到 Reflexion 学习目录](../README.zh-CN.md) · [技术术语表](Reflexion技术术语表.md)

> 版权声明：本文为博主原创文章，遵循[CC 4.0 BY-SA](https://creativecommons.org/licenses/by-sa/4.0/)版权协议，转载请附上原文出处链接和本声明。
>
> **本地整理说明**　正文保留原文顺序、署名、链接及所有配图。将网页排版转为 Markdown，配图使用本地相对路径。整理版沿用 [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.zh-hans)。原图中标示的来源和各自署名保持不变。文末的译注与对照由整理者编写，和作者正文分开标识。

## 原文

<strong>Reflexion: Language Agents with Verbal Reinforcement Learning论文介绍了一种名为“Reflexion”的新框架，通过反思提高决策能力。</strong>

### <strong>论文摘要</strong>

【论文标题】：《Reflexion: Language Agents with Verbal Reinforcement Learning》；

【发布时间】：2023.10.10；

【论文链接】：https://arxiv.org/abs/2303.11366；

【内容摘要】

这篇论文介绍了一种名为“Reflexion”的新框架，用于强化LLM Agent，而不是通过更新权重的方法进行学习。传统的强化学习方法需要大量的训练样本和昂贵的模型微调，这对于把大型语言模型（LLMs）与外部环境进行交互作为目标驱动的代理来说仍然是具有挑战性的。Reflexion通过将任务反馈信号转化为反思，并将其保存在循环记忆缓冲区中以诱导更好的决策，在后续试验中提高决策能力。该框架灵活地集成了各种类型和来源的反馈信号，并在多种任务上取得了显著的改进，包括序列决策、编码和语言推理等。例如，在HumanEval编程基准测试中，Reflexion实现了91％的准确率，超过了之前的GPT-4(其准确率为80％)。此外，作者还进行了不同反馈信号、反馈集成方法和代理类型的分析和实验，提供了对性能影响的见解。最后，作者发布了所有代码、演示和数据集，以便其他人可以尝试并进一步研究这个新框架。

### <strong>主要内容</strong>

方法描述

“Reflexion”强化学习框架，它由三个不同的模型组成：Actor、Evaluator和Self-Reflection。Actor模型使用大型语言模型（LLM）来生成文本和动作，并在环境中接收观察结果。Evaluator模型负责评估Actor产生的轨迹的质量，并计算一个奖励分数以反映其性能。Self-Reflection模型则对反馈内容进行反思，为后续流程提供有价值的反馈信息。这三个模型共同协作，在任务中不断迭代优化，从而提高决策能力。

![行动者、评价器与记忆](../images/CSDN-138392568-01.png)

#### 方法改进

该论文提出的“Reflexion”框架引入了记忆机制，包括短期和长期记忆。短期记忆用于存储最近的任务历史记录，而长期记忆则存储来自Self-Reflection模型的经验反馈。这种记忆机制使得Agent能够记住重要的经验并应用于后续的决策过程中，从而提高了决策能力和适应性。

#### 解决的问题

该论文主要解决了强化学习中的两个问题：一是如何评估生成的输出质量；二是如何提供有用的反馈信息以帮助Agent改进自身的表现。通过设计有效的奖励函数和自省模型，该论文提出的“Reflexion”框架可以有效地解决这些问题，从而实现更高效的决策过程。

#### 文章优点

该论文提出了一种新的强化学习方法——Reflexion，通过利用自然语言来优化策略，并使用自反反馈来帮助智能体从过去的错误中学习。相比于传统的强化学习方法，Reflexion具有以下优点：

- 不需要对大型语言模型进行微调；
- 允许提供更细致的反馈信号，例如针对特定行动的改变；
- 提供了更明确和可解释的前向记忆，以及更具体的下一步操作提示；
- 可以避免传统强化学习中的黑盒问题，提高智能体的可解释性和诊断能力。

#### 方法创新点

该论文的主要贡献在于提出了Reflexion这一新型强化学习方法，并在实验中证明了其有效性。具体来说，该方法有以下几个创新点：

- 利用自然语言作为反馈信号，将二进制或标量环境反馈转化为文本形式的自反反馈，从而为智能体提供了更加清晰和可解释的方向；
- 使用长短期记忆（LSTM）网络存储自反反馈经验，以便于智能体在未来的学习过程中参考；
- 在LeetcodeHardGym环境中进行了大量的实验验证，证明了Reflexion在决策制定、推理和编程任务上的有效性。

###

### <strong>LangChain实现</strong>

![带搜索和引用的回答修订](../images/CSDN-138392568-02.png)

论文中框架主要由三部分构成（上文已介绍过）:

1. Actor (agent) with self-reflection
2. External evaluator (task-specific, e.g. code compilation steps)
3. Episodic memory that stores the reflections from (1).

### <strong>Actor (with reflection)</strong>

### Actor主要由以下部分构成：

1. Tools/tool execution
2. Initial responder: generate an initial response (and self-reflection)
3. Revisor: re-respond (and reflec) based on previous reflections

A.Construct tools构建工具

![工具执行与结果分组](../images/CSDN-138392568-03.png)

B.Initial responder

![系统提示和输出结构](../images/CSDN-138392568-04.png)

![初答与格式校验](../images/CSDN-138392568-05.png)

##### C.Revision

![修订结构与引用要求](../images/CSDN-138392568-06.png)

![一次修订调用](../images/CSDN-138392568-07.png)

### <strong>总结与思考</strong>

通过反思与长短期记忆可以提升生成内容的质量，但整体步骤可能比较耗时。LangChain中给的例子没有突出说明长短期记忆部分，仅对Actor部分做了展示。

站在未来的角度来看，LLM的能力还需要巨幅的提升。一生二，二生三，三生万物，当前的大模型还远不具备“一”的能力，而现在基于能力不健全的大模型（LLM）所做的设计与尝试，还有很长的路要走。期待我们在这条道路上，能够越走越远~

---

关于我：AI产品经理（目前在寻找新机会），主要关注AI Agent 应用。公众号：AI奋进者。如有好的想法欢迎一起沟通交流。

<strong>Agent系列文章已经逐步更新：</strong>

[Agent系列之LATS（Language Agent Tree Search）框架解析](https://blog.csdn.net/letsgogo7/article/details/138418668)　![链接图标](../images/CSDN-138392568-08.png) <https://blog.csdn.net/letsgogo7/article/details/138418668>

[Agent 系列之 ReWOO框架解析](https://blog.csdn.net/letsgogo7/article/details/138259507)　![链接图标](../images/CSDN-138392568-08.png) <https://blog.csdn.net/letsgogo7/article/details/138259507>

[Agent系列之 Plan-and-Solve Prompting 论文解析](https://blog.csdn.net/letsgogo7/article/details/138259154)　![链接图标](../images/CSDN-138392568-08.png) <https://blog.csdn.net/letsgogo7/article/details/138259154>

[Agent系列之LangChain中ReAct的实现原理浅析](https://blog.csdn.net/letsgogo7/article/details/138197137)　![链接图标](../images/CSDN-138392568-08.png) <https://blog.csdn.net/letsgogo7/article/details/138197137>

[Agent系列之ReAct: Reasoning and Acting in LLM 论文解析](https://blog.csdn.net/letsgogo7/article/details/138259590)　![链接图标](../images/CSDN-138392568-08.png) <https://blog.csdn.net/letsgogo7/article/details/138259590>[Agent 系列之 LLM Compiler框架解析](https://blog.csdn.net/letsgogo7/article/details/138284351)　![链接图标](../images/CSDN-138392568-08.png) <https://blog.csdn.net/letsgogo7/article/details/138284351>

[Agent 系列之Reflection框架解析](https://blog.csdn.net/letsgogo7/article/details/138392568)　![链接图标](../images/CSDN-138392568-08.png) <https://blog.csdn.net/letsgogo7/article/details/138392568>

<strong> </strong>

---

## 整理者附录 · 原图英文与中文对照

文题采用 Reflection，正文论文为 *Reflexion: Language Agents with Verbal Reinforcement Learning*（《Reflexion：通过语言强化学习训练语言智能体》）。本文的旧代码以截图发布，下面按图转录。未显示的字符以省略号标出，保留原图和字段，不把不可见的代码补成其他版本。此处只供阅读，无需执行外部 API。

### 图 01　Reflexion 中的反馈与记忆

智能体（Agent）的行动者（Actor，语言模型）把行动（Action）交给环境（Environment），环境返回观察与奖励（Obs / Reward）。当前轨迹（Trajectory）充当短期记忆（short-term memory）。评估器（Evaluator，语言模型）依据轨迹给出内部反馈（Internal feedback）。内部反馈或外部反馈（External feedback）进入自我反思模块（Self-reflection，语言模型），产生反思文本（Reflective text）。作为长期记忆（long-term memory）的经验（Experience）与短期轨迹都可以影响行动者下一次选择。

### 图 02　行动者的初答、搜索与修订

- 第 1 步，用户请求（User Request）交给应答器（Responder）。
- 图中两个第 2 步，生成初答（Initial response），包含回答（Response）、批评（Critique）和搜索词（Search）等，随后执行工具（Execute Tools）。
- 第 3 步，把工具结果交给修订器（Revisor）。
- 图中两个第 4 步，生成修订后的回答（Revised Response），包含回答、批评、搜索词和引用（Citations）等，必要时再使用工具。重复 N 次（Repeat N times）。结束时回复用户（End. Respond to user）。

正文对实现的分工可译为“带自我反思能力的行动者、与任务相关的外部评估器（例如代码编译步骤）、保存第一项反思的情景记忆”。行动者部分涉及工具与工具执行、生成初稿和自我反思的初答器、依据以前的反思重新作答并再次反思的修订器。后面的 A、B、C 三步分别是构建工具、生成初答、修订答案。

### 图 03　工具执行与结果分组

原图 03–07 中的旧版写法可与 [LangGraph 同题教程](../../../../02-框架学习/LangGraph/官方教程/03-规划与推理/Reflexion/001%20Reflexion官方原版.ipynb) 的第 11–20 单元对照。固定教程所附代码版权归 LangChain, Inc.（2024），使用 [MIT 许可](../../../../02-框架学习/LangGraph/官方教程/03-规划与推理/Reflexion/LICENSE)。

```python
from collections import defaultdict
from typing import List

from langchain.output_parsers.openai_tools import (
    JsonOutputToolsParser,
    PydanticToolsParser,
)
from langchain_core.messages import AIMessage, BaseMessage, HumanMessage, ToolMessage
from langgraph.prebuilt.tool_executor import ToolExecutor, ToolInvocation

# This is a helper class we have that is useful for running tools
# It takes in an agent action and calls that tool and returns the result
tool_executor = ToolExecutor([tavily_tool])
# Parse the tool messages for the execution / invocation
parser = JsonOutputToolsParser(return_id=True)


def execute_tools(state: List[BaseMessage]) -> List[BaseMessage]:
    tool_invocation: AIMessage = state[-1]
    parsed_tool_calls = parser.invoke(tool_invocation)
    ids = []
    tool_invocations = []
    for parsed_call in parsed_tool_calls:
        for query in parsed_call["args"]["search_queries"]:
            tool_invocations.append(
                ToolInvocation(
                    # We only have this one for now. Would want to map it
                    # if we change
                    tool="tavily_search_results_json",
                    tool_input=query,
                )
            )
            ids.append(parsed_call["id"])

    outputs = tool_executor.batch(tool_invocations)
    outputs_map = defaultdict(dict)
    for id_, output, invocation in zip(ids, outputs, tool_invocations):
        outputs_map[id_][invocation.tool_input] = output

    return [
        ToolMessage(content=json.dumps(query_outputs), tool_call_id=id_)
        for id_, query_outputs in outputs_map.items()
    ]
```

注释的意思是“这个辅助类负责运行工具。它接收智能体的行动，调用相应工具并返回结果。解析工具消息，用于执行或调用。目前只有这一个工具，如果发生变化就需要做映射”。`return_id=True` 保留原调用编号。每个问题可提出多个查询，批量执行后按编号和查询词重新归组，一条 `ToolMessage` 对应一次原始调用。

### 图 04　提示与输出的数据结构

```python
import datetime

from langchain_core.prompts import ChatPromptTemplate, MessagesPlaceholder
from langchain_core.pydantic_v1 import BaseModel, Field, ValidationError
from langchain_openai import ChatOpenAI
from langsmith import traceable

actor_prompt_template = ChatPromptTemplate.from_messages(
    [
        (
            "system",
            """You are expert researcher.
Current time: {time}

1. {first_instruction}
2. Reflect and critique your answer. Be severe to maximize improvement.
3. Recommend search queries to research information and improve your answer.""",
        ),
        MessagesPlaceholder(variable_name="messages"),
        ("system", "Answer the user's question above using the required format."),
    ]
).partial(
    time=lambda: datetime.datetime.now().isoformat(),
)


class Reflection(BaseModel):
    missing: str = Field(description="Critique of what is missing.")
    superfluous: str = Field(description="Critique of what is superfluous")


class AnswerQuestion(BaseModel):
    """Answer the question."""

    answer: str = Field(description="~250 word detailed answer to the question.")
    reflection: Reflection = Field(description="Your reflection on the initial answer.")
    search_queries: List[str] = Field(
        description="1-3 search queries for researching improvements to address the critique of your current answ…
    )
```

**系统提示译文**　你是一名研究专家。当前时间为 `{time}`。第一步按 `{first_instruction}` 行事。第二步反思并批评你的回答。严格要求，尽可能改善答案。第三步推荐检索词，查找信息、改进答案。插入历史消息后，要求“按规定格式回答上面用户的问题”。

`missing` 指出缺失内容，`superfluous` 指出多余内容。回答结构的说明是“回答问题”。`answer` 为约 250 词的详细回答，`reflection` 是对初答的反思，`search_queries` 为针对当前回答的批评、用于寻找改进资料的 1–3 个查询。原图该字段最右边截断，按可见部分转录。

### 图 05　生成初答并进行格式校验

```python
llm = ChatOpenAI(model="gpt-4-turbo-preview")
initial_answer_chain = actor_prompt_template.partial(
    first_instruction="Provide a detailed ~250 word answer."
) | llm.bind_tools(tools=[AnswerQuestion], tool_choice="AnswerQuestion")
validator = PydanticToolsParser(tools=[AnswerQuestion])


class ResponderWithRetries:
    def __init__(self, runnable, validator):
        self.runnable = runnable
        self.validator = validator

    @traceable
    def respond(self, state: List[BaseMessage]):
        response = []
        for attempt in range(3):
            try:
                response = self.runnable.invoke({"messages": state})
                self.validator.invoke(response)
                return response
            except ValidationError as e:
                state = state + [HumanMessage(content=repr(e))]
        return response

first_responder = ResponderWithRetries(
    runnable=initial_answer_chain, validator=validator
)

example_question = "Why is reflection useful in AI?"
initial = first_responder.respond([HumanMessage(content=example_question)])

parsed = parser.invoke(initial)
parsed
```

第一条指令是“提供约 250 词的详细回答”。示例问题为“为什么反思对人工智能有用？” 这里最多尝试三次。每次先生成再校验，成功便返回，校验失败则把错误文本追加到历史中。三次都没有通过校验时仍会走到最后的返回语句，不能据此假定结果有效。这是格式校验循环，外层反馈修订有自己的计数。

### 图 06　把引用加进修订结构

```python
revise_instructions = """Revise your previous answer using the new information.
    - You should use the previous critique to add important information to your answer.
        - You MUST include numerical citations in your revised answer to ensure it can be verified.
        - Add a "References" section to the bottom of your answer (which does not count towards the word limit).
            - [1] https://example.com
            - [2] https://example.com
    - You should use the previous critique to remove superfluous information from your answer and make SURE it is…
"""

# Extend the initial answer schema to include references.
# Forcing citation in the model encourages grounded responses
class ReviseAnswer(AnswerQuestion):
    """Revise your original answer to your question."""

    references: List[str] = Field(
        description="Citations motivating your updated answer."
    )


revision_chain = actor_prompt_template.partial(
    first_instruction=revise_instructions
) | llm.bind_tools(tools=[ReviseAnswer], tool_choice="ReviseAnswer")
revision_validator = PydanticToolsParser(tools=[ReviseAnswer])

revisor = ResponderWithRetries(runnable=revision_chain, validator=revision_validator)
```

修订指令为“用新信息修改先前的回答。依据此前的批评补充重要信息。修订稿必须加入编号引用，以便核验。在回答底部加上‘参考资料’部分，这部分不计入词数限制。示例为 [1] https://example.com 和 [2] https://example.com。依据之前的批评删去冗余信息，务必确保它……”最后半句已被截图边缘截去。

注释表示扩展初答结构，加入参考资料，强制引用以鼓励模型给出有据可查的回答。类的说明是“修订对该问题的原始回答”。`references` 保存支持更新后答案的引文。

### 图 07　一次修订调用

```python
import json

revised = revisor.respond(
    [
        HumanMessage(content=""),
        initial,
        ToolMessage(
            tool_call_id=initial.additional_kwargs["tool_calls"][0]["id"],
            content=json.dumps(
                tavily_tool.invoke(str(parsed[0]["args"]["search_queries"]))
            ),
        ),
    ]
)

parsed = parser.invoke(revised)
parsed
```

这里把空的人类消息、初答以及工具返回值传给修订器，使用第一条工具调用的编号关联结果。截图把查询列表转为字符串后调用一次搜索工具，与图 03 逐条处理查询的函数有区别。最后解析并显示修订结果。图 08 是网址卡片的图标。

论文、截图和后续教程的区别见 [Reflexion 原始论文索引](Reflexion原始论文索引.md)，基础写作反思循环见 [Reflection 资料索引](../../Reflection/01-技术文档/Reflection原始论文索引.md)。


**图片原始链接（按首次出现顺序）**

[图 01](https://i-blog.csdnimg.cn/blog_migrate/05012ca5a7c3bd7759dc0f2107016f85.png) · [图 02](https://i-blog.csdnimg.cn/blog_migrate/b568cb9e94ba4a8be5f0c7113965d9fa.png) · [图 03](https://i-blog.csdnimg.cn/blog_migrate/d1ae125958b5848477cbedb67069c98b.png) · [图 04](https://i-blog.csdnimg.cn/blog_migrate/9e525e79e3fd371d55465aa55ead5d3e.png) · [图 05](https://i-blog.csdnimg.cn/blog_migrate/3d014722b52b6d7b2b50488fd05a616a.png) · [图 06](https://i-blog.csdnimg.cn/blog_migrate/26d3c437850c1975b92992afca1cf90a.png) · [图 07](https://i-blog.csdnimg.cn/blog_migrate/01199ccc47c65eb5967698d0f5a3f164.png) · [图 08](https://i-blog.csdnimg.cn/blog_migrate/003a2ce7eb50c2e24a8c624c260c5930.png)
