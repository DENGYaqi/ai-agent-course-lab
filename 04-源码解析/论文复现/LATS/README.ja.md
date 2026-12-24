# LATS · 論文と実装の対応

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ プロジェクトのトップ](../../../README.ja.md) · [LangGraph 公式チュートリアル](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LATS/README.ja.md) · [探索と計画の原理](../../../03-核心技术/07-Planning/LATS/README.ja.md)

**[Language Agent Tree Search Unifies Reasoning, Acting, and Planning in Language Models](https://proceedings.mlr.press/v235/zhou24r.html)**

論文に登場する選択、展開、評価、シミュレーション、逆伝播、振り返りと実装を照合します。LangGraph では処理を二つの実行ノードにまとめ、探索木を状態に保持します。

論文と実装を対応付け、ローカルの検証例に案内します。論文のベンチマークは再現していません。初期版と会議版では HumanEval の数値が異なるため、引用前に版の対照表を確認してください。

[原論文の索引](../../../03-核心技术/07-Planning/LATS/01-技术文档/LATS原始论文索引.md) · [arXiv v3](https://arxiv.org/abs/2310.04406v3) · [GitHub · andyz245](https://github.com/andyz245/LanguageAgentTreeSearch)

## 探索木に沿ってコードを読む

- **C07**　選択、評価、報酬の逆伝播
- **C15–C20**　初期生成、ツール実行、振り返り
- **C22–C27**　展開と停止条件
- **C30–C33**　上流の実行記録と最終回答

[コードの詳しい解説](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LATS/003%20LATS代码逐段精讲.ipynb) · [LangGraph のオフライン検証](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LATS/004%20LATS执行流程验证.ipynb) · [標準 Python による実装](../../../03-核心技术/07-Planning/LATS/03-独立实现/001%20原生Python实现LATS.ipynb)

再生時間を問う実験で、候補数を 5 にすると 2 回の展開で 11 ノードとなり **55:50** を得ました。根で解けると展開を通りません。未解決でも高さ 6 で停止するため、解を持つ葉があるか確認します。
