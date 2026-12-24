# AI エージェント学習・技術検証ラボ

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

実行できる Python ノートブックでエージェントの仕組みを学びます。講座に沿った演習、フレームワークのソース調査、同じ課題を使った複数の実装の比較に利用できます。

[AI大模型码农 · AI エージェント開発入門](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/README.ja.md)　·　[P008 · エージェント開発の代表的なパターン](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/README.ja.md)　·　[コード解説・検証用テンプレートをコピー](08-公共资源/Notebook模板/000%20代码解析与验证模板.ipynb)

**[LangGraph · 40 本の中英対訳とオフライン実験](02-框架学习/LangGraph/官方教程/README.ja.md)** · [オフライン閲覧](02-框架学习/LangGraph/官方教程/index.html)

同一コミットのチュートリアル 39 本と ReAct ガイド 1 本です。ノート 26 本と Markdown 14 本に加え、LATS の記事と関連記事 6 本を収録しています。4 言語で同じファイルを参照します。

001 原本、002 中国語訳、003 コード解説、004 検証の順に学びます。001 と 002 は元の出力を保持しており、実行時に課金される場合があります。003 と 004 はプロジェクトのカーネルでオフライン実行できます。

**[LATS · 公式資料の中国語全訳、コード解説、オフライン検証と 9 冊の演習](02-框架学习/LangGraph/官方教程/03-规划与推理/LATS/README.ja.md)**

[英語と中国語の対訳を読む](02-框架学习/LangGraph/官方教程/03-规划与推理/LATS/LATS中英对照.html) · [探索と計画の原理](03-核心技术/07-Planning/LATS/README.ja.md) · [論文と実装の対応](04-源码解析/论文复现/LATS/README.ja.md)

## 最初の実験を実行する

プロジェクト直下の `打开 JupyterLab.cmd` をダブルクリックし、カーネル **AI Agent Course Lab (Python 3.12)** を選びます。`Shift + Enter` でセルを順に実行します。最後にカーネルを再起動して全セルを実行し、前回の状態に依存していないか確認します。終了時は起動したコンソールで `Ctrl+C` を押し、案内に従ってください。

001 の `P8 时长` を実行する前に、誰がデータを読むか予想しましょう。005 のコールバックで答えを確認できます。停止条件だけ調べたい場合は 006 から始められます。002〜008 は `%run` で 001 を自動的に読み込むので、8 ファイルを同じフォルダーに置いてください。

[001 Agent Supervisor の完全な例](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/001%20Agent%20Supervisor完整示例.ipynb)　·　[006 ループと停止条件](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/006%20Agent循环与停止条件解析.ipynb)　·　[学習ノートと検証記録](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/学习笔记.md)

P008 の委任に関する 8 冊を作成済みです。他のパートは一覧への登録のみです。 3 通りとも **55:50** でした。直接、担当エージェント、スーパーバイザーの順に模擬モデルを **0、2、4 回** 呼び出しました。題名、再生時間、未収録のパート、未対応の項目の 4 テストに合格しました。この結果は本例の規則に限られます。実際のモデルの性能や費用は計測していません。

## 学習マップと進捗

一つの実装は、その学習目的に合った場所で管理します。他のテーマからは相対リンクで参照します。下の番号から P008 の該当する実験を開けます。

| ディレクトリ | 目的と進捗 | リンク |
| --- | --- | --- |
| `01-课程学习/` | 動画、書籍、公式チュートリアルに沿った演習。Bilibili の 1 講座、94 パートを登録済み。 | [講座トップ](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/README.ja.md) |
| `02-框架学习/` | LangGraph のグラフ、ツール、計画、検索、連携、デプロイを扱う 40 本。 | [全教材](02-框架学习/LangGraph/官方教程/README.ja.md) · [003](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/003%20模型与工具绑定机制解析.ipynb) · [LATS](02-框架学习/LangGraph/官方教程/03-规划与推理/LATS/README.ja.md) |
| `03-核心技术/` | 個々の仕組みを、原理、素の Python、モデル API、フレームワーク、ソース、比較実験の順に学びます。 | [005](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/005%20多Agent委派机制解析.ipynb) · [LATS](03-核心技术/07-Planning/LATS/README.ja.md) · [ReAct](03-核心技术/08-ReAct/ReAct/README.ja.md) |
| `04-源码解析/` | フレームワークやプロジェクトのコードを追い、論文を再現します。LangChain 1.7.1 のループを検証済みです。 | [006](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/006%20Agent循环与停止条件解析.ipynb) · [LATS](04-源码解析/论文复现/LATS/README.ja.md) · [ReAct](04-源码解析/论文复现/ReAct/README.ja.md) |
| `05-对比实验/` | 同じ課題で実装を比較します。3 種類の呼び出し方法を比較済みです。フレームワーク間の比較は今後行います。 | [007](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/007%20不同调用方式对照实验.ipynb) |
| `06-项目实战/` | 複数の機能を組み合わせたアプリを開発します。サポート、NL2SQL、知識ベース、複数エージェント、深掘り調査を予定しています。 | — |
| `07-个人实验/` | 仮説、小さな試行、失敗も記録します。確認できた結果は関連テーマに整理します。 | — |
| `08-公共资源/` | 複数のテーマで使うデータ、図、テンプレートを置きます。実行できるテンプレートがあります。 | [コード解説・検証用テンプレートをコピー](08-公共资源/Notebook模板/000%20代码解析与验证模板.ipynb) |

## プロジェクト全体の構成

`*` は配下も含めて作成予定の項目です。実際に学習を始める段階で作成します。どの言語版でもディスク上の中国語名をそのまま使います。`.venv/` はローカルで生成します。

<details>
<summary>全体の構成を表示</summary>

