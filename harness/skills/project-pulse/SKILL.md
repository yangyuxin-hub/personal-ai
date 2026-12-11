---
name: project-pulse
description: 双机 T3 Code 并行项目总览与会话整理 Skill。支持两种模式：① 自动巡检本机与在线已链接机器（如 BC-yangyuxin）活跃会话及核心工作区变动，刷新带跳转链接的折叠总览（D:\PersonalAI\data\DASHBOARD.md）；② 当用户要求“整理 T3 会话 / 清理侧边栏 / 归档支线”时，先输出 3 档分类清单，经确认后双机批量执行置顶、归档与补齐 Emoji 前缀，并同步刷新 DASHBOARD.md。
---

# project-pulse｜双机并行项目总览与 T3 会话整理

根据触发意图选择对应模式执行：
- **模式 A（自动巡检 / 刷新总览）**：由每日定时任务触发，或用户说“生成今日项目雷达 / 刷新 DASHBOARD / 看下并行项目进展”。**只读扫描，严禁擅自归档或修改会话状态。**
- **模式 B（交互式整理 T3 会话）**：用户说“整理 T3 会话 / 清理侧边栏 / 归档支线 / 置顶主线”。**先出清单，经用户确认后再批量执行。**

---

## 1. 自动采集（两模式共用）
1. 调用 `t3_environment_links` 获取当前在线的已链接机器（如 `BC-yangyuxin`），并用 `t3_environment_read` 确认本机显示名称。
2. 拉取**本机**与**所有在线已链接机器**的活跃会话（获取标题、`link`、`updatedAt`、`pinned`、`projectId`、`status`；统计业务会话时排除本定时任务会话本身）：
   - **本机**：直接调用 `t3_thread_list(allProjects: true, includeSubagents: false, settled: false, limit: 50)`。
   - **在线已链接远端机器（带 `environmentId`）**：**禁止在 Antigravity / Gemini 通道直接通过 `call_mcp_tool` 调 `t3_thread_list(environmentId: ...)`**（该调用会触发 `HTTP 400 INVALID_ARGUMENT`）；一律改为通过终端运行辅助脚本拉取：
     ```powershell
     powershell -ExecutionPolicy Bypass -File D:\PersonalAI\harness\skills\project-pulse\fetch-remote-threads.ps1 -EnvironmentId <environmentId>
     ```
3. （模式 A 必做，模式 B 按需）检查本地核心工作区近期状态：
   - `D:\PersonalAI\data\NOW.md`
   - `D:\MediaStudio\02_作品\*\publish.json`
   - `D:\MediaStudio-App`（检查最近修改文件或 git status）
   - `D:\点云工作区\论文`（最近 7 天修改文件）

---

## 2. 模式 A：刷新 `D:\PersonalAI\data\DASHBOARD.md`

### 2.1 按并行项目组聚类（默认折叠）
将所有活跃会话与工作区进展归入以下 4 个项目组（空组可省略，仅最核心的主推组默认 `open`，其余默认折叠）：
- **✍️ 社媒创作与开源产品**
- **🎓 博士论文与作图**
- **🔧 焊前与点云工程**
- **🧠 个人 AI 与效率基础设施**

### 2.2 写入规范
- 顶部写清楚刷新时间、扫描机器与活跃线程数、自动刷新周期，以及顶层记忆入口（`NOW.md` / `AGENTS.md`）。
- 每个项目组使用 `<details>` 折叠块，每条只写 **1 行**：
  `状态图标 | 原样 t3-thread:// link | 所在机器 | 最近更新 | 一句话要点`
- 关联本地目录/核心文档附 `file:///` 可点击链接。
- **底部停滞与清理提醒**：
  - `⚠️ 超过 14 天未动（建议核实或归档）`：列出超过 14 天未更新的活跃会话或 `NOW.md` 事项。
  - 若发现明显的一次性日常杂问、已完成配置/支线会话，或新开长期主线未 `pin` 置顶，顺手标注建议动作，但**绝不自动执行归档/取消置顶**。
- **回复与待决策直报**：
  - 常规进展控制在 **3~5 行**极简摘要，并附上 [DASHBOARD.md](file:///D:/PersonalAI/data/DASHBOARD.md) 链接。
  - **凡涉及需要用户拍板的事项**（如：建议归档的杂项/支线、超 14 天停滞项去留、新主线是否 `pin` 置顶、作品待发布/项目阻塞等），**不要只藏在文件里**，必须在回复末尾直接列出「**需你确认**」并附推荐动作（带原样 `t3-thread://` 链接），方便用户一句回复即可批量执行；无待决策项时则省略该区块。

---

## 3. 模式 B：交互式整理双机 T3 会话

### 3.1 第一步：输出 3 档整理清单（先确认，不动手）
扫描双机所有活跃会话后，用原样 `t3-thread://` 链接列出清单，并标明所在机器：
1. **建议立刻归档（一次性 / 已完结杂项）**：日常咨询、已完成环境配置、事务性任务、素材/Skill 已沉淀完结的单点调研。
2. **阶段性支线（待用户确认是否收口）**：依附于主线的作图、润色、单点排错或专题调研会话。
3. **保留并 `pin` 置顶的核心主线**：长期推进的主线（建议常驻 3~5 条，固定在侧边栏顶部）。
4. **顺手规范化**：若发现活跃会话标题缺少彩色 Emoji 前缀（`🎓 论文 / 🎨 作图 / 🔧 工程 / 🧊 点云 / ✍️ 新媒体 / 🤖 AI协作 / 🧠 思考 / 📊 分析`），一并列出建议补齐的新标题。

> **红线**：未获得用户明确确认前，严禁调用 `t3_thread_organize(archive / settle / unpin)`。

### 3.2 第二步：确认后批量执行 + 同步总览
1. 按用户确认的范围，双机并行调用：
   - `t3_thread_organize(action: 'pin')` 置顶核心主线；
   - `t3_thread_organize(action: 'archive')` 归档已确认清理的会话（保留历史可搜，清空侧边栏）；
   - `t3_thread_update(action: 'rename')` 补齐缺失的 Emoji 前缀。
2. 批量操作完成后，**立刻按模式 A 规范同步刷新 `D:\PersonalAI\data\DASHBOARD.md`**，确保看板与 T3 侧边栏一致。
3. 向用户简明汇报：新增置顶条数、归档条数、当前双机常驻主线清单（均附原样 `t3-thread://` 链接）。
