# LATS · Recherche et planification

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ Accueil du projet](../../../README.fr.md) · [Tutoriel officiel LangGraph](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LATS/README.fr.md) · [Article scientifique et implémentation](../../../04-源码解析/论文复现/LATS/README.fr.md)

Quelle vidéo est la plus longue, P8 ou P9 ? De combien ? Les neuf exercices en chinois et la version autonome en Python utilisent des données fixes et une évaluation locale. Chaque notebook fonctionne seul avec la bibliothèque standard. Prévoyez les résultats avant l’exécution.

[Article CSDN en chinois](01-技术文档/LATS框架解析-CSDN.md) · [Glossaire](01-技术文档/LATS技术术语表.md) · [Références de l’article scientifique](01-技术文档/LATS原始论文索引.md)

## Suivre l’arbre de recherche

- [001 Arbre et nœuds](02-原理解析/001%20树结构与节点定义.ipynb)
- [002 Recherche arborescente de Monte-Carlo](02-原理解析/002%20蒙特卡洛树搜索原理.ipynb)
- [003 Sélection d’un nœud avec UCT](02-原理解析/003%20节点选择机制.ipynb)
- [004 Génération de candidats](02-原理解析/004%20候选节点生成机制.ipynb)
- [005 Actions et exécution des outils](02-原理解析/005%20Agent行动与工具执行.ipynb)
- [006 Réflexion et évaluation](02-原理解析/006%20反思与评分机制.ipynb)
- [007 Rétropropagation des récompenses](02-原理解析/007%20奖励反向传播机制.ipynb)
- [008 Conditions d’arrêt](02-原理解析/008%20搜索终止条件.ipynb)
- [009 Choix de la meilleure solution](02-原理解析/009%20最优结果选择机制.ipynb)

**[Implémentation complète en Python standard](03-独立实现/001%20原生Python实现LATS.ipynb)**

Les durées sont de 3 350 et 1 756 secondes. P8 dépasse P9 de **26 min 34 s**. L’arbre de cinq nœuds illustre la décision avec des observations fixes. Les performances d’un modèle en ligne ne sont pas mesurées.

[Lire le texte anglais et sa traduction chinoise en parallèle](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LATS/LATS中英对照.html) · [Lecture du code pas à pas](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LATS/003%20LATS代码逐段精讲.ipynb) · [Vérification hors ligne avec LangGraph](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LATS/004%20LATS执行流程验证.ipynb)

Les résultats des exercices sont distincts des sorties d’origine. L’article CSDN conserve ses propres mentions d’auteur et de licence.