```text
ai-agent-course-lab/
├── README.md
├── README.zh-CN.md
├── README.ja.md
├── README.fr.md
├── .gitignore
├── .env.example
├── requirements.txt
├── 打开 JupyterLab.cmd
├── .venv/
├── 01-课程学习/
│   ├── B站/
│   │   └── AI大模型码农-AI Agent开发零基础教程/
│   │       ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       ├── 课程目录.csv
│   │       ├── 01-入门筑基/
│   │       │   ├── P002-认识大模型/ *
│   │       │   ├── P003-大模型的应用场景/ *
│   │       │   ├── P004-Gradio快速入门/ *
│   │       │   ├── P005-提示词工程入门/ *
│   │       │   └── P006-提示词应用实战/ *
│   │       ├── 02-Agent方法论/
│   │       │   ├── P007-Agent应用开发指南/ *
│   │       │   ├── P008-Agent开发典型范式/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── 001 Agent Supervisor完整示例.ipynb
│   │       │   │   ├── 002 工具函数定义与调用解析.ipynb
│   │       │   │   ├── 003 模型与工具绑定机制解析.ipynb
│   │       │   │   ├── 004 单个Agent执行流程解析.ipynb
│   │       │   │   ├── 005 多Agent委派机制解析.ipynb
│   │       │   │   ├── 006 Agent循环与停止条件解析.ipynb
│   │       │   │   ├── 007 不同调用方式对照实验.ipynb
│   │       │   │   ├── 008 异常情况与验证实验.ipynb
│   │       │   │   ├── 学习笔记.md
│   │       │   │   ├── images/ *
│   │       │   │   └── data/ *
│   │       │   ├── P009-Agent核心能力与开发框架/ *
│   │       │   └── P010-大模型时代的Agent开发方法论/ *
│   │       ├── 03-Agent进阶篇/
│   │       ├── 04-Agent项目篇/ *
│   │       ├── 05-RAG原理篇/ *
│   │       ├── 06-RAG进阶篇/ *
│   │       ├── 07-RAG实操篇/ *
│   │       ├── 08-框架实战篇/ *
│   │       ├── 09-Prompt入门到精通/ *
│   │       ├── 10-Transformer入门到精通/ *
│   │       ├── 11-Codex入门到精通/ *
│   │       └── 12-项目实战篇/ *
│   ├── YouTube/ *
│   ├── Coursera/ *
│   ├── DeepLearning.AI/ *
│   ├── 官方教程/ *
│   └── 书籍学习/ *
├── 02-框架学习/
│   ├── LangChain/ *
│   ├── LangGraph/
│   │   └── 官方教程/
│   │       ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       ├── .meta.yml
│   │       ├── 01-快速入门/
│   │       │   ├── 01-基础聊天机器人/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 01-基础聊天机器人官方原版.md
│   │       │   │   ├── 002 01-基础聊天机器人官方教程中文版.md
│   │       │   │   ├── 003 01-基础聊天机器人代码逐段精讲.ipynb
│   │       │   │   ├── 004 01-基础聊天机器人执行流程验证.ipynb
│   │       │   │   ├── 01-基础聊天机器人中英对照.html
│   │       │   │   ├── basic-chatbot.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   ├── snippets/
│   │       │   │   │   ├── chat_model_tabs.md
│   │       │   │   │   └── chat_model_tabs.zh-CN.md
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 02-添加工具/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 02-添加工具官方原版.md
│   │       │   │   ├── 002 02-添加工具官方教程中文版.md
│   │       │   │   ├── 003 02-添加工具代码逐段精讲.ipynb
│   │       │   │   ├── 004 02-添加工具执行流程验证.ipynb
│   │       │   │   ├── 02-添加工具中英对照.html
│   │       │   │   ├── chatbot-with-tools.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 03-添加记忆/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 03-添加记忆官方原版.md
│   │       │   │   ├── 002 03-添加记忆官方教程中文版.md
│   │       │   │   ├── 003 03-添加记忆代码逐段精讲.ipynb
│   │       │   │   ├── 004 03-添加记忆执行流程验证.ipynb
│   │       │   │   ├── 03-添加记忆中英对照.html
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 04-人工介入/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 04-人工介入官方原版.md
│   │       │   │   ├── 002 04-人工介入官方教程中文版.md
│   │       │   │   ├── 003 04-人工介入代码逐段精讲.ipynb
│   │       │   │   ├── 004 04-人工介入执行流程验证.ipynb
│   │       │   │   ├── 04-人工介入中英对照.html
│   │       │   │   ├── chatbot-with-tools.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 05-自定义状态/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 05-自定义状态官方原版.md
│   │       │   │   ├── 002 05-自定义状态官方教程中文版.md
│   │       │   │   ├── 003 05-自定义状态代码逐段精讲.ipynb
│   │       │   │   ├── 004 05-自定义状态执行流程验证.ipynb
│   │       │   │   ├── 05-自定义状态中英对照.html
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 06-时间旅行/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 06-时间旅行官方原版.md
│   │       │   │   ├── 002 06-时间旅行官方教程中文版.md
│   │       │   │   ├── 003 06-时间旅行代码逐段精讲.ipynb
│   │       │   │   ├── 004 06-时间旅行执行流程验证.ipynb
│   │       │   │   ├── 06-时间旅行中英对照.html
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 07-工作流与智能体/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 07-工作流与智能体官方原版.md
│   │       │   │   ├── 002 07-工作流与智能体官方教程中文版.md
│   │       │   │   ├── 003 07-工作流与智能体代码逐段精讲.ipynb
│   │       │   │   ├── 004 07-工作流与智能体执行流程验证.ipynb
│   │       │   │   ├── 07-工作流与智能体中英对照.html
│   │       │   │   ├── images/
│   │       │   │   │   └── agent_workflow.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   ├── workflows/
│   │       │   │   │   └── img/
│   │       │   │   │       ├── agent.png
│   │       │   │   │       ├── augmented_llm.png
│   │       │   │   │       ├── evaluator_optimizer.png
│   │       │   │   │       ├── parallelization.png
│   │       │   │   │       ├── prompt_chain.png
│   │       │   │   │       ├── routing.png
│   │       │   │   │       └── worker.png
│   │       │   │   └── 来源与版本说明.md
│   │       │   └── concepts/
│   │       │       └── img/
│   │       │           └── agent_workflow.png
│   │       ├── 02-对话与抽取/
│   │       │   ├── 01-采集需求生成提示词/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 01-采集需求生成提示词官方原版.ipynb
│   │       │   │   ├── 002 01-采集需求生成提示词官方教程中文版.ipynb
│   │       │   │   ├── 003 01-采集需求生成提示词代码逐段精讲.ipynb
│   │       │   │   ├── 004 01-采集需求生成提示词执行流程验证.ipynb
│   │       │   │   ├── 01-采集需求生成提示词中英对照.html
│   │       │   │   ├── images/
│   │       │   │   │   ├── C01-01.png
│   │       │   │   │   └── C16-01.jpg
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   └── 02-结构化抽取与重试/
│   │       │       ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │       ├── .gitattributes
│   │       │       ├── 001 02-结构化抽取与重试官方原版.ipynb
│   │       │       ├── 002 02-结构化抽取与重试官方教程中文版.ipynb
│   │       │       ├── 003 02-结构化抽取与重试代码逐段精讲.ipynb
│   │       │       ├── 004 02-结构化抽取与重试执行流程验证.ipynb
│   │       │       ├── 02-结构化抽取与重试中英对照.html
│   │       │       ├── images/
│   │       │       │   └── C24-01.jpg
│   │       │       ├── LICENSE
│   │       │       ├── requirements.txt
│   │       │       └── 来源与版本说明.md
│   │       ├── 03-规划与推理/
│   │       │   ├── LATS/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 LATS官方原版.ipynb
│   │       │   │   ├── 002 LATS官方教程中文版.ipynb
│   │       │   │   ├── 003 LATS代码逐段精讲.ipynb
│   │       │   │   ├── 004 LATS执行流程验证.ipynb
│   │       │   │   ├── images/
│   │       │   │   │   ├── 01-搜索流程.png
│   │       │   │   │   ├── 02-状态树.png
│   │       │   │   │   └── 03-执行图.jpg
│   │       │   │   ├── LATS中英对照.html
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── LLMCompiler/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 LLMCompiler官方原版.ipynb
│   │       │   │   ├── 002 LLMCompiler官方教程中文版.ipynb
│   │       │   │   ├── 003 LLMCompiler代码逐段精讲.ipynb
│   │       │   │   ├── 004 LLMCompiler执行流程验证.ipynb
│   │       │   │   ├── images/
│   │       │   │   │   ├── C01-01.png
│   │       │   │   │   └── C14-01.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── LLMCompiler中英对照.html
│   │       │   │   ├── math_tools.py
│   │       │   │   ├── output_parser.py
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── Plan-and-Execute/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 Plan-and-Execute官方原版.ipynb
│   │       │   │   ├── 002 Plan-and-Execute官方教程中文版.ipynb
│   │       │   │   ├── 003 Plan-and-Execute代码逐段精讲.ipynb
│   │       │   │   ├── 004 Plan-and-Execute执行流程验证.ipynb
│   │       │   │   ├── images/
│   │       │   │   │   ├── C01-01.png
│   │       │   │   │   └── C24-01.jpg
│   │       │   │   ├── LICENSE
│   │       │   │   ├── Plan-and-Execute中英对照.html
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── ReAct/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 ReAct官方原版.ipynb
│   │       │   │   ├── 002 ReAct官方教程中文版.ipynb
│   │       │   │   ├── 003 ReAct代码逐段精讲.ipynb
│   │       │   │   ├── 004 ReAct执行流程验证.ipynb
│   │       │   │   ├── images/
│   │       │   │   │   └── C12-01.jpg
│   │       │   │   ├── LICENSE
│   │       │   │   ├── ReAct中英对照.html
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── Reflection/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 Reflection官方原版.ipynb
│   │       │   │   ├── 002 Reflection官方教程中文版.ipynb
│   │       │   │   ├── 003 Reflection代码逐段精讲.ipynb
│   │       │   │   ├── 004 Reflection执行流程验证.ipynb
│   │       │   │   ├── images/
│   │       │   │   │   └── C01-01.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── Reflection中英对照.html
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── Reflexion/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 Reflexion官方原版.ipynb
│   │       │   │   ├── 002 Reflexion官方教程中文版.ipynb
│   │       │   │   ├── 003 Reflexion代码逐段精讲.ipynb
│   │       │   │   ├── 004 Reflexion执行流程验证.ipynb
│   │       │   │   ├── images/
│   │       │   │   │   ├── C01-01.png
│   │       │   │   │   └── C21-01.jpg
│   │       │   │   ├── LICENSE
│   │       │   │   ├── Reflexion中英对照.html
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── ReWOO/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 ReWOO官方原版.ipynb
│   │       │   │   ├── 002 ReWOO官方教程中文版.ipynb
│   │       │   │   ├── 003 ReWOO代码逐段精讲.ipynb
│   │       │   │   ├── 004 ReWOO执行流程验证.ipynb
│   │       │   │   ├── images/
│   │       │   │   │   ├── C01-01.png
│   │       │   │   │   └── C07-01.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   ├── ReWOO中英对照.html
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── Self-Discover/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 Self-Discover官方原版.ipynb
│   │       │   │   ├── 002 Self-Discover官方教程中文版.ipynb
│   │       │   │   ├── 003 Self-Discover代码逐段精讲.ipynb
│   │       │   │   ├── 004 Self-Discover执行流程验证.ipynb
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   ├── Self-Discover中英对照.html
│   │       │   │   └── 来源与版本说明.md
│   │       │   └── ToT/
│   │       │       ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │       ├── .gitattributes
│   │       │       ├── 001 ToT官方原版.ipynb
│   │       │       ├── 002 ToT官方教程中文版.ipynb
│   │       │       ├── 003 ToT代码逐段精讲.ipynb
│   │       │       ├── 004 ToT执行流程验证.ipynb
│   │       │       ├── images/
│   │       │       │   └── C14-01.jpg
│   │       │       ├── img/
│   │       │       │   └── tot.png
│   │       │       ├── LICENSE
│   │       │       ├── requirements.txt
│   │       │       ├── ToT中英对照.html
│   │       │       └── 来源与版本说明.md
│   │       ├── 04-多智能体/
│   │       │   ├── 01-主管调度/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 01-主管调度官方原版.md
│   │       │   │   ├── 002 01-主管调度官方教程中文版.md
│   │       │   │   ├── 003 01-主管调度代码逐段精讲.ipynb
│   │       │   │   ├── 004 01-主管调度执行流程验证.ipynb
│   │       │   │   ├── 01-主管调度中英对照.html
│   │       │   │   ├── assets/
│   │       │   │   │   ├── diagram.png
│   │       │   │   │   ├── multi-output.png
│   │       │   │   │   └── output.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 02-分层团队/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 02-分层团队官方原版.ipynb
│   │       │   │   ├── 002 02-分层团队官方教程中文版.ipynb
│   │       │   │   ├── 003 02-分层团队代码逐段精讲.ipynb
│   │       │   │   ├── 004 02-分层团队执行流程验证.ipynb
│   │       │   │   ├── 02-分层团队中英对照.html
│   │       │   │   ├── images/
│   │       │   │   │   ├── C01-01.png
│   │       │   │   │   ├── C15-01.png
│   │       │   │   │   ├── C22-01.png
│   │       │   │   │   └── C27-01.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   └── 03-多智能体协作/
│   │       │       ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │       ├── .gitattributes
│   │       │       ├── 001 03-多智能体协作官方原版.ipynb
│   │       │       ├── 002 03-多智能体协作官方教程中文版.ipynb
│   │       │       ├── 003 03-多智能体协作代码逐段精讲.ipynb
│   │       │       ├── 004 03-多智能体协作执行流程验证.ipynb
│   │       │       ├── 03-多智能体协作中英对照.html
│   │       │       ├── images/
│   │       │       │   ├── C01-01.png
│   │       │       │   ├── C13-01.png
│   │       │       │   └── C15-03.png
│   │       │       ├── LICENSE
│   │       │       ├── requirements.txt
│   │       │       └── 来源与版本说明.md
│   │       ├── 05-检索增强/
│   │       │   ├── 01-Agentic-RAG/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 01-Agentic-RAG官方原版.md
│   │       │   │   ├── 002 01-Agentic-RAG官方教程中文版.md
│   │       │   │   ├── 003 01-Agentic-RAG代码逐段精讲.ipynb
│   │       │   │   ├── 004 01-Agentic-RAG执行流程验证.ipynb
│   │       │   │   ├── 01-Agentic-RAG中英对照.html
│   │       │   │   ├── assets/
│   │       │   │   │   ├── agentic-rag-output.png
│   │       │   │   │   └── screenshot_2024_02_14_3_43_58_pm.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 02-自适应RAG/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 02-自适应RAG官方原版.ipynb
│   │       │   │   ├── 002 02-自适应RAG官方教程中文版.ipynb
│   │       │   │   ├── 003 02-自适应RAG代码逐段精讲.ipynb
│   │       │   │   ├── 004 02-自适应RAG执行流程验证.ipynb
│   │       │   │   ├── 02-自适应RAG中英对照.html
│   │       │   │   ├── images/
│   │       │   │   │   └── C01-01.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 03-本地自适应RAG/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 03-本地自适应RAG官方原版.ipynb
│   │       │   │   ├── 002 03-本地自适应RAG官方教程中文版.ipynb
│   │       │   │   ├── 003 03-本地自适应RAG代码逐段精讲.ipynb
│   │       │   │   ├── 004 03-本地自适应RAG执行流程验证.ipynb
│   │       │   │   ├── 03-本地自适应RAG中英对照.html
│   │       │   │   ├── images/
│   │       │   │   │   ├── C02-01.png
│   │       │   │   │   └── C23-01.jpg
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 04-纠错RAG/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 04-纠错RAG官方原版.ipynb
│   │       │   │   ├── 002 04-纠错RAG官方教程中文版.ipynb
│   │       │   │   ├── 003 04-纠错RAG代码逐段精讲.ipynb
│   │       │   │   ├── 004 04-纠错RAG执行流程验证.ipynb
│   │       │   │   ├── 04-纠错RAG中英对照.html
│   │       │   │   ├── images/
│   │       │   │   │   └── C01-01.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 05-本地纠错RAG/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 05-本地纠错RAG官方原版.ipynb
│   │       │   │   ├── 002 05-本地纠错RAG官方教程中文版.ipynb
│   │       │   │   ├── 003 05-本地纠错RAG代码逐段精讲.ipynb
│   │       │   │   ├── 004 05-本地纠错RAG执行流程验证.ipynb
│   │       │   │   ├── 05-本地纠错RAG中英对照.html
│   │       │   │   ├── images/
│   │       │   │   │   ├── C01-01.png
│   │       │   │   │   ├── C15-01.jpg
│   │       │   │   │   └── C25-01.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 06-自反思RAG/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 06-自反思RAG官方原版.ipynb
│   │       │   │   ├── 002 06-自反思RAG官方教程中文版.ipynb
│   │       │   │   ├── 003 06-自反思RAG代码逐段精讲.ipynb
│   │       │   │   ├── 004 06-自反思RAG执行流程验证.ipynb
│   │       │   │   ├── 06-自反思RAG中英对照.html
│   │       │   │   ├── images/
│   │       │   │   │   └── C01-01.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   └── 07-本地自反思RAG/
│   │       │       ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │       ├── .gitattributes
│   │       │       ├── 001 07-本地自反思RAG官方原版.ipynb
│   │       │       ├── 002 07-本地自反思RAG官方教程中文版.ipynb
│   │       │       ├── 003 07-本地自反思RAG代码逐段精讲.ipynb
│   │       │       ├── 004 07-本地自反思RAG执行流程验证.ipynb
│   │       │       ├── 07-本地自反思RAG中英对照.html
│   │       │       ├── images/
│   │       │       │   └── C01-01.png
│   │       │       ├── LICENSE
│   │       │       ├── requirements.txt
│   │       │       └── 来源与版本说明.md
│   │       ├── 06-应用实战/
│   │       │   ├── 01-航空客服/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 01-航空客服官方原版.ipynb
│   │       │   │   ├── 002 01-航空客服官方教程中文版.ipynb
│   │       │   │   ├── 003 01-航空客服代码逐段精讲.ipynb
│   │       │   │   ├── 004 01-航空客服执行流程验证.ipynb
│   │       │   │   ├── 01-航空客服中英对照.html
│   │       │   │   ├── images/
│   │       │   │   │   ├── C25-01.jpg
│   │       │   │   │   ├── C33-01.jpg
│   │       │   │   │   ├── C41-01.jpg
│   │       │   │   │   └── C64-01.jpg
│   │       │   │   ├── img/
│   │       │   │   │   ├── customer-support-bot-4.png
│   │       │   │   │   ├── part-1-diagram.png
│   │       │   │   │   ├── part-2-diagram.png
│   │       │   │   │   ├── part-3-diagram.png
│   │       │   │   │   └── part-4-diagram.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 02-代码助手/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 02-代码助手官方原版.ipynb
│   │       │   │   ├── 002 02-代码助手官方教程中文版.ipynb
│   │       │   │   ├── 003 02-代码助手代码逐段精讲.ipynb
│   │       │   │   ├── 004 02-代码助手执行流程验证.ipynb
│   │       │   │   ├── 02-代码助手中英对照.html
│   │       │   │   ├── images/
│   │       │   │   │   └── C01-01.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 03-SQL智能体/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 03-SQL智能体官方原版.md
│   │       │   │   ├── 002 03-SQL智能体官方教程中文版.md
│   │       │   │   ├── 003 03-SQL智能体代码逐段精讲.ipynb
│   │       │   │   ├── 004 03-SQL智能体执行流程验证.ipynb
│   │       │   │   ├── 03-SQL智能体中英对照.html
│   │       │   │   ├── LICENSE
│   │       │   │   ├── output.png
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 04-TNT-LLM/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 04-TNT-LLM官方原版.ipynb
│   │       │   │   ├── 002 04-TNT-LLM官方教程中文版.ipynb
│   │       │   │   ├── 003 04-TNT-LLM代码逐段精讲.ipynb
│   │       │   │   ├── 004 04-TNT-LLM执行流程验证.ipynb
│   │       │   │   ├── 04-TNT-LLM中英对照.html
│   │       │   │   ├── images/
│   │       │   │   │   └── C21-01.jpg
│   │       │   │   ├── img/
│   │       │   │   │   └── tnt_llm.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   └── 05-WebVoyager/
│   │       │       ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │       ├── .gitattributes
│   │       │       ├── 001 05-WebVoyager官方原版.ipynb
│   │       │       ├── 002 05-WebVoyager官方教程中文版.ipynb
│   │       │       ├── 003 05-WebVoyager代码逐段精讲.ipynb
│   │       │       ├── 004 05-WebVoyager执行流程验证.ipynb
│   │       │       ├── 05-WebVoyager中英对照.html
│   │       │       ├── images/
│   │       │       │   ├── C24-02.png
│   │       │       │   ├── C25-02.png
│   │       │       │   ├── C26-02.png
│   │       │       │   └── C27-02.png
│   │       │       ├── img/
│   │       │       │   └── web-voyager.excalidraw.jpg
│   │       │       ├── LICENSE
│   │       │       ├── mark_page.js
│   │       │       ├── requirements.txt
│   │       │       └── 来源与版本说明.md
│   │       ├── 07-模拟与评测/
│   │       │   ├── 01-对话模拟/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 01-对话模拟官方原版.ipynb
│   │       │   │   ├── 002 01-对话模拟官方教程中文版.ipynb
│   │       │   │   ├── 003 01-对话模拟代码逐段精讲.ipynb
│   │       │   │   ├── 004 01-对话模拟执行流程验证.ipynb
│   │       │   │   ├── 01-对话模拟中英对照.html
│   │       │   │   ├── images/
│   │       │   │   │   └── C01-01.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 02-LangSmith对话评测/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 02-LangSmith对话评测官方原版.ipynb
│   │       │   │   ├── 002 02-LangSmith对话评测官方教程中文版.ipynb
│   │       │   │   ├── 003 02-LangSmith对话评测代码逐段精讲.ipynb
│   │       │   │   ├── 004 02-LangSmith对话评测执行流程验证.ipynb
│   │       │   │   ├── 02-LangSmith对话评测中英对照.html
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   ├── simulation_utils.py
│   │       │   │   └── 来源与版本说明.md
│   │       │   └── 03-USACO编程评测/
│   │       │       ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │       ├── .gitattributes
│   │       │       ├── 001 03-USACO编程评测官方原版.ipynb
│   │       │       ├── 002 03-USACO编程评测官方教程中文版.ipynb
│   │       │       ├── 003 03-USACO编程评测代码逐段精讲.ipynb
│   │       │       ├── 004 03-USACO编程评测执行流程验证.ipynb
│   │       │       ├── 03-USACO编程评测中英对照.html
│   │       │       ├── images/
│   │       │       │   ├── C01-01.png
│   │       │       │   ├── C26-01.jpg
│   │       │       │   ├── C45-01.jpg
│   │       │       │   └── C58-01.jpg
│   │       │       ├── img/
│   │       │       │   ├── benchmark.png
│   │       │       │   ├── diagram-part-1.png
│   │       │       │   ├── diagram-part-2.png
│   │       │       │   ├── diagram.png
│   │       │       │   └── usaco.png
│   │       │       ├── LICENSE
│   │       │       ├── requirements.txt
│   │       │       └── 来源与版本说明.md
│   │       ├── 08-部署与权限/
│   │       │   ├── 00-本地服务/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 00-本地服务中英对照.html
│   │       │   │   ├── 001 00-本地服务官方原版.md
│   │       │   │   ├── 002 00-本地服务官方教程中文版.md
│   │       │   │   ├── 003 00-本地服务代码逐段精讲.ipynb
│   │       │   │   ├── 004 00-本地服务执行流程验证.ipynb
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 01-身份认证入门/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 01-身份认证入门官方原版.md
│   │       │   │   ├── 002 01-身份认证入门官方教程中文版.md
│   │       │   │   ├── 003 01-身份认证入门代码逐段精讲.ipynb
│   │       │   │   ├── 004 01-身份认证入门执行流程验证.ipynb
│   │       │   │   ├── 01-身份认证入门中英对照.html
│   │       │   │   ├── img/
│   │       │   │   │   ├── authentication.png
│   │       │   │   │   └── no_auth.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 02-接入身份服务/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 02-接入身份服务官方原版.md
│   │       │   │   ├── 002 02-接入身份服务官方教程中文版.md
│   │       │   │   ├── 003 02-接入身份服务代码逐段精讲.ipynb
│   │       │   │   ├── 004 02-接入身份服务执行流程验证.ipynb
│   │       │   │   ├── 02-接入身份服务中英对照.html
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   └── 03-资源授权/
│   │       │       ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │       ├── .gitattributes
│   │       │       ├── 001 03-资源授权官方原版.md
│   │       │       ├── 002 03-资源授权官方教程中文版.md
│   │       │       ├── 003 03-资源授权代码逐段精讲.ipynb
│   │       │       ├── 004 03-资源授权执行流程验证.ipynb
│   │       │       ├── 03-资源授权中英对照.html
│   │       │       ├── img/
│   │       │       │   └── authorization.png
│   │       │       ├── LICENSE
│   │       │       ├── requirements.txt
│   │       │       └── 来源与版本说明.md
│   │       └── index.html
│   ├── AutoGen/ *
│   ├── CrewAI/ *
│   ├── LlamaIndex/ *
│   ├── OpenAI-Agents-SDK/ *
│   ├── Google-ADK/ *
│   ├── Semantic-Kernel/ *
│   ├── Pydantic-AI/ *
│   └── Agno/ *
├── 03-核心技术/
│   ├── 01-大模型调用/ *
│   ├── 02-Prompt-Engineering/
│   │   └── TNT-LLM/
│   │       ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       ├── 01-技术文档/
│   │       │   ├── TNT-LLM原始论文索引.md
│   │       │   └── TNT-LLM技术术语表.md
│   │       ├── 02-原理解析/
│   │       │   ├── 001 文档摘要与小批次划分.ipynb
│   │       │   ├── 002 分类体系的生成与更新.ipynb
│   │       │   ├── 003 标签解析与类别编号.ipynb
│   │       │   └── 004 类别权重与分类评估.ipynb
│   │       └── 03-独立实现/
│   │           └── 001 原生Python实现TNT-LLM.ipynb
│   ├── 03-Function-Calling/ *
│   ├── 04-Tool-Calling/ *
│   ├── 05-RAG/
│   │   ├── Adaptive-RAG/
│   │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │   │   ├── 01-技术文档/
│   │   │   │   ├── Adaptive-RAG原始论文索引.md
│   │   │   │   └── Adaptive-RAG技术术语表.md
│   │   │   ├── 02-原理解析/
│   │   │   │   ├── 001 按问题选择数据源.ipynb
│   │   │   │   ├── 002 逐篇过滤与查询改写.ipynb
│   │   │   │   └── 003 事实核验与问题匹配.ipynb
│   │   │   └── 03-独立实现/
│   │   │       └── 001 原生Python实现Adaptive-RAG.ipynb
│   │   ├── Agentic-RAG/
│   │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │   │   ├── 01-技术文档/
│   │   │   │   ├── Agentic-RAG技术术语表.md
│   │   │   │   └── Agentic-RAG来源索引.md
│   │   │   ├── 02-原理解析/
│   │   │   │   ├── 001 模型决策与检索工具.ipynb
│   │   │   │   ├── 002 消息历史与相关性判定.ipynb
│   │   │   │   └── 003 改写与再次调用模型.ipynb
│   │   │   └── 03-独立实现/
│   │   │       └── 001 原生Python实现Agentic-RAG.ipynb
│   │   ├── CRAG/
│   │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │   │   ├── 01-技术文档/
│   │   │   │   ├── CRAG原始论文索引.md
│   │   │   │   └── CRAG技术术语表.md
│   │   │   ├── 02-原理解析/
│   │   │   │   ├── 001 检索结果与逐篇判定.ipynb
│   │   │   │   ├── 002 混合命中与补查路由.ipynb
│   │   │   │   └── 003 改写查询与拼接证据.ipynb
│   │   │   └── 03-独立实现/
│   │   │       └── 001 原生Python实现CRAG.ipynb
│   │   └── Self-RAG/
│   │       ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       ├── 01-技术文档/
│   │       │   ├── Self-RAG原始论文索引.md
│   │       │   └── Self-RAG技术术语表.md
│   │       ├── 02-原理解析/
│   │       │   ├── 001 检索与空证据分支.ipynb
│   │       │   ├── 002 依据不足与重新生成.ipynb
│   │       │   └── 003 答非所问与重新检索.ipynb
│   │       └── 03-独立实现/
│   │           └── 001 原生Python实现Self-RAG.ipynb
│   ├── 06-Memory/ *
│   ├── 07-Planning/
│   │   ├── LATS/
│   │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │   │   ├── 01-技术文档/
│   │   │   │   ├── LATS原始论文索引.md
│   │   │   │   ├── LATS技术术语表.md
│   │   │   │   └── LATS框架解析-CSDN.md
│   │   │   ├── 02-原理解析/
│   │   │   │   ├── 001 树结构与节点定义.ipynb
│   │   │   │   ├── 002 蒙特卡洛树搜索原理.ipynb
│   │   │   │   ├── 003 节点选择机制.ipynb
│   │   │   │   ├── 004 候选节点生成机制.ipynb
│   │   │   │   ├── 005 Agent行动与工具执行.ipynb
│   │   │   │   ├── 006 反思与评分机制.ipynb
│   │   │   │   ├── 007 奖励反向传播机制.ipynb
│   │   │   │   ├── 008 搜索终止条件.ipynb
│   │   │   │   └── 009 最优结果选择机制.ipynb
│   │   │   ├── 03-独立实现/
│   │   │   │   └── 001 原生Python实现LATS.ipynb
│   │   │   └── images/
│   │   │       ├── CSDN-01.png
│   │   │       ├── CSDN-02.png
│   │   │       ├── CSDN-03.png
│   │   │       ├── CSDN-04.png
│   │   │       ├── CSDN-05.png
│   │   │       └── CSDN-06.png
│   │   ├── LLMCompiler/
│   │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │   │   ├── 01-技术文档/
│   │   │   │   ├── LLMCompiler原始论文索引.md
│   │   │   │   ├── LLMCompiler技术术语表.md
│   │   │   │   └── LLMCompiler框架解析-CSDN.md
│   │   │   ├── 02-原理解析/
│   │   │   │   ├── 001 流式解析与任务编号.ipynb
│   │   │   │   ├── 002 依赖图与参数解析.ipynb
│   │   │   │   ├── 003 就绪调度与实际并发.ipynb
│   │   │   │   └── 004 汇总决策与增量重规划.ipynb
│   │   │   ├── 03-独立实现/
│   │   │   │   └── 001 原生Python实现LLMCompiler.ipynb
│   │   │   └── images/
│   │   │       ├── CSDN-138284351-01.png
│   │   │       ├── CSDN-138284351-02.png
│   │   │       ├── CSDN-138284351-03.png
│   │   │       ├── CSDN-138284351-04.png
│   │   │       └── CSDN-138284351-05.png
│   │   ├── Plan-and-Execute/
│   │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │   │   ├── 01-技术文档/
│   │   │   │   ├── Plan-and-Execute原始论文索引.md
│   │   │   │   ├── Plan-and-Execute技术术语表.md
│   │   │   │   └── Plan-and-Solve论文解析-CSDN.md
│   │   │   ├── 02-原理解析/
│   │   │   │   ├── 001 目标拆解与有序计划.ipynb
│   │   │   │   ├── 002 单步执行与历史累积.ipynb
│   │   │   │   ├── 003 根据观察重规划.ipynb
│   │   │   │   └── 004 响应路由与终止保护.ipynb
│   │   │   ├── 03-独立实现/
│   │   │   │   └── 001 原生Python实现Plan-and-Execute.ipynb
│   │   │   └── images/
│   │   │       ├── CSDN-138259154-01.png
│   │   │       ├── CSDN-138259154-02.png
│   │   │       ├── CSDN-138259154-03.png
│   │   │       ├── CSDN-138259154-04.png
│   │   │       ├── CSDN-138259154-05.png
│   │   │       ├── CSDN-138259154-06.png
│   │   │       ├── CSDN-138259154-07.png
│   │   │       └── CSDN-138259154-08.png
│   │   ├── ReWOO/
│   │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │   │   ├── 01-技术文档/
│   │   │   │   ├── ReWOO原始论文索引.md
│   │   │   │   ├── ReWOO技术术语表.md
│   │   │   │   └── ReWOO框架解析-CSDN.md
│   │   │   ├── 02-原理解析/
│   │   │   │   ├── 001 一次规划与步骤解析.ipynb
│   │   │   │   ├── 002 证据变量与引用替换.ipynb
│   │   │   │   ├── 003 工作节点与进度路由.ipynb
│   │   │   │   └── 004 求解器与证据核验.ipynb
│   │   │   ├── 03-独立实现/
│   │   │   │   └── 001 原生Python实现ReWOO.ipynb
│   │   │   └── images/
│   │   │       ├── CSDN-138259507-01.png
│   │   │       ├── CSDN-138259507-02.png
│   │   │       ├── CSDN-138259507-03.png
│   │   │       ├── CSDN-138259507-04.png
│   │   │       ├── CSDN-138259507-05.png
│   │   │       ├── CSDN-138259507-06.png
│   │   │       ├── CSDN-138259507-07.png
│   │   │       └── CSDN-138259507-08.png
│   │   ├── Self-Discover/
│   │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │   │   ├── 01-技术文档/
│   │   │   │   ├── Self-Discover原始论文索引.md
│   │   │   │   └── Self-Discover技术术语表.md
│   │   │   ├── 02-原理解析/
│   │   │   │   ├── 001 通用模块的选择与适配.ipynb
│   │   │   │   ├── 002 任务结构的生成与执行.ipynb
│   │   │   │   └── 003 四阶段状态传递.ipynb
│   │   │   └── 03-独立实现/
│   │   │       └── 001 原生Python实现Self-Discover.ipynb
│   │   └── ToT/
│   │       ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       ├── 01-技术文档/
│   │       │   ├── ToT原始论文索引.md
│   │       │   └── ToT技术术语表.md
│   │       ├── 02-原理解析/
│   │       │   ├── 001 候选表达式与逆波兰记法.ipynb
│   │       │   ├── 002 数字约束与评分排序.ipynb
│   │       │   └── 003 逐层扩展与搜索边界.ipynb
│   │       └── 03-独立实现/
│   │           └── 001 原生Python实现ToT.ipynb
│   ├── 08-ReAct/
│   │   └── ReAct/
│   │       ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       ├── 01-技术文档/
│   │       │   ├── LangChain中ReAct的实现原理浅析-CSDN.md
│   │       │   ├── ReAct原始论文索引.md
│   │       │   ├── ReAct技术术语表.md
│   │       │   └── ReAct论文解析-CSDN.md
│   │       ├── 02-原理解析/
│   │       │   ├── 001 消息状态与增量合并.ipynb
│   │       │   ├── 002 工具绑定与调用请求.ipynb
│   │       │   ├── 003 多工具执行与消息配对.ipynb
│   │       │   └── 004 条件路由与循环终止.ipynb
│   │       ├── 03-独立实现/
│   │       │   └── 001 原生Python实现ReAct.ipynb
│   │       └── images/
│   │           ├── CSDN-138197137-01.png
│   │           ├── CSDN-138197137-02.png
│   │           ├── CSDN-138197137-03.png
│   │           ├── CSDN-138197137-04.png
│   │           ├── CSDN-138197137-05.png
│   │           ├── CSDN-138197137-06.png
│   │           ├── CSDN-138197137-07.png
│   │           ├── CSDN-138197137-08.png
│   │           ├── CSDN-138197137-09.png
│   │           ├── CSDN-138197137-10.png
│   │           ├── CSDN-138197137-11.png
│   │           ├── CSDN-138197137-12.png
│   │           ├── CSDN-138197137-13.png
│   │           ├── CSDN-138197137-14.png
│   │           ├── CSDN-138197137-15.png
│   │           ├── CSDN-138197137-16.png
│   │           ├── CSDN-138259590-01.png
│   │           ├── CSDN-138259590-02.png
│   │           ├── CSDN-138259590-03.png
│   │           ├── CSDN-138259590-04.png
│   │           ├── CSDN-138259590-05.png
│   │           ├── CSDN-138259590-06.png
│   │           ├── CSDN-138259590-07.png
│   │           ├── CSDN-138259590-08.png
│   │           └── CSDN-138259590-09.png
│   ├── 09-Reflection/
│   │   ├── Reflection/
│   │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │   │   ├── 01-技术文档/
│   │   │   │   ├── Reflection原始论文索引.md
│   │   │   │   └── Reflection技术术语表.md
│   │   │   ├── 02-原理解析/
│   │   │   │   ├── 001 同一模型的两个角色.ipynb
│   │   │   │   ├── 002 批评者视角与消息转换.ipynb
│   │   │   │   ├── 003 反馈驱动的逐轮修订.ipynb
│   │   │   │   └── 004 迭代边界与会话隔离.ipynb
│   │   │   └── 03-独立实现/
│   │   │       └── 001 原生Python实现Reflection.ipynb
│   │   └── Reflexion/
│   │       ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       ├── 01-技术文档/
│   │       │   ├── Reflection框架解析-CSDN.md
│   │       │   ├── Reflexion原始论文索引.md
│   │       │   └── Reflexion技术术语表.md
│   │       ├── 02-原理解析/
│   │       │   ├── 001 结构化初稿与自我批评.ipynb
│   │       │   ├── 002 校验失败与有限重试.ipynb
│   │       │   ├── 003 批量检索与引用核验.ipynb
│   │       │   └── 004 修订循环与实际计数.ipynb
│   │       ├── 03-独立实现/
│   │       │   └── 001 原生Python实现Reflexion.ipynb
│   │       └── images/
│   │           ├── CSDN-138392568-01.png
│   │           ├── CSDN-138392568-02.png
│   │           ├── CSDN-138392568-03.png
│   │           ├── CSDN-138392568-04.png
│   │           ├── CSDN-138392568-05.png
│   │           ├── CSDN-138392568-06.png
│   │           ├── CSDN-138392568-07.png
│   │           └── CSDN-138392568-08.png
│   ├── 10-Multi-Agent/ *
│   ├── 11-MCP/ *
│   ├── 12-A2A/ *
│   ├── 13-Context-Engineering/ *
│   └── 14-Agent-Evaluation/ *
├── 04-源码解析/
│   ├── 框架源码/ *
│   │   ├── LangChain/
│   │   ├── LangGraph/
│   │   └── CrewAI/
│   ├── 开源项目/ *
│   │   ├── AutoGPT/
│   │   ├── OpenManus/
│   │   └── Generative-Agents/
│   └── 论文复现/
│       ├── Adaptive-RAG/
│       │   └── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│       ├── Agentic-RAG/
│       │   └── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│       ├── CRAG/
│       │   └── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│       ├── LATS/
│       │   └── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│       ├── LLMCompiler/
│       │   └── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│       ├── Plan-and-Execute/
│       │   └── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│       ├── ReAct/
│       │   └── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│       ├── Reflection/
│       │   └── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│       ├── Reflexion/
│       │   └── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│       ├── ReWOO/
│       │   └── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│       ├── Self-Discover/
│       │   └── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│       ├── Self-RAG/
│       │   └── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│       ├── TNT-LLM/
│       │   └── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│       └── ToT/
│           └── README.md · README.zh-CN.md · README.ja.md · README.fr.md
├── 05-对比实验/
│   ├── 框架对比/ *
│   ├── 大模型对比/ *
│   ├── Agent架构对比/ *
│   ├── RAG方案对比/ *
│   ├── Memory方案对比/ *
│   └── 性能与成本对比/ *
├── 06-项目实战/
│   ├── 智能客服/ *
│   ├── NL2SQL/ *
│   ├── 知识库问答/ *
│   ├── 多智能体协作/ *
│   └── Deep-Research/ *
├── 07-个人实验/
└── 08-公共资源/
    ├── 数据集/ *
    ├── 测试数据/ *
    ├── 图片/ *
    └── Notebook模板/
        └── 000 代码解析与验证模板.ipynb
```

