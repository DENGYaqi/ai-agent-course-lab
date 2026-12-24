# AI大模型码农 · AI エージェント開発入門

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[← プロジェクトのトップ](../../../README.ja.md)　·　[動画](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=1)　·　[講座一覧 CSV](课程目录.csv)

AI大模型码农 による Bilibili 講座の 94 パートについて、原題、秒数、リンクを確認しました。P001 は学習ロードマップなので、P008 が第 07 講です。

P008 の委任に関する 8 冊を作成済みです。他のパートは一覧への登録のみです。

## P008 · エージェント開発の代表的なパターン

[P008 · エージェント開発の代表的なパターン](02-Agent方法论/P008-Agent开发典型范式/README.ja.md)　·　[動画 · 44:00](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=8&t=2640)　·　[学習ノートと検証記録](02-Agent方法论/P008-Agent开发典型范式/学习笔记.md)

動画の 44:00 頃に Agent Supervisor が登場します。講座一覧を使い、独自のコードで委任の仕組みを再現しました。モデルは規則に従って応答し、LangChain が担当エージェントとローカルツールを実際に動かします。キーは不要です。

プロジェクト直下の `打开 JupyterLab.cmd` をダブルクリックし、カーネル **AI Agent Course Lab (Python 3.12)** を選びます。`Shift + Enter` でセルを順に実行します。最後にカーネルを再起動して全セルを実行し、前回の状態に依存していないか確認します。終了時は起動したコンソールで `Ctrl+C` を押し、案内に従ってください。

001 の `P8 时长` を実行する前に、誰がデータを読むか予想しましょう。005 のコールバックで答えを確認できます。停止条件だけ調べたい場合は 006 から始められます。002〜008 は `%run` で 001 を自動的に読み込むので、8 ファイルを同じフォルダーに置いてください。

| ノートブック | 学習する問い |
| --- | --- |
| [001 Agent Supervisor の完全な例](02-Agent方法论/P008-Agent开发典型范式/001%20Agent%20Supervisor完整示例.ipynb) | 同じ動画の題名と再生時間を誰が調べるか。 |
| [002 ツールの定義と実行](02-Agent方法论/P008-Agent开发典型范式/002%20工具函数定义与调用解析.ipynb) | 3350 秒をどうやって 55:50 に変えるか。 |
| [003 モデルへのツール登録](02-Agent方法论/P008-Agent开发典型范式/003%20模型与工具绑定机制解析.ipynb) | 誰がツールを要求し、誰が実行するか。 |
| [004 単一エージェントの実行](02-Agent方法论/P008-Agent开发典型范式/004%20单个Agent执行流程解析.ipynb) | 1 回の実行で生じる 4 件のメッセージをどう読むか。 |
| [005 複数エージェント間の委任](02-Agent方法论/P008-Agent开发典型范式/005%20多Agent委派机制解析.ipynb) | 外側の履歴に担当者の内部処理が出ないのはなぜか。 |
| [006 ループと停止条件](02-Agent方法论/P008-Agent开发典型范式/006%20Agent循环与停止条件解析.ipynb) | ツール要求が空の場合と実行上限に達した場合はどう違うか。 |
| [007 呼び出し方法の比較](02-Agent方法论/P008-Agent开发典型范式/007%20不同调用方式对照实验.ipynb) | 同じ答えを得るために何回モデルを呼ぶか。 |
| [008 例外と回帰テスト](02-Agent方法论/P008-Agent开发典型范式/008%20异常情况与验证实验.ipynb) | 答えが正しくても呼び出し順の誤りをどう検出するか。 |

## 学習マップと進捗

| パート | 原題の区分 | テーマ |
| --- | --- | --- |
| [P001](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=1) | Agent开发零基础学习路线 | ロードマップ |
| [P002–P006](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=2) | 入门筑基 | 基礎 |
| [P007–P010](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=7) | Agent方法论 | エージェント開発の方法論 |
| [P011–P013](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=11) | Agent进阶篇 | 応用 |
| [P014–P016](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=14) | Agent项目篇 | プロジェクト設計 |
| [P017–P024](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=17) | RAG原理篇 | RAG の原理 |
| [P025–P028](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=25) | RAG进阶篇 | RAG 応用 |
| [P029–P032](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=29) | RAG实操篇 | RAG 実習 |
| [P033–P047](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=33) | 框架实战篇 | フレームワーク実習 |
| [P048–P054](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=48) | Prompt入门到精通 | プロンプト設計 |
| [P055–P066](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=55) | Transformer入门到精通 | Transformer |
| [P067–P079](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=67) | Codex入门到精通 | Codex |
| [P080–P094](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=80) | 项目实战篇 | プロジェクト実習 |

講座は「配信元 / 著者-講座名 / 2 桁の章番号-テーマ / P と 3 桁のパート番号-題名」の順で整理します。Bilibili のパート番号をキーにします。フレームワークは名前別、比較実験は課題別にまとめます。
