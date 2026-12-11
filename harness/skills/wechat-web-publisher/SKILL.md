---
name: wechat-web-publisher
description: 多平台（公众号网页草稿 + 小红书 + 抖音）自动化填稿交付与回读验收 Skill（v2.0）。绕开动态公网 IP 的微信 API 白名单限制，统一通过 ego-browser 完成预填、插图、选封面、点话题、保存回读，最后撤掉控制条交由作者确认发布。
---

# 多平台自动交付底座（wechat-web-publisher · v2.0）

## 1. 铁律（三平台通用）
- **固定 `review_before_publish`**：自动化只做到「全部填妥 + 回读核验 + 撤掉底部控制条」，**严禁代点最终公开「发布 / 发表」**。
- **交棒清控制条**：结束前一律调用 `await task.finish({ keep: [page.label] })`（绝不留 `handOff()` 居中黑条挡住底部「发布/发表」按钮）。
- **优先统一入口**：优先走 `MediaStudio-App` 固定平台适配器，避免重复手写易碎临时脚本；本 Skill 作为各平台选择器与回读验收的唯一规范真源。

## 2. 微信公众号（`ego-browser` 网页草稿主路径）
校园网/家庭宽带无固定公网 IP 时，直接走网页登录态，彻底绕开微信 API `40164` 白名单报错：
1. **直达新版编辑器**：打开 `https://mp.weixin.qq.com/` 提取 `token=<数字>`，直跳 `appmsg_edit_v2` 新建页；遇「我知道了」引导弹窗立即关闭。
2. **标题、作者与摘要（必触发真实计数）**：
   - **可见标题框**：新版编辑器存在 2 个 `.ProseMirror`，第 1 个带「请在这里输入标题」的才是可见标题框（勿只填隐藏 `#title`），须鼠标点击后真实键盘输入；
   - **作者**：固定填 **`Echo亦可`**；
   - **摘要**：`#js_description` 须鼠标点击后 `Ctrl+A` → `Backspace` → `keyboard.type` 写入，确保右下角计数从 `0/120` 真实刷新。
3. **正文富文本粘贴**：精准点击 **`.rich_media_content .ProseMirror`**，派发无外层 `<section>` 的干净块级 HTML（纯 `<p>`/`<blockquote>`/`<h3>`/`<strong>`/`<hr>`）`ClipboardEvent('paste')`，核验左下角 `正文字数 > 0`。
4. **正文插图零弹窗注入（借鉴 `baoyu-post-to-wechat`）**：
   - 正文内预埋占位符 → 逐个选中并 `Backspace` 删除 → 直接 CDP `DOM.getDocument({ depth: -1, pierce: true })` → `DOM.querySelector('input[type="file"][accept*="image"]')` → `DOM.setFileInputFiles([absPath])`，轮询正文 `<img>` 数量 `+1` 且占位符清零。
5. **封面（`900×383` · `2.35:1`）与原创声明**：
   - 封面通过「拖拽或选择封面 → 从图片库选择」定位弹窗内 `input[type="file"]` 上传 `assets/cover.png`，选中该图并仅在当前可见「选择图片 / 裁剪封面」弹窗内点主按钮完成确认；
   - 点「原创 → 未声明」勾选协议确认，核验出现「文字原创 · 作者: Echo亦可」；若弹出赞赏窗点「取消」关闭。
6. **保存草稿与重开回读**：点击 `#js_submit`（「保存为草稿」），确认 URL 出现非空 `appmsgid=` 且不再 loading，截屏核验标题、正文图、封面与原创状态后 `finish({ keep: [page.label] })`。

## 3. 小红书（图文发布）
- 上传唯一目录 `assets/xhs/*.png`（按编号有序，与 `MediaStudio-App` 预览一致）；
- 精准接管 `target=image` 发布页（防误命中休眠首页 tab）；
- 填入 ≤20 字爆款且贴切短标题 + 150–200 字口语描述（清理开头可能残留的 `#`）；
- **话题铁律**：**严禁粘贴纯文本死 `#`**，必须点击输入框下方系统推荐标签（或 `#关键词` 选下拉项），核验节点变为蓝色有效话题（`a.tiptap-topic[data-topic]`），精选 3–5 个；开启「原创声明」。

## 4. 抖音（文章 / 图文发布）
- **发「抖音文章」（深度长文优先，蹭新功能流量）**：标题 ≤30 字符（去多余空格防截断）、摘要 ≤30 字符，正文粘贴入主 `.tiptap.ProseMirror`，补传头图 `assets/cover.png` 与 2 张内文图；
- **发「抖音图文」**：直接复用 `assets/xhs/*.png`（`1080×1800` 符合官方 1:2 以内比例要求），配短标题、互动描述与低音量轻音乐。