</details>

### 今後の学習に使う 4 つの構成例

以下はすべて将来の構成例です。フレームワーク、論文、課題に合わせて調整します。完了済みの項目には含めません。

<details>
<summary>フレームワーク、技術、ソース調査、比較実験の例を表示</summary>

```text
02-框架学习/LangGraph/
├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
├── requirements.txt
├── 01-基础入门/
│   ├── 001 第一个LangGraph应用.ipynb
│   ├── 002 State状态定义与传递.ipynb
│   ├── 003 Node节点定义与执行.ipynb
│   ├── 004 Edge边与条件分支.ipynb
│   └── 005 Graph编译与运行.ipynb
├── 02-工具调用/
├── 03-状态管理/
├── 04-记忆与持久化/
├── 05-循环与终止条件/
├── 06-多智能体协作/
├── 07-人机协作/
├── 08-流式输出/
├── 09-异常处理/
└── 10-综合案例/

03-核心技术/03-Function-Calling/
├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
├── 001 Function Calling基本原理.ipynb
├── 002 Python函数与参数定义.ipynb
├── 003 JSON Schema参数描述.ipynb
├── 004 模型如何选择函数.ipynb
├── 005 模型如何生成函数参数.ipynb
├── 006 Python如何执行函数.ipynb
├── 007 函数执行结果如何返回模型.ipynb
├── 008 多轮函数调用实现.ipynb
├── 009 并行函数调用实现.ipynb
├── 010 函数调用异常处理.ipynb
└── 011 完整实现与验证.ipynb

04-源码解析/开源项目/AutoGPT/
├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
├── 001 项目整体架构解析.ipynb
├── 002 Agent实例化过程.ipynb
├── 003 run方法执行流程.ipynb
├── 004 Prompt构建过程.ipynb
├── 005 大模型调用过程.ipynb
├── 006 模型输出解析过程.ipynb
├── 007 Command命令执行过程.ipynb
├── 008 Memory读写过程.ipynb
├── 009 Agent循环控制机制.ipynb
└── 010 finish停止条件解析.ipynb

05-对比实验/框架对比/001-多智能体任务委派/
├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
├── 实验方案.md
├── 测试数据.json
├── 001 原生Python实现.ipynb
├── 002 LangChain实现.ipynb
├── 003 LangGraph实现.ipynb
├── 004 CrewAI实现.ipynb
├── 005 AutoGen实现.ipynb
├── 006 OpenAI Agents SDK实现.ipynb
├── 007 实验结果分析.ipynb
└── 实验报告.md
```

