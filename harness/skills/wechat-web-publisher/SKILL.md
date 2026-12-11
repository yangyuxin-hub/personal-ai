---
name: wechat-web-publisher
description: 微信公众号网页端自动化填稿与草稿交付规范（v1.0）。通过 ego-browser 复用已登录网页态，绕开校园网/动态公网 IP 的微信 API 白名单限制，完整自动填入标题、作者、摘要、带排版正文、插图、封面与原创声明，最后撤掉控制条交由作者确认发表。
---

# 微信公众号网页端自动填稿（v1.1 · 吸收 `baoyu-post-to-wechat` CDP 精华）

## 1. 适用场景与核心原则
- 当本机无固定公网 IP（如校园 WLAN / 动态家庭宽带）导致微信开发者 API 频繁报 `40164 invalid ip not in whitelist` 时，默认走 **`ego-browser` 网页端填稿**，永不受 IP 变化影响。
- **严禁代点最终「发表 / 群发」**：自动化只做到「全部填妥 + 保存草稿 + 撤掉控制条把页面留给作者确认」。

## 2. 完整填稿步骤与防踩坑铁律
1. **直达新版图文编辑器**：
   - 打开 `https://mp.weixin.qq.com/`，从跳转后的 URL 中提取 `token=<数字>`；
   - 直接跳转 `https://mp.weixin.qq.com/cgi-bin/appmsg?t=media/appmsg_edit_v2&action=edit&isNew=1&type=77&createType=0&token=<token>&lang=zh_CN`。
2. **先清引导弹窗**：若页面弹出「我知道了」等新功能提示窗，第一时间点击关闭，防止遮挡编辑器。
3. **标题、作者与摘要（必触发真实计数）**：
   - 标题：`#title`（或 `textarea/input[placeholder*="标题"]`）；作者：`#author`（固定填 **`Echo亦可`**）；摘要：`#js_description`（或 `textarea[name="digest"]`）。
   - **坑点规避**：摘要框仅靠原生 setter 可能不刷新 `0/120` 计数，须用 `mouse.click` 真实点击后 `Ctrl+A` → `Backspace` → `keyboard.type(...)` 写入。
4. **正文富文本粘贴（精准定位 `.rich_media_content .ProseMirror`）**：
   - **关键坑点**：微信新版编辑页存在 2 个 `.ProseMirror`，必须用精准选择器 **`.rich_media_content .ProseMirror`**（绝不泛选 `.ProseMirror`，防误填标题框）。
   - 严禁把整篇包在单个外层 `<section>` 里硬塞 `innerHTML`（会导致合并成一段且 `正文字数 0`）；必须先鼠标点击 `.rich_media_content .ProseMirror`，再派发带干净块级 HTML（纯 `<p>`、`<blockquote>`、`<h3>`、`<strong>`、`<hr>`）的 `ClipboardEvent('paste')`。
   - 粘贴后必须核验 DOM：`pCount > 5` 且页面左下角出现 `正文字数 > 0`。
5. **正文插图全自动注入（借鉴 `baoyu-post-to-wechat` 零弹窗必杀技）**：
   - 粘贴正文时先把本地图写成唯一占位文本（如 `[[IMG_1]]`）；
   - 逐个选中占位符 → `Backspace` 删除 → **不点上传按钮、不等 `fileChooser`**，直接用 CDP 绕过所有弹窗静音注入：
     1. `DOM.getDocument({ depth: -1, pierce: true })`
     2. `DOM.querySelector({ nodeId, selector: 'input[type="file"][accept*="image"]' })`
     3. `DOM.setFileInputFiles({ nodeId, files: [absolutePath] })`
   - 轮询确认正文内 `<img>` 数量 `+1` 后继续下一张。
6. **封面（AI 先设计生成 → 全自动上传）、原创声明与保存草稿铁证**：
   - **封面先设计生成**：发布前若作品目录尚无 `assets/cover.png`，AI 必须先根据文章核心矛盾与统一暖纸/深墨风格自主设计生成 `900×383` 公众号封面 `assets/cover.png`。
   - **封面全自动上传**：悬停封面框 → 点击「从图片库选择」→ 调 `DOM.querySelectorAll('input[type="file"][accept*="image"]')` 取最后一个 modal 上传框并用 `DOM.setFileInputFiles` 注入 `assets/cover.png`（微信会自动选中刚传的封面）→ 依次点击「下一步」→「确认/完成」。
   - **原创声明**：点击底部「原创 → 未声明」，勾选协议并确认（出现顶部绿条“快捷转载已开启”即成功；若弹出赞赏窗点「取消」关闭）。
   - **保存草稿验收**：点击 `#js_submit`（「保存为草稿」），确认 URL 出现 `appmsgid=` 且按钮不再 loading。

## 3. 截屏核验与优雅交棒
- 填完后必须截屏并用 `read_file` 目检：标题、作者、摘要字数、正文字数、封面与原创状态全部可见无错。
- **交棒铁律**：结尾一律调用 `await task.finish({ keep: [page.label] })`（**绝不用 `handOff()`**），彻底撤掉 ego-lite 底部居中黑色控制条，确保「保存为草稿 / 预览 / 发表」按钮 100% 露出不遮挡。
