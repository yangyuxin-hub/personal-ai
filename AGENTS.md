# PersonalAI 仓库协作规则

本仓库承载两类长期个人资产：**① 数字分身记忆与活跃上下文**（`data/`、`怎么更好地使用AI/`），**② 跨设备、跨模型的规则化 Harness**（`harness/`）。

核心目标：让用户在公司/学校任意电脑、Gemini/GPT 任意模型下，新开会话都能直接接续上下文与已调教好的协作方式，无需重复交代。

## 1. 四层内容边界与脱敏红线

1. **记忆与活跃上下文层（入库）**：
   - `data/NOW.md`：近期正在推进、未聊完的讨论和待办焦点（用于跨会话无缝接续）。
   - `data/个人档案.md` 及各专题目录：已确认的长期背景、偏好、见解和重要决定。
2. **规则与技能层（入库，仅通用）**：
   - `harness/rules/GEMINI.md`、`harness/rules/AGENTS.md`：跨项目通用的全局元规则唯一真源。
   - `harness/skills/`、`harness/templates/`：可复用的通用技能与项目规则模板。
3. **复盘与方法论层（入库）**：
   - `data/t3_collab_log.md`、`怎么更好地使用AI/`：踩坑记录、模型使用体感、规则修改依据与外部方法论提炼。
4. **本机私有与大文件（严禁入库）**：
   - 任何公司内部业务细节、内网域名/地址、账号凭证、API Token、公司专属 MCP/Skills。
   - 本机私有规则叠加文件（`*.local.md`）、大体积媒体素材、SQLite 数据库、日志与 `.backup/`。

## 2. 规则修改与分发纪律（唯一真源）

- 修改跨项目通用全局规则时，**先改 `harness/rules/`**，再运行 `powershell -ExecutionPolicy Bypass -File D:\PersonalAI\harness\sync-harness.ps1 -Action apply` 同步到本机 `~/.gemini/GEMINI.md` 和 `~/.codex/AGENTS.md`。
- 禁止只改本机用户目录而跳过仓库（否则两台电脑会漂移）。
- 本机专属规则（如公司内网网关）只写入不入库的 `harness/rules/AGENTS.local.md`（或 `GEMINI.local.md`），由同步脚本自动拼接，绝不写入仓库跟踪文件。
- GPT 和 Gemini 都适用的条款必须双端同步更新；单端特有条款写清适用模型。

## 3. 记忆维护与跨会话接续纪律

- 写入前先查已有主题文件，优先更新/合并，不制造碎片文件。
- 区分“已确认的个人原则/决定”与“待验证的建议/临时体感”，保留日期与依据。
- 讨论结束形成阶段性进展或未完事项时，及时更新 `data/NOW.md`；事项完结后把长期结论归档到专题文档，保持 `NOW.md` 精简。
- 新会话中用户提到“接着上次聊 / 之前想做的事 / 我关于 xxx 的想法”时，优先读取 `data/NOW.md` 与对应专题文档直接接续。

## 4. Git 同步闭环

- 用户要求同步 PersonalAI（或在完成重要记忆/规则更新后），执行 `harness/sync-harness.ps1 -Action sync`（或等效流程）：
  1. 检查 `git status` 与变更差异，确认无公司敏感信息、密钥或大文件混入；
  2. 执行 `git pull --rebase` 拉取远端最新内容；若存在冲突，必须展示差异并与用户确认合并，禁止强行覆盖；
  3. 重新应用最新规则到本机（`apply`），提交本地改动并 `git push`。