</details>

## 学習ガイドライン

### 分類と命名

- 講座は「配信元 / 著者-講座名 / 2 桁の章番号-テーマ / P と 3 桁のパート番号-題名」の順で整理します。Bilibili のパート番号をキーにします。フレームワークは名前別、比較実験は課題別にまとめます。
- `001 テーマ.ipynb` の形式で、完全な例、コードの解説、比較、検証の順に並べます。`000` はテンプレート用です。専用データと画像は `data/` と `images/`、共通資料は `08-公共资源/` に保存します。
- 学習用コードは実行可能な `.ipynb` に置きます。`.py` は独立したアプリの起動処理、共有モジュール、必要な自動テストに使います。解説とコメントは中国語、技術用語、変数名、関数名は英語を使います。
- プロジェクト、講座、各回に英語、中国語、日本語、フランス語の README を用意します。既定は英語です。構成、進捗、依存関係、相対リンクを全言語で更新します。

### 一つの疑問をノートブックで解き明かす

1. **背景と目的**　具体的な問題、利用場面、前提知識、成功条件を示し、実行前に結果を予想してもらいます。
2. **出典と区分**　動画の時刻、文書、論文、ソースへのリンクを明記します。確認済みの原コード、独自の再現、追加実験を区別し、モデルが実サービスか模擬応答かを記録します。
3. **原理と流れ**　入力、モデルの判断、ツールの実行、戻り値、停止条件を図示します。モデル、Python、フレームワークの役割を説明します。
4. **環境と完全な例**　カーネル、Python、主要パッケージのバージョン、必要なデータと設定を書きます。実行できる例を示し、共有ノートは明示的に読み込みます。
5. **コードの解説**　1 セルにつき一つの疑問を扱います。主な構文、呼び出し元、引数、戻り値、設計理由を説明し、中間値、型、メッセージの順序を表示します。
6. **出力と解釈**　実際の出力を保存し、結果が生じた理由と予想との差を説明します。秘密情報、個人情報、無関係なログは除きます。
7. **ソース調査**　リポジトリ、版またはコミット、ファイル名、行番号を記録します。呼び出し元と呼び出し先、実際の引数を示し、根拠のある事実と推測を区別します。
8. **比較と例外**　条件を一つずつ変え、正常系、境界値、異常系を試します。原因と対処法を説明し、回答と実行順序をアサーションで確認します。
9. **まとめと演習**　適用範囲、未検証の点、関連リンクをまとめます。書き換えて試す課題を残し、カーネルを再起動して全セルの出力を確認します。

