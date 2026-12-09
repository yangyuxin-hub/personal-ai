# 并行项目组总览（Project Pulse）

> 最近刷新：`2026-12-09 23:31`｜扫描机器：`杨雨欣`（4 活跃，不含本定时任务与临时排查会话）+ `BC-yangyuxin`（8 活跃）｜总活跃线程：`12` 条（5 条置顶主线 + 6 条支线/调研 + 1 条已完结杂项）｜自动刷新：每日 `21:30`
> 提示：每个项目组默认折叠（仅当前主推组默认展开），点击标题展开后可直接跳转原 T3 会话或本地工作区。顶层记忆入口：[NOW.md](file:///D:/PersonalAI/data/NOW.md) · [月度高信号复盘](file:///D:/PersonalAI/data/日志/2026-12.md) · [PersonalAI 规则](file:///D:/PersonalAI/AGENTS.md)

---

<details open>
<summary><strong>✍️ 社媒创作与开源产品（1 条活跃｜当前主推）</strong></summary>

- 📌 [✍️ 新媒体创作工作台与多平台发布](t3-thread://v2/4d5f25bc-7444-4e8c-bc1e-5b57b3476a9e/52ad1795-4950-4e6a-b445-fb1ead168e72)｜`杨雨欣`｜`12-09`｜置顶主线，`MediaStudio-App` Phase 1 多媒体发布发射台 + 即刻/X 交接 + Ego Lite 单空间复用全量落地（`b3dcaa7`，87/87 测试）；已启用每日 `09:00` 热点对标雷达并落盘 5 平台黄金发帖时间基准
- 📝 作品动态：[01_双模型Harness长期开发](file:///D:/MediaStudio/02_作品/01_双模型Harness长期开发/publish.json)（`drafting`，12-08 更新，各平台待发布；Stage 0 破冰待发出首篇真稿）
- 📂 本地入口：[MediaStudio 内容库](file:///D:/MediaStudio/AGENTS.md) · [账号定位与演进](file:///D:/MediaStudio/00_账号定位与演进.md) · [选题池](file:///D:/MediaStudio/01_选题池.md) · [发布聚合表](file:///D:/MediaStudio/PUBLISHED.md) · [MediaStudio-App README](file:///D:/MediaStudio-App/README.md) · [ROADMAP](file:///D:/MediaStudio-App/ROADMAP.md)

</details>

<details>
<summary><strong>🎓 博士论文与作图（5 条活跃｜BC-yangyuxin 主战场）</strong></summary>

- 📌 [🎓 博士成果整合与 MVS 方向评估](t3-thread://v2/e5437596-5145-4f00-bd0f-fd9925b02fb9/17637c21-3bc6-4c91-86ef-640b7f88fa49)｜`BC-yangyuxin`｜`12-09`｜置顶主线，`RCIM_中文重构稿_v2.1`（`.md`/`.docx`，14,036 字、10 图、142 原生 OMML 公式、强基线补全与循环论证拆雷）全篇核验交付，待现场卡尺量测过焊孔实物尺寸及决定是否补画一图两用 Graphical Abstract
- 🎨 [🎓 固定线扫鲁棒重建大小论文素材梳理](t3-thread://v2/e5437596-5145-4f00-bd0f-fd9925b02fb9/mcp:d46088dc-3c74-4b54-92cd-baa15bded18e)｜`BC-yangyuxin`｜`12-09`｜重点线程，完成全链路 6 环节 30 类问题论文级双栏图集，并核对本机 `sdkclient` 离线对比基线（若作为第二篇小论文长期主线建议 `pin`）
- 📊 [🎓 强反光焊缝三维重建10分钟PPT报告](t3-thread://v2/e5437596-5145-4f00-bd0f-fd9925b02fb9/e5caacd8-2073-4bd9-bd25-76944fde8f3b)｜`BC-yangyuxin`｜`12-09`｜18 页学术汇报 PPTX（23 张高清实测图）完成交付与微调（汇报结束后可归档）
- 📚 [🎓 论文目标期刊与投稿方向评估](t3-thread://v2/e5437596-5145-4f00-bd0f-fd9925b02fb9/d4c5da2b-ed71-481a-a705-6baed593bafb)｜`BC-yangyuxin`｜`12-07`｜RCIM（2023–2026）15 篇研究 + 1 篇综述专题调研落盘，提炼“四层证据”与 Top 5 精读清单
- 🧭 [🎓 博士课题：大视场重建与MVS在焊接中的应用](t3-thread://v2/e5437596-5145-4f00-bd0f-fd9925b02fb9/37955162-0e54-4402-98f4-6a19fe65e0ca)｜`BC-yangyuxin`｜`12-07`｜完成第 3 章（无 CAD 多视图可见边界与首扫规划）四大板块防撞车摸底，明确先跑“最小裁决实验”
- 📂 本地入口：[点云工作区/论文](file:///D:/点云工作区/论文)（本机近 7 天无修改，主力在 `BC-yangyuxin`） · [论文写作](file:///D:/论文写作)

</details>

<details>
<summary><strong>🔧 焊前与点云工程（4 条活跃）</strong></summary>

- 🔬 [固定线扫两种方案效果对比](t3-thread://v2/e5437596-5145-4f00-bd0f-fd9925b02fb9/8baf38df-5328-4e1a-92b6-234f983c1215)｜`BC-yangyuxin`｜`12-09`｜新开线程（建议补 `🧊` 前缀），28 组跨三批次对比实锤自研快 `5.8×`（`1.33s vs 7.70s`）且悬浮点清零完胜 SDK，但面 RMS 偏高 15%–42%，下一步跑脊线暗凹陷原图探针 + 保折角自适应中心线滤波
- 🔬 [🧊 核查11.30蓝光数据运行状态](t3-thread://v2/e5437596-5145-4f00-bd0f-fd9925b02fb9/8538d832-209d-4af0-8bab-80cf2476b30d)｜`BC-yangyuxin`｜`12-09`｜明确 `cog` + `P1+P2` 相比 `steger2` 在速度与暗弱边缘覆盖上的优势，13 组千万级点云实测整圆空中飞点清零（`55 → 0`），待拍板合入 `fixed_scan.cpp`
- 📌 [🔧 WeldMonitor 项目概览](t3-thread://v2/4d5f25bc-7444-4e8c-bc1e-5b57b3476a9e/3ced283e-9263-4836-a85c-6588dab11d78)｜`杨雨欣`｜`12-08`｜置顶主线，熔池缺陷推理切至 ONNX Runtime（离线包直降至 107.7 MB、CPU 提速 2.1×、28/28 验收通过）
- 📌 [🔧 无 CAD 焊前研究软件首版范围](t3-thread://v2/e5437596-5145-4f00-bd0f-fd9925b02fb9/mcp:launch:c9868402d7d4c4f196b73c736383dc24b7321125105144cec2a44330ee17d2d2)｜`BC-yangyuxin`｜`12-08`｜置顶主线，无 CAD 焊前研究软件首版范围与顶刊差异化切入点定盘

</details>

<details>
<summary><strong>🧠 个人 AI 与效率基础设施（2 条活跃）</strong></summary>

- 📌 [🧠 素材与个人认知收集箱](t3-thread://v2/4d5f25bc-7444-4e8c-bc1e-5b57b3476a9e/mcp:720236fb-bc7e-4149-9e1f-7b9fdc359036)｜`杨雨欣`｜`12-09`｜置顶主线，「自媒体指导老师」Skill（`content-format-strategist`）已接入全部 6 处个人上下文真源（`17373f4`），确立 Stage 0 本周 3 步破冰清单
- 🧹 [🤖 MiniMax H3视频模型部署评估](t3-thread://v2/4d5f25bc-7444-4e8c-bc1e-5b57b3476a9e/138a15ff-f4bf-4052-9906-b54f918595ee)｜`杨雨欣`｜`12-09`｜已完结调研与 `ego-browser` 自动升级规则双端同步（`05e1627`），建议归档

</details>

---

## ⚠️ 超过 14 天未动与清理提醒
- **超 14 天未动**：当前无超过 14 天未更新的活跃会话或 `NOW.md` 事项（最早活跃确认日期为 `2026-12-01`）。
- **建议归档（一次性已完结）**：
  - [🤖 MiniMax H3视频模型部署评估](t3-thread://v2/4d5f25bc-7444-4e8c-bc1e-5b57b3476a9e/138a15ff-f4bf-4052-9906-b54f918595ee)（`杨雨欣`，未置顶，调研与 `ego-browser` 自动升级规则均已落地）
  - [🔧 排查 Automation 400 报错](t3-thread://v2/4d5f25bc-7444-4e8c-bc1e-5b57b3476a9e/7beffdf7-44ba-4187-a34f-2bcd37786f73)（`杨雨欣`，本次临时排查与补跑会话，完结后可归档）
- **标题规范化提醒（缺少 Emoji 前缀）**：
  - [固定线扫两种方案效果对比](t3-thread://v2/e5437596-5145-4f00-bd0f-fd9925b02fb9/8baf38df-5328-4e1a-92b6-234f983c1215)（`BC-yangyuxin`）：建议补齐为 `🧊 固定线扫两种方案效果对比`。
- **待拍板推进 / 阶段性支线**：
  - **Stage 0 社媒破冰**：[01_双模型Harness长期开发](file:///D:/MediaStudio/02_作品/01_双模型Harness长期开发/publish.json) 仍处 `drafting`，建议先统一小红书/公众号简介并 24h 内发出首篇破冰稿。
  - [🎓 博士成果整合与 MVS 方向评估](t3-thread://v2/e5437596-5145-4f00-bd0f-fd9925b02fb9/17637c21-3bc6-4c91-86ef-640b7f88fa49)（`BC-yangyuxin`）：`RCIM v2.1` 已交付，待现场卡尺量测过焊孔实物尺寸及拍板是否补画 Graphical Abstract。
  - [🧊 核查11.30蓝光数据运行状态](t3-thread://v2/e5437596-5145-4f00-bd0f-fd9925b02fb9/8538d832-209d-4af0-8bab-80cf2476b30d)（`BC-yangyuxin`）：待确认是否将 `P1+P2` 终版合入 `fixed_scan.cpp`。
  - [🎓 固定线扫鲁棒重建大小论文素材梳理](t3-thread://v2/e5437596-5145-4f00-bd0f-fd9925b02fb9/mcp:d46088dc-3c74-4b54-92cd-baa15bded18e)（`BC-yangyuxin`）：若作为第二篇小论文长期写作主线，建议 `pin` 置顶。
  - [🎓 强反光焊缝三维重建10分钟PPT报告](t3-thread://v2/e5437596-5145-4f00-bd0f-fd9925b02fb9/e5caacd8-2073-4bd9-bd25-76944fde8f3b)（`BC-yangyuxin`）：汇报完成后可归档。
