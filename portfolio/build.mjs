// 환경변수를 읽어 방명록이 쓰는 config.js 를 만듭니다.
// 내 컴퓨터: node portfolio/build.mjs (.env.local 사용) / Vercel: 배포할 때 자동 실행
import { existsSync, writeFileSync } from "node:fs";
import { fileURLToPath } from "node:url";

const envFile = fileURLToPath(new URL("../.env.local", import.meta.url));
if (existsSync(envFile)) process.loadEnvFile(envFile);

const url = (process.env.SUPABASE_URL || "").trim().replace(/\/+$/, "");
const key = (process.env.SUPABASE_PUBLISHABLE_KEY || "").trim();

if (!/^https:\/\/\S+$/.test(url)) {
  console.error("SUPABASE_URL 환경변수가 없거나 https 주소가 아닙니다.");
  process.exit(1);
}
// config.js 는 누구나 볼 수 있으므로 공개용 키가 아니면 만들지 않음
if (!key.startsWith("sb_publishable_")) {
  console.error("SUPABASE_PUBLISHABLE_KEY 환경변수가 없거나 공개용(sb_publishable_) 키가 아닙니다.");
  process.exit(1);
}

writeFileSync(new URL("./config.js", import.meta.url), `window.GUESTBOOK = ${JSON.stringify({ url, key })};\n`);
console.log("config.js 생성 완료");
