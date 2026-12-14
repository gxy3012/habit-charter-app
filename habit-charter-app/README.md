# 习惯章程 · 双模式部署指南（鸿蒙6/全平台网页版 PWA + 安卓 APK）

本工程一套代码同时支持两种形态，共用同一个 **Supabase 多账号云端数据库**（数据实时互通）：
- **免费网页版（PWA，强烈推荐鸿蒙 6 / iPhone / 电脑使用）**：通过 GitHub Pages 自动发布免费 HTTPS 网址，手机浏览器「添加到桌面」即可像独立 App 一样全屏使用，不走卓易通容器，零折腾。
- **安卓安装包（`.apk`）**：通过 GitHub Actions 云端自动编译，适合普通安卓手机直接安装并开启本地定时提醒。

---

## 第 1 步：配置 Supabase 云端数据库与多账号（约 3 分钟）

1. 访问 [https://supabase.com](https://supabase.com) 注册免费账号，点击 **New Project** 创建项目（区域选 `Singapore` 或 `Northeast Asia` 速度更快）。
2. 点击左侧 **SQL Editor → New Query**，把本文件夹里的 `supabase_setup.sql` 内容完整粘贴进去，点击 **Run** 执行。
3. **（推荐，方便自己和朋友免验证秒注册）** 点击左侧 **Authentication → Providers → Email**，关闭 **Confirm email** 开关并保存。
4. 点击左侧 **Project Settings → API**，复制以下两项：
   - **Project URL**（形如 `https://xxxxxx.supabase.co`）
   - **anon public** Key（一长串 `eyJ...` 字符）
5. 用记事本或 VS Code 打开 `www/index.html`，找到这两行并填入刚才复制的值后保存：
   ```js
   const DEFAULT_SUPABASE_URL = '你的 Project URL';
   const DEFAULT_SUPABASE_ANON_KEY = '你的 anon public key';
   ```

---

## 第 2 步：上传到 GitHub，同时生成网页版与 APK（约 5 分钟）

1. 访问 [https://github.com](https://github.com) 注册免费账号，点击右上角 **+ → New repository** 创建仓库（例如 `habit-charter-app`）。
   - **注意**：如需使用免费的 GitHub Pages 网页版，仓库请选择 **Public（公开）**（代码里只有前端界面和公开的 Supabase `anon key`，用户数据受数据库 RLS 规则严格隔离，别人看不到你的任何记录）。
2. 将本压缩包解压后的全部文件（务必保留 `.github/workflows/` 目录下的两个 `.yml` 文件）上传到 `main` 分支。
3. **开启免费网页版（鸿蒙 6 推荐）**：
   - 进入仓库 **Settings → Pages**，在 **Build and deployment → Source** 下拉框选择 **GitHub Actions**。
   - 回到顶部 **Actions** 标签页，等待 **`Deploy Web App (GitHub Pages)`** 变绿，即可看到你的专属 HTTPS 网址（形如 `https://你的用户名.github.io/habit-charter-app/`）。
4. **获取安卓 `.apk`（可选，给安卓机用）**：
   - 同样在 **Actions** 标签页中，等待 **`Build Android APK`** 变绿（约 3 分钟）。
   - 点进该次构建记录，在底部 **Artifacts** 区域下载 **`habit-charter-android-apk`**，解压得到 **`app-debug.apk`**。

---

## 第 3 步：在鸿蒙 6、安卓和电脑上使用

- **华为鸿蒙 6（推荐方式）**：用系统自带的 **华为浏览器** 打开上面的 GitHub Pages 网址 → 点击菜单选择 **「添加到桌面」**。以后点桌面图标直接全屏启动，点右上角 **「账号/云同步」** 注册登录即可。晚上 11 点断电等固定时间点，建议直接用鸿蒙自带的**闹钟或日历**设每天重复提醒，比第三方推送更稳更省电。
- **普通安卓手机**：既可以直接打开网页版添加到桌面，也可以直接安装 `app-debug.apk`，并在右上角 **铃铛图标** 里开启 App 每日本地定时提醒（建议把应用省电策略设为“无限制”）。
- **电脑端**：直接用 Chrome / Edge 打开同一个网址并登录同一邮箱账号，手机与电脑数据实时同步。
- **分享给朋友**：直接把网页链接（或 `.apk`）发给朋友，他们注册自己的邮箱账号后，可以点右上角 **设置图标** 自定义自己的起始日期和 2 条铁律，彼此数据完全隔离。
