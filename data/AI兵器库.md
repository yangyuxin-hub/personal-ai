# AI 兵器库｜工具、Skill 与核心规则素材库

> 定位：记录长期真实在用、验证有效的好工具、自研 Skill 与高价值工作规则，作为后续**公众号深度长文、小红书卡片、开源项目与公开分享**的一手素材库。
> 维护原则：只收**真用过、有体感、能讲清痛点与取舍**的条目；持续追加，注明状态（`主力在用` / `实战验证` / `探索中`）与**可直接拆出的分享选题角度**。严禁写入公司敏感信息、内网地址或账号密钥。

---

## 一、核心工具与基础设施（Tools）

### 1. T3 Code（多模型统一调度与跨机工作台）
- **状态**：`主力在用`｜记录：`2026-12-07`
- **解决什么痛点**：多模型（Gemini / Codex）、多电脑（双机协作）、多项目并行时，上下文割裂、会话碎片爆炸、来回切窗口成本极高。
- **核心用法**：
  - 主线程用 Gemini 控需求与体验，成块工程/代码审查通过 `delegate_task` 委派 Codex（GPT）；
  - 通过 Linked Environments 跨机联动两台电脑（如 `杨雨欣` + `BC-yangyuxin`）；
  - 配合定时任务（Scheduled Tasks）每日自动巡检双机项目进度；
  - 用 `pin`（置顶 3~5 条核心主线）+ `archive`（清理一次性杂项）+ `/compact`（压缩长上下文）控制侧边栏熵增。
- **真实体感 / 踩坑**：不治理时两台机器很容易堆出 140+ 条碎片会话；配合 Emoji 前缀 + 置顶主线 + 定期批量归档后，侧边栏常年保持在 4~6 条，极度清爽。
- **可分享选题角度**：
  - 《从 140 条碎片会话到 4 条置顶主线：我是怎么管住多模型并行开发的？》
  - 《为什么我用 T3 Code 同时调度 Gemini 和 Codex？双机多 Agent 实战工作流》