### 比較実験と報告

課題、期待する出力、合格条件を先に決めます。モデルとバージョン、入力、ツールの機能、予算を可能な限りそろえ、違いと試行回数を記録します。実装手順、複雑さ、実行経路、モデル呼び出し回数、入出力トークン、所要時間、費用、正確性、安定性、保守性を比較します。実測、推定、未計測を明記します。オフラインの呼び出し回数から実サービスの費用は算出できません。

## Python と Jupyter の環境

この PC ではプロジェクト専用のカーネルを設定済みです。起動スクリプトはプロジェクト内の JupyterLab を優先し、既存の AI-Agent-Study 環境も利用できます。別の PC で新規に構築するときだけ、プロジェクト直下で次の PowerShell コマンドを実行します。

```powershell
py -3.12 -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt "jupyterlab==4.5.7"
.\.venv\Scripts\python.exe -m ipykernel install --prefix "$PWD\.venv" --name ai-agent-course-lab --display-name "AI Agent Course Lab (Python 3.12)"
& '.\打开 JupyterLab.cmd'
```

原則として既定のカーネルを使います。依存関係の衝突、過去の版、独立アプリには別の `.venv-テーマ/` を作り、依存関係を記録し、固有のカーネル名を設定します。必要なフレームワークだけを導入します。P008 はオフラインです。`.env.example` は空のままにし、認証情報は除外済みの `.env` にのみ保存します。セル出力には残さないでください。
