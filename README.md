# 厦门行程 · 三人同步版（GitHub Pages + Supabase）

三个人打开同一个链接，行程 / 穿搭 / 开销 / 汇率 / 任务实时同步，不用装 App、不用 Muse。
数据存在 Supabase 免费数据库里，网页托管在 GitHub Pages（也免费）。

文件说明：

- `index.html` — App 本体（单文件，不用打包）
- `config.js` — 填 Supabase 地址、key 和三人口令的地方
- `supabase-setup.sql` — 一次性建表脚本

---

## 第一步：建 Supabase 数据库（约 5 分钟，手机浏览器也能做）

1. 打开 https://supabase.com ，用 GitHub 或邮箱注册/登录。
2. 点 **New project**，名字随便填（如 `xiamen-trip`），数据库密码随便设一个并记下来（之后基本用不到），Region 选离马来西亚近的 **Southeast Asia (Singapore)**，点 Create，等它建好（约 1 分钟）。
3. 左侧菜单点 **SQL Editor** → **New query**，把 `supabase-setup.sql` 的全部内容贴进去，点 **Run**。看到 Success 就好（只需跑一次）。
4. 左侧菜单点 **Settings（齿轮）→ API**，记下两个值：
   - **Project URL**（形如 `https://abcdefgh.supabase.co`）
   - **anon public** 那把 key（很长一串，以 `eyJ` 开头）。注意不要拿 `service_role` 那把。

## 第二步：填 config.js

打开 `config.js`，把三个 TODO 换掉：

```js
SUPABASE_URL: "https://你的项目.supabase.co",
SUPABASE_ANON_KEY: "eyJ...(anon public 那把)",
PASSCODE: "你们三个人约定的口令",
```

没填之前网页也能开，但会显示「未连接同步数据库（本地模式）」，改动只存自己手机。

## 第三步：上 GitHub Pages

1. 打开 https://github.com 注册/登录，右上角 **+ → New repository**，名字如 `xiamen-trip`，选 **Public**（免费版 Pages 需要公开仓库），点 Create。
2. 在仓库页面点 **uploading an existing file**（或 Add file → Upload files），把 `index.html`、`config.js`、`supabase-setup.sql`、`README.md` 四个文件拖进去，点 **Commit changes**。
   - 手机上：用浏览器打开 github.com 同样可以上传；文件先存在手机里即可。
3. 仓库顶部 **Settings → Pages**，Source 选 **Deploy from a branch**，Branch 选 `main`、文件夹 `/ (root)`，点 Save。
4. 等 1–2 分钟，刷新 Pages 设置页，会出现链接，形如 `https://你的用户名.github.io/xiamen-trip/`。

## 第四步：分享给同行的人

把 **链接 + 口令** 发给 ajie / leemin / weeking（按实际谁发给谁）。三个人都打开、输对口令，之后谁记开销、改行程、勾任务，其他人手机上会实时更新。建议都把链接加到手机主屏幕，像 App 一样用。

---

## 同步原理与注意

- 整份数据（行程/穿搭/开销/汇率/任务）存在 Supabase 的一张表 `trip_state` 里的一行 JSON。任何人改动后自动保存，其他人通过实时推送立刻收到。
- **最后保存的为准**（last-write-wins）：三个人别在同一秒改同一笔，正常错开用完全没问题。
- 口令只是防「随手打开链接的人」的 casual 隐私，懂技术的人能绕过；真正的控制是数据库的 RLS 政策。当前政策允许持有 anon key 的人读写这一行数据，所以**链接和口令只发给同行三人，别公开转发**。行程里没有身份证号等敏感信息，风险可控。
- 仓库是 Public 的，`config.js` 里的 anon key 会被看到——这是 Supabase 前端 App 的正常用法（anon key 本来就是给浏览器用的），靠 RLS 政策兜底；但更不要把 `service_role` key 放进任何文件。
- 照片/收据会压缩后存进数据里（每张约几百 KB），别传太多大图，够用即可。
- 天气：出发前约两周内自动显示厦门实时预报（中午/晚上温度+降雨概率），之前显示 2 月气候参考。
- 汇率默认 ¥1 ≈ RM0.62453（2026-12-21），汇率页可一键更新或手动改。
