# LATS · Tutoriel officiel LangGraph

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ Accueil du projet](../../../../../README.fr.md) · [Recherche et planification](../../../../../03-核心技术/07-Planning/LATS/README.fr.md) · [Article scientifique et implémentation](../../../../../04-源码解析/论文复现/LATS/README.fr.md)

LATS explore plusieurs réponses à une question. Le modèle propose une action. Un outil fournit une observation et le score remonte aux nœuds parents. Le graphe décide ensuite de poursuivre le développement de l’arbre ou de s’arrêter.

**[Lire le texte anglais et sa traduction chinoise en parallèle](LATS中英对照.html)**

Consultez d’abord 001 et 002 sans les exécuter. Ils contiennent des mises à jour de dépendances, la saisie de clés et des appels en ligne potentiellement payants. Le lecteur HTML fonctionne hors ligne et n’exécute aucun code Python.

| Notebook | Points à observer |
| --- | --- |
| [001 Original officiel](001%20LATS官方原版.ipynb) | Fichier du commit indiqué avec deux illustrations intégrées, un graphe et sept groupes de sorties enregistrées. |
| [002 Traduction chinoise](002%20LATS官方教程中文版.ipynb) | Traduction des 15 cellules de texte. Les 19 cellules de code, numéros et sorties sont conservés. Les commentaires, prompts, figures, le tableau des oiseaux et tous les coups d’échecs sont annotés en chinois. |
| [003 Lecture du code pas à pas](003%20LATS代码逐段精讲.ipynb) | Suivez la sélection, les scores, les outils et la réponse finale grâce aux numéros de cellule et de ligne. |
| [004 Vérification hors ligne avec LangGraph](004%20LATS执行流程验证.ipynb) | Exécutez le graphe avec des candidats prédéfinis, des outils locaux et des règles déterministes pour vérifier les transitions. |

## Suivre l’arbre de recherche

Lancez JupyterLab à la racine du projet. Choisissez **AI Agent Course Lab (Python 3.12)**, ouvrez 003 ou 004, redémarrez le noyau et exécutez toutes les cellules. Gardez 001 intact pour la vérification effectuée par 003. Aucune clé n’est nécessaire pour ces deux expériences.

Pour la question sur la durée, avec cinq candidats, deux expansions donnent 11 nœuds et la réponse **55:50**. Si la racine suffit, il n’y a aucune expansion. Une recherche infructueuse peut se terminer à hauteur 6. Vérifiez donc qu’une feuille résout la tâche.

## Références

[Notebook source](https://github.com/langchain-ai/langgraph/blob/23961cff61a42b52525f3b20b4094d8d2fba1744/docs/docs/tutorials/lats/lats.ipynb) · [Sources et versions](来源与版本说明.md) · [Dépendances locales](requirements.txt) · [MIT · LangChain, Inc.](LICENSE)

[Article CSDN en chinois](../../../../../03-核心技术/07-Planning/LATS/01-技术文档/LATS框架解析-CSDN.md) · [Glossaire](../../../../../03-核心技术/07-Planning/LATS/01-技术文档/LATS技术术语表.md) · [Références de l’article scientifique](../../../../../03-核心技术/07-Planning/LATS/01-技术文档/LATS原始论文索引.md)

Les résultats des exercices sont distincts des sorties d’origine. L’article CSDN conserve ses propres mentions d’auteur et de licence.
