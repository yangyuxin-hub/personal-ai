---
name: project-pulse
description: 每日/按需闭环巡检：先拉取 PersonalAI 远端最新改动，再自动扫描本机与已链接机器（如 BC-yangyuxin）的 T3 Code 活跃会话及核心工作区变动，按并行项目组更新带跳转链接的折叠总览（D:\PersonalAI\data\DASHBOARD.md），自查脱敏后自动同步推送到 GitHub。
---

# project-pulse｜双机并行项目组自动总览与每日同步

当你被要求“整理并行项目总览 / 生成今日项目雷达 / 刷新 DASHBOARD”或由每日定时任务触发时，严格按以下 4 步闭环执行：

## 0. 先拉取远端最新状态（防双机漂移）
- 在 `D:\PersonalAI` 执行 `git pull --rebase`（若本地有未提交改动或遇到冲突，记录差异并提示用户，禁止强行覆盖）。

## 1. 自动采集（无需用户手动输入）
1. 调用 `t3_environment_links` 获取当前在线的已链接机器（例如 `BC-yangyuxin`）。
2. 调用 `t3_thread_list(allProjects: true, includeSubagents: false, settled: false, limit: 50)` 分别拉取**本机**与**已链接在线机器**的活跃会话（拿到标题、`link`、`updatedAt`、`pinned`、`projectId`）。
3. 检查本地核心工作区的近期状态：
   - `D:\PersonalAI\data\NOW.md`
   - `D:\MediaStudio\02_作品\*\publish.json`
   - `D:\MediaStudio-App`（若存在，检查最近修改/git status）
   - `D:\点云工作区\论文`（最近 7 天修改文件）

## 2. 按并行项目组聚类（默认折叠，不全部展开）
将所有活跃会话与工作区进展自动归入以下 4 个项目组（空组可省略）：
- **🎓 博士论文与作图**
- **🔧 焊前与点云工程**
- **✍️ 社媒创作与开源产品**
- **🧠 个人 AI 与效率基础设施**

## 3. 输出规范（写入 `D:\PersonalAI\data\DASHBOARD.md`）
- 顶部写清楚生成时间、扫描机器列表与总活跃线程数。
- 每个项目组使用 HTML `<details>` 折叠块（仅最核心的置顶主线可默认 `open`，其余默认折叠）：
  - 每条只写 **1 行**：`状态图标 | 原样 t3-thread:// link | 所在机器 | 最近更新 | 一句话要点`
  - 关联本地目录/核心文档附 `file:///` 可点击链接。
- **14 天停滞预警**：凡超过 14 天未更新的活跃项或 `NOW.md` 事项，单独列出在底部 `⚠️ 超过 14 天未动（建议核实或归档）` 区块。

## 4. 自动脱敏检查与 GitHub 同步
- 检查 `git status`，确认无公司敏感信息、密钥或大体积媒体文件混入；
- 运行 `powershell -ExecutionPolicy Bypass -File D:\PersonalAI\harness\sync-harness.ps1 -Action sync -Message "chore(pulse): daily project dashboard & sync"` 推送到 `origin/main`；
- 最后只向用户汇报 3~5 行极简摘要，并附上 [DASHBOARD.md](file:///D:/PersonalAI/data/DASHBOARD.md) 链接。
