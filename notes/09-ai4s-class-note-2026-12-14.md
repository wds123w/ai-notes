---
layout: default
title: 课堂摘记：AI4S、MCP、Agent 与 RAG
description: 2026-12-14 课堂白板记录，以及 AI4S、MCP、Agent 与 RAG 的关系梳理。
section: notes
order: 10
permalink: /notes/09-ai4s-class-note-2026-12-14/
---

# 课堂摘记：AI4S、MCP、Agent 与 RAG

> 一句话理解：AI4S 是面向科学研究的应用目标；Agent 负责执行；MCP 连接工具与数据；RAG 补充可靠知识，最终沉淀为自己的可复用技能。

## 白板原记录

![2026-12-14 课堂白板](../assets/images/2026-12-14-ai-class-whiteboard.jpg)

1. **AI4S → 自己的技能**
2. **MCP / Agent / RAG ....**

白板提出了两个关键问题：AI4S 如何从概念转化为个人技能，以及 MCP、Agent、RAG 在其中分别承担什么角色。

## 概念速查

以下内容是课后的概念梳理，不视为老师的原话：

| 关键词 | 英文全称 | 含义 | 在系统中的角色 |
| --- | --- | --- | --- |
| **AI4S** | AI for Science | 用人工智能方法辅助科学研究 | 目标与应用场景 |
| **MCP** | Model Context Protocol | 模型连接外部工具和数据源的标准化接口 | 工具与数据连接层 |
| **Agent** | AI Agent | 能拆解任务、调用工具、检查结果并继续行动的系统 | 任务编排与执行层 |
| **RAG** | Retrieval-Augmented Generation | 检索相关资料后，再基于资料生成回答 | 外部知识供给层 |

## 四者如何串联

```text
科学研究任务
      ↓
Agent 拆解任务并规划步骤
      ↓
RAG 检索论文、文档和领域知识
MCP 连接数据库、搜索、计算等外部工具
      ↓
Agent 汇总结果并检查产出
      ↓
形成可复用的个人技能或工作流
```

可以把它们分成“目标、执行、连接、知识”四个层次：

- **AI4S** 说明要解决什么问题；
- **Agent** 决定怎样分解和推进任务；
- **MCP** 提供与外部工具、数据之间的接口；
- **RAG** 在生成回答前补充可引用的领域资料。

## 怎样沉淀成自己的技能

1. 选一个会反复出现的科研任务，明确输入、产出和验收标准。
2. 整理可靠资料并建立 RAG 知识库，减少模型凭记忆作答。
3. 找出必须调用的数据库、搜索引擎或计算工具，通过 MCP 等方式接入。
4. 用 Agent 编排“检索、分析、调用工具、检查结果”的步骤。
5. 记录失败案例和人工复核点，把流程整理成可重复执行的工作流或 Skill。

## 课下待补充

- 课堂中是否给出了 AI4S 的具体科研案例？
- MCP 是接入现成服务器，还是需要自己开发工具接口？
- Agent 与 RAG 在课堂示例中怎样分工？

延伸阅读：[提示词、RAG 与 Agent](05-prompt-rag-agent.md) · [AI 应用实操：Codex、API、提示词、GitHub 与 Skill](08-ai-applications.md) · 返回[学习地图](00-learning-map.md)
