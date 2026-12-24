# LangGraph · LLMCompiler

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ Projet](../../../../../README.fr.md) · [Sommaire](../../README.fr.md) · [Lecture hors ligne](../../index.html)

**Ordonnancer les tâches indépendantes et replanifier avec LLMCompiler**

**[Lecture bilingue](LLMCompiler中英对照.html)** · [Principes et implémentation](../../../../../03-核心技术/07-Planning/LLMCompiler/README.fr.md) · [Recherche et code](../../../../../04-源码解析/论文复现/LLMCompiler/README.fr.md)

Dans JupyterLab, sélectionnez **AI Agent Course Lab (Python 3.12)**. Exécutez 003 puis 004 dans des noyaux neufs, sans clé. Conservez le nom et le contenu de 001.

| Fichier | Vérification |
| --- | --- |
| [001 Original](001%20LLMCompiler官方原版.ipynb) | Fichier du commit retenu. 16 cellules de texte, 24 cellules de code et 12 sorties enregistrées. |
| [002 Traduction chinoise](002%20LLMCompiler官方教程中文版.ipynb) | Texte traduit dans l’ordre d’origine. Dépliez les commentaires, consignes, figures et résultats. |
| [003 Lecture du code](003%20LLMCompiler代码逐段精讲.ipynb) | Vérifiez le SHA-256 de 001 et suivez le code dans 6 cellules. |
| [004 Tests d’exécution](004%20LLMCompiler执行流程验证.ipynb) | Testez le graphe avec LangGraph et des entrées fixes dans 8 cellules. |

Avant d’exécuter 001 et 002, contrôlez les installations, accès réseau, écritures et frais d’API. Dans 003 et 004, les résultats locaux sont distincts et les services externes et réponses du modèle sont simulés par des exemples fixes.

[GitHub · 23961cff](https://github.com/langchain-ai/langgraph/blob/23961cff61a42b52525f3b20b4094d8d2fba1744/docs/docs/tutorials/llm-compiler/LLMCompiler.ipynb) · [Provenance](来源与版本说明.md) · [Dépendances locales](requirements.txt) · [MIT · LangChain, Inc.](LICENSE)

- [math_tools.py](math_tools.py)
- [output_parser.py](output_parser.py)