### 2. ego-lite（`ego-browser`｜人机共用的独立 Agent 浏览器）
- **状态**：`主力在用`｜记录：`2026-12-07`｜补充来源：`2026-12-09`
- **来源链接**：GitHub [citrolabs/ego-lite](https://github.com/citrolabs/ego-lite)（26.8k Stars / 1.5k Forks）｜官网 [lite.ego.app](https://lite.ego.app)
- **解决什么痛点**：普通 Edge/Chrome 被 AI 接管容易占锁打架；云端/自带无头浏览器又拿不到本机真实登录态，国内社媒后台（公众号/小红书/抖音）极易风控掉线。
- **核心原理与用法**：
  - 底层是定制桌面 Chromium + CDP + 本地控制服务 + 嵌入式 Node.js 运行时（Edge 只有沙箱内 V8，没有 Node.js；ego-lite 内置 Node 用来免依赖启动 AI 的浏览器操控脚本，打通本地文件与网页操作）；
  - **三层混合操控架构**：① 主力走 `page.snapshot()` 语义快照 + DOM 元素操作（快、省 Token、准）；② 兜底走 `screenshot()` + 坐标键鼠（浏览器内 Computer Use，不抢系统鼠标）；③ 逃生舱走 `page.evaluate()` / `page.fetch()` / `page.cdp()`；
  - 支持一键导入 Edge/Chrome Profile，**独立持久保存登录态**，关掉窗口/重启电脑后登录态依然在（过期时长仅取决于各网站自身策略），不用时彻底关掉 0 内存占用，随用随开；
  - 抽象出 **TaskSpace（任务空间）** 与 **人机控制权交接**（`handOff` / `waitForControl` / 可视化 Agent 光标），遇到扫码登录或发布终审人点一下，AI 无缝接着跑；
  - 开放标准 CLI，Gemini、Codex 和本地脚本（如 `MediaStudio-App`）共用同一套登录态，**零 API Key**。
- **真实体感 / 踩坑与架构取舍**：
  - 实测开多个重网页时约占 1.27 GB 内存（与 Edge/Chrome 同量级），16 GB 内存机器用完顺手关掉即可；
  - **核心认知差（对比 Google 网页原生 Agent 化 / WebMCP）**：协议供给侧需要全网开发者改造网站，面临冷启动与平台利益博弈；`ego-lite` 属于客户端适配侧，不改网页即可曲线接管 100% 存量互联网；
  - **开源演进路线**：个人现阶段直接用 `ego-lite` 省去自造登录态轮子；面向开源的 `MediaStudio-App` 规划采用**双驱动抽象层**——默认内置 Playwright `launchPersistentContext`（借用户本机 Edge/Chrome，用完即关 0 内存、零第三方客户端依赖），可选切 `ego-lite`，并配**登录态预计过期时间显示 + 过期一键弹扫码续期**。
- **可分享选题角度**：
  - 《等不及 Google 网页原生 Agent 化（WebMCP）：人机共用浏览器 ego-lite 如何曲线接管存量互联网？》
  - 《别再自己折腾 Cookie 和爬虫了：ego-lite 三层混合操控原理与社媒自动化实战》
  - 《ego-lite vs Edge vs Playwright MCP vs 云端浏览器：AI Agent 浏览器基础设施怎么选？》

### 3. PersonalAI Harness（跨设备、跨模型唯一真源规则系统）
- **状态**：`主力在用`｜记录：`2026-12-07`
- **解决什么痛点**：换电脑或换模型（Gemini ↔ GPT）就要重新调教一遍；同时又不能把公司/本机私有规则泄露到 GitHub。
- **核心用法**：
  - 通用规则以 `harness/rules/` 为唯一真源，通过 `sync-harness.ps1` 自动分发到 `~/.gemini/GEMINI.md`、`~/.codex/AGENTS.md` 和双端 `skills/`，并自动 `git pull --rebase` + `push` 到 GitHub 私有库；
  - 本机专属/隐私规则隔离在不入库的 `*.local.md`，同步脚本自动本地拼接；
  - `NOW.md` 维护跨会话活跃上下文与多目录总地图。
- **可分享选题角度**：
  - 《如何用双模型（Gemini + GPT）与跨机 Harness 长期管住复杂项目》（已在 `D:\MediaStudio\02_作品\01_双模型Harness长期开发` 起草）

### 4. MediaStudio + MediaStudio-App（内容库与开源看板解耦架构）
- **状态**：`开发中`｜记录：`2026-12-07`
- **解决什么痛点**：既想做一个趁手的本地多平台社媒创作/发布看板，又想把软件本身开源出去，但不能把自己的私有草稿和选题混进代码仓库。
- **核心用法**：
  - `D:\MediaStudio` 专放私有创作资产（对标拆解、选题池、作品草稿、`publish.json`、`PUBLISHED.md`）；
  - `D:\MediaStudio-App` 纯代码仓库，读写本地内容目录 + 调本机 CLI 与 `ego-lite`，零 API Key、面向公开开源。
- **可分享选题角度**：
  - 《零 API Key！我给自己做了一个开源的本地多平台自媒体 AI 工作台》

### 5. AIHOT（自动化 AI 热点聚合、日报框架与零配置 Agent Skill）
- **状态**：`主力在用`｜记录：`2026-12-09`
- **来源链接**：GitHub [KKKKhazix/AIHOT](https://github.com/KKKKhazix/AIHOT)（12.0k Stars / 2.8k Forks，TypeScript）｜官网 [aihot.news](https://aihot.news)｜Agent 接入页 [aihot.news/agent](https://aihot.news/agent)
- **解决什么痛点**：刷 AI 资讯分散耗时；常规开浏览器抓热点费 Token 且慢；同时可作为自建垂直行业热点站的开源参考架构。
- **核心用法**：通过已安装的零配置 `aihot` Skill，免 API Key、0 浏览器开销直调公开压缩接口，0.5 秒获取最新动态、Top 10 热点、日报与关键词检索。

---

## 二、自研与常用 Skills

| Skill 名称 | 位置 / 来源 | 解决什么问题 | 核心亮点（可讲的干货） | 状态 |
| :--- | :--- | :--- | :--- | :--- |
| **`project-pulse`** | [SKILL.md](file:///D:/PersonalAI/harness/skills/project-pulse/SKILL.md) | 多机多项目并行容易失控、侧边栏碎片化 | **双模式设计**：① 每日定时只读扫双机 + 工作区，刷新折叠总览 `DASHBOARD.md`，有需决策项直接弹窗式汇报；② 手动说“整理会话”自动出 3 档清单，确认后双机批量 `pin`/`archive`/`rename` | `主力在用` |
| **`my-wechat-writer`** | [SKILL.md](file:///D:/PersonalAI/harness/skills/my-wechat-writer/SKILL.md) | 公众号深度长文与多平台文案风格统一 | 结合真实爆款对标拆解迭代出的写作规范，减少“AI 味” | `主力在用` |
| **`interactive-story-designer`** | [SKILL.md](file:///D:/PersonalAI/harness/skills/interactive-story-designer/SKILL.md) | 互动叙事/文字游戏容易做成“纸上谈兵” | 先剧本后开发、第一人称生活细节铺垫、打破四大摩擦力、五维非满分性格测评与现实行动闭环（已实战产出《奥马哈少年人生行》） | `实战验证` |
| **`ego-browser`** | ego-lite 官方动态注入 | AI 准确调用 `ego-lite` 浏览器不瞎猜 Playwright API | 通过 `ego-browser skill` 动态输出与当前版本完全匹配的 API 指南，避免模型幻觉 | `主力在用` |
| **`aihot`** | [SKILL.md](file:///D:/PersonalAI/harness/skills/aihot/SKILL.md)（来源：[KKKKhazix/AIHOT](https://github.com/KKKKhazix/AIHOT)） | 免开浏览器、免 Key 实时查中文 AI 热点、日报与事件脉络 | 零配置轻量 Skill，直调 `aihot.news` 公开压缩接口，省 Token 且自带多信源核验边界 | `主力在用` |
| **`baoyu-skills`** | [JimLiu/baoyu-skills](https://github.com/JimLiu/baoyu-skills)（`28.3k Stars`） | 自媒体封面图、文章配图、公众号排版与发布等高频工作流提效 | 20+ 创作 Skill 集合（公众号最小集：`cover-image` + `article-illustrator` + `post-to-wechat`），强调按需安装以控制上下文开销 | `参考借鉴` |
| **`douyin-benchmark-finder`** | 抖音 CLI 实战沉淀 | 抖音找对标账号容易遇到重名/水号 | 双层对标筛选 + 头像指纹防重名 | `实战验证` |
| **顶刊作图 & 论文修改 Skill** | 点云工作区（`BC-yangyuxin`） | 科研配图与学术规范润色反复返工 | 6 类质检清单 + 顶刊样例对标收敛 | `持续迭代` |

---

## 三、高价值工作规则（Rules / 踩坑提炼）

> 这些规则本身就是极好的“AI 工程方法论”小红书/公众号素材：

1. **前期对齐，后期闭环（治好 AI “说一句推半步”）**
   - **痛点**：复杂任务 AI 要么瞎猜直接开工做偏，要么干完半步就停下来等你指示。
   - **解法**：开工前先集中问清边界、取舍和验收标准（附推荐选项）；一旦对齐，授权范围内自主推进并完成核验，只在闭环、硬阻塞或需决策时打断。
2. **双模型独立评审不传草稿（破除“锚定效应”）**
   - **痛点**：把 A 模型的草稿丢给 B 模型评审，B 模型容易顺着 A 的思路“和稀泥”。
   - **解法**：重大架构/路线决策时，Gemini 独立拟案，同时只把**用户原话 + 约束**丢给 GPT（`gpt-6.2-astra`）独立评估，最后拿代码/数据核对分歧合成建议。
3. **Pass List（已否决路线清单）**
   - **痛点**：跨多轮或多会话后，AI 经常又把你三天前否决过的方案重新提出来。
   - **解法**：在 Skill 和项目文档里显式维护 `PASS_LIST.md`，把踩过的坑和否决理由写死成红线。
4. **记忆时间线 + 14 天防过期复核**
   - **痛点**：长期记忆越积越旧，AI 拿着一个月前的过时想法当圣旨执行。
   - **解法**：`NOW.md` 按时间倒序，新决定显式注明“替代了哪天旧判断”；超过 14 天未更新的活跃项，AI 读取时必须先简短核实而非直接采信。
5. **待决策直报原则**
   - **痛点**：定时任务把预警藏在 Markdown 文件里，人忙起来根本不会天天点开看。
   - **解法**：凡涉及需人工拍板的事项（归档建议、停滞项去留、发布确认），必须在回复末尾直接亮出「需你确认」+ 推荐动作，一句回复直接闭环。
6. **唯一真源 + `.local.md` 脱敏边界**
   - **痛点**：既想跨电脑同步 AI 规则，又怕把公司内网/密钥推上 GitHub。
   - **解法**：通用规则单点维护、脚本分发，本机私有条款严格隔离在 `.gitignore` 的 `*.local.md`。

---

## 四、后续追加模板（遇到新好东西直接按此格式记）

```markdown
### N. [名称]（一句话定位）
- **状态**：`探索中` / `实战验证` / `主力在用`｜记录：`YYYY-MM-DD`
- **来源链接**：GitHub 仓库 / 官网 / 原文出处（确保素材有来源）
- **解决什么痛点**：
- **核心用法 / 亮点**：
- **真实体感 / 踩坑**：
- **可分享选题角度**：
```
