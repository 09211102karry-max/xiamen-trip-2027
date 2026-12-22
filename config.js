// ===== 同步配置（照 README 填，填完保存即可）=====
// TODO: 在 Supabase 项目 Settings → API 里复制下面两个值
window.APP_CONFIG = {
  SUPABASE_URL: "TODO_填你的_SUPABASE_URL",        // 例：https://abcdefgh.supabase.co
  SUPABASE_ANON_KEY: "TODO_填你的_ANON_KEY",       // 例：eyJhbGciOi...（anon public 那把）
  // TODO: 三个人约定的口令，打开网页先输口令才进得去（例："xiamen2027"）
  // 注意：这只是防随手打开的 casual 隐私，真正的控制是 Supabase 的 RLS 政策（见 README）。
  PASSCODE: "TODO_改成你们的口令",
  ROW_ID: "xiamen-2027" // 数据库里存整份行程的那一行 id，不用改
};
