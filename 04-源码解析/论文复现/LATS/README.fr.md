# LATS · Article scientifique et implémentation

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ Accueil du projet](../../../README.fr.md) · [Tutoriel officiel LangGraph](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LATS/README.fr.md) · [Recherche et planification](../../../03-核心技术/07-Planning/LATS/README.fr.md)

**[Language Agent Tree Search Unifies Reasoning, Acting, and Planning in Language Models](https://proceedings.mlr.press/v235/zhou24r.html)**

Suivez une trajectoire entre l’article et le code. Les opérations de sélection, d’expansion, d’évaluation, de simulation, de rétropropagation et de réflexion se répartissent entre deux nœuds du graphe. L’état conserve l’arbre de recherche.

Ce dossier relie l’article au tutoriel et aux essais locaux. Les évaluations de l’article n’ont pas été reproduites. Les premières prépublications et les actes du congrès indiquent des scores HumanEval différents. Consultez le tableau des versions avant de les citer.

[Références de l’article scientifique](../../../03-核心技术/07-Planning/LATS/01-技术文档/LATS原始论文索引.md) · [arXiv v3](https://arxiv.org/abs/2310.04406v3) · [GitHub · andyz245](https://github.com/andyz245/LanguageAgentTreeSearch)

## Suivre l’arbre de recherche

- **C07**　Sélection, évaluation et rétropropagation
- **C15–C20**　Génération initiale, outils et réflexion
- **C22–C27**　Développement d’une branche et arrêt
- **C30–C33**　Exemples d’origine et choix de la réponse

[Lecture du code pas à pas](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LATS/003%20LATS代码逐段精讲.ipynb) · [Vérification hors ligne avec LangGraph](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LATS/004%20LATS执行流程验证.ipynb) · [Implémentation complète en Python standard](../../../03-核心技术/07-Planning/LATS/03-独立实现/001%20原生Python实现LATS.ipynb)

Pour la question sur la durée, avec cinq candidats, deux expansions donnent 11 nœuds et la réponse **55:50**. Si la racine suffit, il n’y a aucune expansion. Une recherche infructueuse peut se terminer à hauteur 6. Vérifiez donc qu’une feuille résout la tâche.
