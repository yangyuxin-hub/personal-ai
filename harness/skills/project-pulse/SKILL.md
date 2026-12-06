---
name: project-pulse
description: 每日夜间“睡眠记忆巩固”与按需巡检：先拉取 PersonalAI 远端更新，再扫描双机活跃会话与核心工作区，只提炼真正有价值的目标校准、关键判断与里程碑产物（过滤琐碎流水账），更新 DASHBOARD.md 与月度高信号复盘日志，自查脱敏后自动同步推送到 GitHub。
---

# project-pulse｜双机并行总览与高信号记忆巩固

当你被要求“刷新项目总览 / 提炼今日价值 / 跑一下 project-pulse”或由每日 `21:30` 定时任务触发时，严格按以下 SOP 执行。

> **主目录锁定纪律**：即使当前会话运行在临时 Git Worktree 中，所有文件读写与同步命令**一律使用 `D:\PersonalAI` 绝对路径**，严禁把结果遗留在临时 worktree 副本中。

## 0. 先拉取远端最新状态（防双机漂移）
- 在 `D:\PersonalAI` 执行 `git pull --rebase`；若遇冲突则停止并展示差异由用户确认，禁止强行覆盖。

## 1. 自动采集高信号源
1. 调用 `t3_environment_links` 获取在线已链接机器（如 `BC-yangyuxin`）。
2. 调用 `t3_thread_list(allProjects: true, includeSubagents: false, settled: false, limit: 50)` 拉取本机与在线机器的活跃会话。
3. **只深度读取当天有实质更新的核心主线会话**（用 `t3_thread_read` 读最近几轮核心结论），并快速扫一眼 `D:\MediaStudio`、`D:\MediaStudio-App`、`D:\点云工作区` 今天的里程碑级改动与未提交代码仓状态（不做代码仓自动 push，仅提醒）。

## 2. 高信噪比提炼原则（严禁流水账）
只提炼以下 **3 类真正有长期复利的内容**：
1. **🎯 目标与方向校准**：今天确立、修正或推翻了什么核心目标/产品定位/论文路线（若推翻旧判断，标明替代了哪天）。
2. **🧠 关键判断与原则**：真正影响未来决策的取舍、方法论、踩坑红线与模型/工具协作认知。
3. **📦 里程碑产物与未完焦点**：真正落地的可复用成果（文档/仓库/版本/实验结论）及下一步最核心的 1~3 个焦点。

**严格过滤以下噪音（绝不写入记忆）**：
- 琐碎的排错过程、临时命令、环境变量折腾、普通 UI 微调、一次性生活/杂项咨询。
- 若当天无重大判断或里程碑，宁可只记一行“常规推进，无重大方向变更”，绝不凑字数。

## 3. 双份落盘（均写入 `D:\PersonalAI` 主目录）
1. **更新折叠总览** `D:\PersonalAI\data\DASHBOARD.md`：
   - 按 4 个并行项目组（🎓 博士论文与作图 / 🔧 焊前与点云工程 / ✍️ 社媒创作与开源产品 / 🧠 个人 AI 与效率基础设施）用 `<details>` 折叠展示，每条仅 1 行 + 原生 `t3-thread://` / `file:///` 跳转链接；
   - 底部单列超过 **14 天** 未更新的停滞项预警 + 各业务代码仓未提交提醒。
2. **追加高信号复盘** `D:\PersonalAI\data\日志\YYYY-MM.md`（按日期倒序或追加当日小节，同一天重复运行则覆盖当日小节不重复堆砌）：
   - 仅保留 `🎯 目标校准`、`🧠 关键判断`、`📦 里程碑产物` 三块，全文控制在 10 行以内。
3. 若当天有重大主线变化，顺手同步更新 `D:\PersonalAI\data\NOW.md` 对应条目日期与结论。

## 4. 自动脱敏自查与 GitHub 同步
- 检查 `git -C D:\PersonalAI status -sb`，确认仅含纯文本记忆/规则/Skill，绝无公司内部业务细节、密钥或大体积媒体文件混入（自媒体草稿与配图统一归属 `D:\MediaStudio`，不入 `PersonalAI`）；
- 运行 `powershell -ExecutionPolicy Bypass -File D:\PersonalAI\harness\sync-harness.ps1 -Action sync -Message "chore(pulse): daily high-signal consolidation & dashboard"` 推送至 `origin/main`（同时自动同步 `harness/rules/` 与 `harness/skills/` 至本机双端）；
- 最后必须向用户输出一份结构化的 **「每日复盘总结」**（高信噪比，拒绝流水账），固定包含 4 块：
  1. **📌 最近在做的核心主线**（2~4 条，每条 1 句话现状 + 原生链接）
  2. **🎯 今日关键判断与里程碑**（1~3 条真正有长期价值的结论/产物，无重大变化则写“常规推进”）
  3. **➡️ 接下来最值得聚焦的 1~2 件事**
  4. **📤 本次 Git 同步确认**（Commit ID + 推送的文件清单，附 [DASHBOARD.md](file:///D:/PersonalAI/data/DASHBOARD.md) 链接）
