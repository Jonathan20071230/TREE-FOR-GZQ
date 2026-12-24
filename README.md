# 献给 gzq 的圣诞树

一棵可以旋转、下雪、放音乐、用摄像头手势互动，并且挂着 **10 张属于你们的照片** 的 3D 圣诞树。

> 原站 `nobody-r/christmas-tree` 只发布了打包后的站点，没有 README 和源码。本项目以同款 MIT 开源模板 [AshLune/Christmas_Trees](https://github.com/AshLune/Christmas_Trees) 为基础（保留了原站的视觉、手势、音乐、回忆相册与全部交互，并补充了手机端触控适配），在此基础上加入了照片和文案。
>
> 原站对照：<https://nobody-r.github.io/christmas-tree/>

## 这棵树里已经定制了什么

- 浏览器标签页标题：**献给 gzq 的圣诞树**
- 开场页：`Merry Christmas` / **希望 gzq 快乐，不止圣诞一天** / `圣诞气息加载中...`
- 主页面：`OUR FIRST CHRISTMAS` / `Merry Christmas` / **和 gzq 已经 54 天**
- 默认回忆相册：**10 张照片**（`photos/01.jpg` ～ `photos/10.jpg`，已裁成 1:1 方图，去掉原始 EXIF）
- 互动：3D 粒子圣诞树、飘雪、灯光、背景音乐、摄像头手势、手机触控、回忆相册、圣诞树 / 星光漂浮两种展示模式
- 页面与 `robots.txt` 加了 `noindex`（只能减少被搜索引擎收录，不能当作访问控制）

照片顺序（如果以后要替换，保持同名、1:1 方图即可）：

| 文件 | 内容 |
| --- | --- |
| `photos/01.jpg` | 合照自拍 |
| `photos/02.jpg` | DaysMatter 纪念日（和 gzq 已经 54 天） |
| `photos/03.jpg` | 户外亲吻 |
| `photos/04.jpg` | 近景 |
| `photos/05.jpg` | 镜子前合照（花束） |
| `photos/06.jpg` | 影院合照 |
| `photos/07.jpg` | 餐厅合照 |
| `photos/08.jpg` | 单人照（餐厅） |
| `photos/09.jpg` | 银杏落叶 |
| `photos/10.jpg` | 搞怪滤镜 |

## 本地查看

- Windows 下双击 **`start-local.bat`**。会弹出一个窗口并自动打开浏览器（通常是 <http://127.0.0.1:8317/>）。
- 如果浏览器没有自动打开，把窗口里显示的地址复制到浏览器；按 `Ctrl+C` 或关闭那个窗口即可停止预览。
- 本预览只监听 `127.0.0.1`，**只在这台电脑上能打开**；手机无法通过这个地址访问。
- 也可以在当前目录运行 `python -m http.server 8317`，然后打开 <http://127.0.0.1:8317/>（需要本机有 Python）。
- 开场动画约 6 秒；想直接看树可点右上角「跳过 ›」。左上角「回忆相册」可以看全部 10 张照片。

## 发给别人看

> 重要：部署到任何公开托管后，**任何拿到链接的人都能看到 10 张照片**。请只把链接发给想给的人，不要公开转发。

### 方式 A：永久链接（推荐）—— GitHub Pages（免费）

1. 登录 [GitHub](https://github.com/)，新建一个 **public** 仓库，仓库名建议简单、不显眼，例如 `christmas-tree-gzq`。
2. 把本文件夹里的内容上传到仓库根目录，保持目录结构：
   - `index.html`
   - `assets/`（`index-10397a95.js`、`index-BeE7YxDE.css`、`mobile.js`、`mobile.css`）
   - `audio/`
   - `mediapipe/`
   - `photos/`
   - `robots.txt`、`LICENSE`、`NOTICE.md`、`MOBILE.md`、`README.md`、`serve.ps1`、`start-local.bat`
   - `.nojekyll`（GitHub 网页上传时如果看不到这个隐藏文件，可以跳过；它只是让 GitHub Pages 不经过 Jekyll 处理，本主题不依赖它也能正常显示）
   - 推荐 GitHub 网页方式：仓库页 → `Add file` → `Upload files` → 把上面的文件和文件夹拖进去 → `Commit changes`。
3. 仓库页 → `Settings` → `Pages` → `Build and deployment`：
   - Source 选 `Deploy from a branch`
   - Branch 选 `main`
   - 目录选 `/ (root)`
   - 点 `Save`
4. 等 1–2 分钟，刷新 Pages 设置页，会出现类似 `https://<你的GitHub用户名>.github.io/<仓库名>/` 的地址。把这个地址发给对方即可。
5. 可选：在 `Settings → Pages` 里绑定自己的域名；或者把仓库名改得更好记。

> 免费 GitHub Pages 通常要求公开仓库，所以照片也会公开。给仓库起一个不容易猜的名字会好一点，但仍然不是访问控制。

### 方式 B：临时链接（不用注册，但电脑要保持开着）

如果只想马上给一个人看，可以让这台电脑临时开一个公网隧道（例如 Cloudflare Quick Tunnel），得到一个 `https://xxxx.trycloudflare.com` 的地址。不需要账号，但必须保持：

- 这台电脑开着；
- 本地预览服务（`start-local.bat`）和隧道进程都在运行。

关掉其中任何一个，链接就会失效。适合“我现在就发给你看”，不适合让礼物在几天后自行打开。

### 方式 C：拖拽上传到 Netlify Drop 等静态托管

不想用 GitHub 的话，可以把本文件夹（解压后）拖到 Netlify Drop 等支持静态站点拖拽上传的服务。通常需要注册/登录一个账号，具体以该服务页面为准。几分钟后会得到一个网址。

### 不要这样做

- 只发一个 zip 或只发 `index.html`，对方是打不开的：这个页面需要 HTTP 服务，并且依赖 `assets/`、`audio/`、`mediapipe/`、`photos/` 里的资源。必须把整个文件夹放到静态托管上。

## 部署后检查

用手机/电脑打开链接：

1. 开场页应显示 `Merry Christmas`、`希望 gzq 快乐，不止圣诞一天`，右上角有「跳过 ›」。
2. 跳过或等几秒后，主页面应显示 `OUR FIRST CHRISTMAS`、`Merry Christmas`、`和 gzq 已经 54 天`，中间是 3D 圣诞树。
3. 点左上角「回忆相册」，应看到 10 张照片（01 合照、02 54 天、03 亲吻……）。
4. 浏览器标签页标题应为「献给 gzq 的圣诞树」。

如果照片不显示，检查 `photos/` 是否完整上传；如果样式或脚本失效，检查 `assets/` 是否完整上传且文件名没变。

## 以后想改

### 改文字

文字在打包后的 `assets/index-10397a95.js` 里（浏览器标签页和分享信息在 `index.html` 里）。在 JS 中搜索并替换：

- `希望 gzq 快乐，不止圣诞一天`
- `和 gzq 已经 54 天`
- `OUR FIRST CHRISTMAS`
- `圣诞气息加载中...`

改完 JS 后，浏览器可能缓存旧文件：在 `index.html` 的 `<script src="...">` 地址后加 `?v=2`，或把 JS 改成新文件名并同步修改引用。`<title>`、`apple-mobile-web-app-title`、`description`、`og:*` 在 `index.html` 里。

### 换照片

- 要**所有人打开都能看到**的照片：替换 `photos/01.jpg` ～ `photos/10.jpg`（保持同名、1:1 方图最好，建议不超过 10 张）。
- 用页面里的「回忆相册」上传的照片只保存在**当前浏览器**（IndexedDB），不会同步给别人；换设备/清浏览器数据会消失。
- 当前默认相册已写入 JS，所以必须像上面这样放进 `photos/` 并修改默认相册；如果只是自己临时加照片，用相册里的「+」即可。

### 换音乐

替换 `audio/christmas-by-ikson.mp3`（保持同名最省事）。公开分享前请确认音乐版权；详见 `NOTICE.md`。

### 展示模式和其他小设置

- 右上角齿轮里可以在「圣诞树」和「星光漂浮」之间切换；页面上还有「回忆相册」和摄像头手势按钮。
- 默认 10 张照片会作为 3D 相框参与场景。主视角下如果相框不明显，可以切到「星光漂浮」或滚动放大、拖动旋转查看。
- 倒计时目前仍指向圣诞节，12 月 25 日会显示 `0 天 00 时 00 分 00 秒`；如果想让倒计时改为「在一起第 N 天」，需要再改 JS，可以再找 AI 帮你改。

## 隐私提醒

- 当前站点里的 10 张照片会随代码一起发布；部署到 GitHub Pages、Netlify 等公开托管后，**任何拿到链接的人都能直接打开看到照片**。
- 如果只想给一个人看，优先用临时链接（方式 B），并且只发给对方；看完立即关闭隧道和预览。
- 页面里的 `noindex` 和 `robots.txt` 只能减少被搜索引擎收录，不能阻止知道链接的人访问，也不能代替访问控制。
- 以后在「回忆相册」里新增的照片只留在本机浏览器，不会上传；清除浏览器数据会清掉。
- 原始照片里可能带有的 EXIF 已在生成 `photos/` 时去除。

## 文件结构

```
.
├── index.html                 页面入口（标题、分享信息、手机适配脚本、样式）
├── assets/
│   ├── index-10397a95.js      打包后的主程序（照片默认相册、文案、全部交互）
│   ├── index-BeE7YxDE.css     样式
│   ├── mobile.js              手机端触控辅助
│   └── mobile.css             手机端样式
├── audio/
│   └── christmas-by-ikson.mp3 背景音乐
├── mediapipe/                 摄像头手势识别引擎（约 21MB，按需加载）
├── photos/                    10 张默认照片
├── start-local.bat            Windows 双击启动本地预览
├── serve.ps1                  本地静态服务器（仅监听 127.0.0.1）
├── robots.txt                 noindex 辅助
├── .nojekyll                  GitHub Pages 可选的 Jekyll 关闭标记
├── LICENSE                    基础模板的 MIT 许可证
├── NOTICE.md                  第三方素材/音乐归属
├── MOBILE.md                  手机端适配说明（来自模板）
└── README.md                  本文件
```

## 致谢与许可

- 原站：[nobody-r/christmas-tree](https://github.com/nobody-r/christmas-tree)（仅发布构建产物，无 README、无明确许可证信息）
- 同款模板：[AshLune/Christmas_Trees](https://github.com/AshLune/Christmas_Trees)（MIT），本项目保留其 `LICENSE`、`NOTICE.md`、`MOBILE.md`
- 背景音乐：Ikson — Christmas（归属见 `NOTICE.md`；公开使用前请确认授权）
- 本项目定制内容：10 张照片、标题、开场文案、首页副标题、`OUR FIRST CHRISTMAS` 和默认相册替换
