# Agent 系列之 ReWOO框架解析

[letsgogo7](https://blog.csdn.net/letsgogo7) · [CSDN 原文](https://blog.csdn.net/letsgogo7/article/details/138259507) · 2024-04-28 · [回到 ReWOO 学习目录](../README.zh-CN.md) · [技术术语表](ReWOO技术术语表.md)

> 版权声明：本文为博主原创文章，遵循[CC 4.0 BY-SA](https://creativecommons.org/licenses/by-sa/4.0/)版权协议，转载请附上原文出处链接和本声明。
>
> **本地整理说明**　正文保留原文顺序、署名、链接及所有配图。将网页排版转为 Markdown，配图使用本地相对路径。整理版沿用 [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.zh-hans)。原图中标示的来源和各自署名保持不变。文末的译注与对照由整理者编写，和作者正文分开标识。

## 原文

ReWOO (Reasoning WithOut Observation)，可以解决ReAct的冗杂问题，减少Token使用，并且在相较复杂情况下，表现了比ReAct等框架下更好的鲁棒性。

### <strong>论文摘要</strong>

【论文标题】：《ReWOO: Decoupling Reasoning from Observations for Efficient Augmented Language Models》；

【发布时间】：2023.05.23；

【论文链接】：https://arxiv.org/abs/2305.18323；

【内容摘要】

论文主要介绍了一种新的增强型语言模型（ALM）方法——ReWOO，旨在解决现有ALM系统计算复杂度高、重复执行等问题。该方法将推理过程与外部观察分离，从而显著减少token消耗，并在六个公共NLP基准测试和一个定制数据集上实现了性能提升。此外，这种方法还可以通过解耦参数模块和非参数工具调用来实现指令微调，从而将大型语言模型卸载到更小的语言模型中，大大减少了模型参数（本文不展开，感兴趣的朋友可自行查阅）。

![依赖观察的推理与 ReWOO](../images/CSDN-138259507-01.png)

### <strong>主要内容</strong>

<strong>论文方法</strong>

ReWOO（Reasoning with Work and Solve）框架包含三个部分：Planner、Worker和Solver。其中，Planner使用可预见推理能力为复杂任务创建解决方案蓝图；Worker通过工具调用来与环境交互，并将实际证据或观察结果填充到指令中；Solver处理所有计划和证据以制定原始任务或问题的解决方案。

![依赖观察的推理与 ReWOO](../images/CSDN-138259507-01.png)

图 2：在 (a) ReAct中，首先使用上下文提示和示例对用户请求的任务进行包装，然后将其馈入 LLM 以启动推理过程。LLM 生成一个想法 (T) 和一个行动 (A)，然后等待来自工具的观察 (O)， 观察被堆叠到提示历史记录中以启动下一个 LLM 调用。在 ReWOO (b) 中，规划者会立即产生一系列相互关联的计划 (P)，并调用工作者从工具中检索证据 (E)。将 P 和 E 与任务相结合，然后馈入求解器以获得最终答案。请注意，在 (a) 中，上下文和示例会被反复馈入 LLM，导致提示冗余。

![规划器、执行器和求解器](../images/CSDN-138259507-02.png)

以上详细说明了ReWOO与ReAct实现原理的不同。

<strong>Token计算(ReAct)：</strong>

![提示冗余与公式一](../images/CSDN-138259507-03.png)

<strong>这个相对好理解一些，ReAct执行k轮，每轮都与LLM互动，所以Q、C、S的内容每次都传共计k轮；而k轮过程中总计执行了k-1轮T→A→O的循环，并且第j次循环的TAO内容在prompt中传递了k-j次（例如第一次的内容在后续循环中不断被当做历史数据传入除了第一次O(∩_∩)O哈哈~）。</strong>

<strong>Token计算(ReWOO)：</strong>

![词元数公式二](../images/CSDN-138259507-04.png)

<strong>ReWOO仅在第一次和最后一次与LLM交互，P-E对每一步只传入一次。</strong>

<strong>方法改进</strong>

ReWOO采用了新的“Plan-Work-Solve”范式，使Planner能够适应多步和复杂的任务，特别是那些后续步骤依赖于先前步骤观察的任务。此外，通过减少提示冗余，可以避免不必要的输入重复，从而节省计算成本。最后，通过使用Specialization框架，可以提高模型在不同任务上的泛化性能。

<strong>解决的问题</strong>

通过使用该框架，可以提高系统的效率和准确性，同时还可以降低训练成本。

此外，作者还进行了一些额外的实验来探究ReWOO的一些特性。例如，他们发现增加工具数量可能会降低系统的性能，因为一些不必要的工具可能会引入无关的信息。同时，当某些工具失效时，ReWOO相对于ReAct更具鲁棒性。

### <strong>LangChain实现</strong>

![LangChain 执行流程](../images/CSDN-138259507-05.png)

![规划器提示](../images/CSDN-138259507-06.png)

<strong>Planner：</strong>

在prompt中约定了P-E框架，定义了使用的工具(谷歌搜索和LLM)，并给出了P-E的示例。

<strong>Solver：</strong>

基于Plan的内容和Evidence 组成的P-E对整合输出答案。

![求解器实现](../images/CSDN-138259507-07.png)

<strong>总结一下，ReWOO通过总览全局的宏观蓝图规划（Plan）降低与LLM的交互次数（与ReAct相比），不仅可以显著降低token使用量解约成本，且可以有效避免LLM进入任务细节而忘记总体的任务目标导致输出质量下降，在复杂任务中表现较好的鲁棒性。但由于依赖各步骤按顺序执行，可能耗费更多的时间。</strong>

---

关于我：AI产品经理（目前在寻找新机会），主要关注AI Agent 应用。公众号：AI奋进者。如有好的想法欢迎一起沟通交流。

<strong>Agent系列文章已经逐步更新：</strong>

[Agent 系列之 ReWOO框架解析](https://blog.csdn.net/letsgogo7/article/details/138259507)　![链接图标](../images/CSDN-138259507-08.png) <https://blog.csdn.net/letsgogo7/article/details/138259507>

[Agent系列之 Plan-and-Solve Prompting 论文解析](https://blog.csdn.net/letsgogo7/article/details/138259154)　![链接图标](../images/CSDN-138259507-08.png) <https://blog.csdn.net/letsgogo7/article/details/138259154>

[Agent系列之LangChain中ReAct的实现原理浅析](https://blog.csdn.net/letsgogo7/article/details/138197137)　![链接图标](../images/CSDN-138259507-08.png) <https://blog.csdn.net/letsgogo7/article/details/138197137>

[Agent系列之ReAct: Reasoning and Acting in LLM 论文解析](https://blog.csdn.net/letsgogo7/article/details/138259590)　![链接图标](../images/CSDN-138259507-08.png) <https://blog.csdn.net/letsgogo7/article/details/138259590>[Agent 系列之 LLM Compiler框架解析](https://blog.csdn.net/letsgogo7/article/details/138284351)　![链接图标](../images/CSDN-138259507-08.png) <https://blog.csdn.net/letsgogo7/article/details/138284351>

---

## 整理者附录 · 原图英文与中文对照

标题中的 Reasoning WithOut Observation 可译作“不依赖观察进行推理”，论文题名译作《ReWOO：将推理与观察解耦，提升增强语言模型的效率》。正文出现的 “Reasoning with Work and Solve” 是文章中的另一种说法。查论文术语时请以论文为准。图 01 在原文中出现两次，图 08 为链接卡片图标。

### 图 01　论文图 2，两种组织推理的方式

**a. 依赖观察的推理（Reasoning with Observation）**　先把用户任务（Task）与上下文提示（context）、示例（exemplars）组合，交给大语言模型（LLM）开始推理。模型生成思考（T）和行动（A），然后等待工具（Tool）的观察（O）。把观察加进提示历史，开始下一轮模型调用。

**b. ReWOO**　规划器（Planner）一次生成一组相互依赖的计划（P），调用执行器（Worker），由工具取得证据（E）。把计划与证据同任务组合起来，交给求解器（Solver），得出最终答案并交还用户（User）。请注意，a 中的上下文和示例会被反复输入模型，造成提示冗余。

### 图 02　论文图 1，围绕一杯鸡尾酒安排任务

规划器的提示开头为“对于以下任务，……”和“例如……”。用户问“制作 The Hennchata 主要成分的干邑酒庄叫什么名字？”

| 证据 | 规划器预先写出的计划 | 执行器实际代入的输入与获得的证据 |
| --- | --- | --- |
| #E1 | 查找有关 The Hennchata 的更多资料。用 Wikipedia 查询名称。 | The Hennchata 是一种含轩尼诗干邑的鸡尾酒…… |
| #E2 | 确定主要成分。让 LLM 基于 #E1 回答主要成分是什么。 | 上下文为“这是一种含轩尼诗干邑的鸡尾酒……”，得到轩尼诗干邑（Hennessy cognac）。 |
| #E3 | 查询主要成分的更多信息，在 Wikipedia 中查询 #E2。 | 查询轩尼诗干邑，返回“Jas Hennessy & Co.，通常称为……” |
| #E4 | 确定酒庄名称。让 LLM 根据 #E3 回答制作 #E2 的酒庄叫什么。 | 将轩尼诗干邑及上一行的介绍代入，返回 Jas Hennessy & Co.。 |

求解器的上下文提示为“根据给出的计划和证据解决任务……”。四个配对依次写明，寻找饮品资料，得到“这款鸡尾酒由轩尼诗干邑和墨西哥米浆饮料 horchata agua fresca 等调制”；找主要成分，得到轩尼诗干邑；找主要成分的资料，得到“Jas Hennessy & Co. 通常简称 Hennessy（法语发音 [ɛnɛsi]）……”；查找生产这种成分的酒庄，得到 Jas Hennessy & Co.。最终答案为 Jas Hennessy & Co。

**图注译文**　给出问题后，规划器在工具响应前写出包含相互关联计划的整体方案。该方案指导执行器使用外部工具收集证据。最后把计划与证据配对交给求解器，得出答案。

### 图 03　2.2 减少提示冗余

将推理与观察交替安排的增强语言模型系统会产生图 2a 中的提示冗余。设一个依赖观察的系统经过 k 步推理回答问题 Q，得到最终回答 R。起始输入包括上下文提示 C 与 n 个示例组成的集合 S = {Sᵢ | i ∈ [1, n]}。系统反复生成思考、行动、观察三元组（Tⱼ, Aⱼ, Oⱼ），j ∈ [1, k]。用 Θ(p) 表示文本序列 p 的词元数。输入词元总量见公式（1）。

```text
#Token_I^TAO = Θ(C + S + Q)
             + Σ[j=1..k−1] Θ(C + S + Q + Σ[t=1..j](Tₜ + Aₜ + Oₜ))
             = kΘ(Q) + kΘ(C) + kΘ(S)
             + Σ[j=1..k−1](k−j)Θ(Tⱼ + Aⱼ + Oⱼ)                      (1)
```

末行四项依次是问题、上下文、示例和反复输入的推理三元组。

### 图 04　延续公式（1），对照 ReWOO 的公式（2）

上式表明重复且相同的提示会被冗余地输入。上下文和示例的词元数通常不小，随着步骤数 k 增长，输入词元规模可能呈二次增长，导致超出词元上限并带来高昂的计算与时间开销。ReWOO 避免了图 2a 的交替模式，结构如图 2b。令（Pⱼ, Êⱼ, Eⱼ）分别代表第 j 步的计划、证据变量 #E 以及证据返回值，j ∈ [1, k]。输入总量为

```text
#Token_I^ReWOO = Θ(C_planner + S + Q)
               + Θ(C_solver + Q + Σ[j=1..k](Pⱼ + Eⱼ))
               ≈ 2Θ(Q) + 2Θ(C) + Θ(S) + Σ[j=1..k] Θ(Pⱼ + Eⱼ)          (2)
```

四项分别对应问题、上下文、示例以及计划和证据对。图中计算针对规划和求解阶段。实际系统若把另一次模型调用当作工具，评估总成本时还要单列工具开销。

### 图 05　LangChain 流程

1. 用户请求（User Request）交给规划器。
2. 规划器生成任务（Generate Tasks）。任务列表（Task List）依次为查询超级碗参赛队伍、用语言模型从 #E1 提取第一支队伍、搜索 #E2 这支队伍的统计数据，后续省略。
3. 执行器接收任务，循环执行直至解决任务（Loop to solve task）。
4. 用任务结果更新状态（Update state with task results），传给求解器。
5. 求解器向用户答复（Respond to user）。

### 图 06　规划器提示与示例输入

图 06、07 的代码按截图并对照 [LangGraph 对应教程](../../../../02-框架学习/LangGraph/官方教程/03-规划与推理/ReWOO/001%20ReWOO官方原版.ipynb) 的第 9、19 单元整理，保留截图版写法。LangGraph 代码版权归 LangChain, Inc.（2024），使用 [MIT 许可](../../../../02-框架学习/LangGraph/官方教程/03-规划与推理/ReWOO/LICENSE)。

图中文字说明，这个示例有两种工具。一种叫 Google，实际使用 Tavily 搜索；另一种叫 LLM，调用模型对已有输出推理。LLM 工具得到的提示上下文较少，因此可能比 ReAct 更节约词元。下面转录图片中的代码和提示，保留截图版任务问题与示例中的工具名称。

```python
from langchain_openai import ChatOpenAI
model = ChatOpenAI(temperature=0)

prompt = """For the following task, make plans that can solve the problem step by step. For each plan, indicate \
which external tool together with tool input to retrieve evidence. You can store the evidence into a \
variable #E that can be called by later tools. (Plan, #E1, Plan, #E2, Plan, ...)

Tools can be one of the following:
(1) Google[input]: Worker that searches results from Google. Useful when you need to find short
and succinct answers about a specific topic. The input should be a search query.
(2) LLM[input]: A pretrained LLM like yourself. Useful when you need to act with general
world knowledge and common sense. Prioritize it when you are confident in solving the problem
yourself. Input can be any instruction.

For example,
Task: Thomas, Toby, and Rebecca worked a total of 157 hours in one week. Thomas worked x
hours. Toby worked 10 hours less than twice what Thomas worked, and Rebecca worked 8 hours
less than Toby. How many hours did Rebecca work?
Plan: Given Thomas worked x hours, translate the problem into algebraic expressions and solve
with Wolfram Alpha. #E1 = WolframAlpha[Solve x + (2x − 10) + ((2x − 10) − 8) = 157]
Plan: Find out the number of hours Thomas worked. #E2 = LLM[What is x, given #E1]
Plan: Calculate the number of hours Rebecca worked. #E3 = Calculator[(2 ∗ #E2 − 10) − 8]

Begin!
Describe your plans with rich details. Each Plan should be followed by only one #E.

Task: {task}"""

task = "what is the hometown of the 2024 australian open winner"
```

**规划器提示译文**

为下面的任务制定能够逐步解决问题的计划。对每项计划，指出获取证据所用的外部工具及其输入。可把证据存进变量 #E，供后续工具引用。形式为计划、#E1、计划、#E2、计划……

可用的工具有两种。

1. `Google[input]` 从 Google 搜索结果。适合针对特定主题寻找简明的短答案，输入应为查询语句。
2. `LLM[input]` 是与你类似的预训练语言模型。适合需要一般世界知识和常识的任务。当你有信心自己解决问题时优先使用，输入可以是任意指令。

示例任务中，Thomas、Toby、Rebecca 一周合计工作 157 小时。Thomas 工作 x 小时，Toby 比 Thomas 的两倍少 10 小时，Rebecca 比 Toby 少 8 小时。Rebecca 工作了多少小时？

- 计划一，设 Thomas 工作 x 小时，把题意转为代数表达式，用 Wolfram Alpha 解 `x + (2x − 10) + ((2x − 10) − 8) = 157`，结果记为 #E1。
- 计划二，找出 Thomas 的工作小时数。让 LLM 根据 #E1 回答 x 的值，记为 #E2。
- 计划三，用计算器计算 Rebecca 的工作小时数 `(2 × #E2 − 10) − 8`，结果记为 #E3。

开始。请详细描述计划，每一项计划后只能跟一个 #E。任务为 `{task}`。截图实际输入为“2024 年澳大利亚网球公开赛冠军的家乡在哪里？”提示列出的两种可用工具与算术例子中的 WolframAlpha、Calculator 并不完全对应，例子的工具名不能用来证明程序已注册这些工具。

### 图 07　求解器

```python
solve_prompt = """Solve the following task or problem. To solve the problem, we have made step-by-step Plan and \
retrieved corresponding Evidence to each Plan. Use them with caution since long evidence might \
contain irrelevant information.

{plan}

Now solve the question or task according to provided Evidence above. Respond with the answer
directly with no extra words.

Task: {task}
Response:"""


def solve(state: ReWOO):
    plan = ""
    for _plan, step_name, tool, tool_input in state["steps"]:
        _results = state["results"] or {}
        for k, v in _results.items():
            tool_input = tool_input.replace(k, v)
            step_name = step_name.replace(k, v)
        plan += f"Plan: {_plan}\n{step_name} = {tool}[{tool_input}]"
    prompt = solve_prompt.format(plan=plan, task=state["task"])
    result = model.invoke(prompt)
    return {"result": result.content}
```

**求解器提示译文**　请解决下列任务或问题。为此已制定逐步计划，并为各项计划取回对应的证据。长证据中可能包含无关信息，请谨慎使用。此处插入 `{plan}`。现在请依据上面的证据解决问题或任务。直接给出答案，不添加其他文字。任务为 `{task}`，请回答。

函数按 `steps` 遍历，把 `results` 里已有的证据编号替换成真实值，拼接计划并填入模板，调用模型后将正文放到 `result`。截图直接访问 `state["results"]`，与固定教程的缺键保护有所不同。详见 [ReWOO 原始论文索引](ReWOO原始论文索引.md)。


**图片原始链接（按首次出现顺序）**

[图 01](https://i-blog.csdnimg.cn/blog_migrate/5455c2678e9cb6bd48d71db3609bddee.png) · [图 02](https://i-blog.csdnimg.cn/blog_migrate/2d53fb2606e2ee045332b39dac213630.png) · [图 03](https://i-blog.csdnimg.cn/blog_migrate/4036117d4089043ab159fde35226f86c.png) · [图 04](https://i-blog.csdnimg.cn/blog_migrate/e4919ff844564733948799056db0ea5b.png) · [图 05](https://i-blog.csdnimg.cn/blog_migrate/3cd52eb3ecad526e69cd71846a45ae94.png) · [图 06](https://i-blog.csdnimg.cn/blog_migrate/36fd9932b2a8b545097a60a44dead0de.png) · [图 07](https://i-blog.csdnimg.cn/blog_migrate/c5664f8f1446c0ea130b49805e1d8f6a.png) · [图 08](https://i-blog.csdnimg.cn/blog_migrate/003a2ce7eb50c2e24a8c624c260c5930.png)
