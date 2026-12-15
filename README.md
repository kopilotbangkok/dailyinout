# ဝင်ငွေ / ထွက်ငွေ မှတ်တမ်း

Static web app (build မလို) + Supabase (Google login + database) + GitHub + Cloudflare Pages သို့မဟုတ် Render။

## 1. Supabase
1. New project ဖန်တီးပါ။
2. **SQL Editor** ထဲမှာ `schema.sql` ကို run ပါ (ဒေတာကို ကိုယ်ပိုင် account တစ်ခုချင်းစီသာ မြင်ရအောင် RLS ပါပြီးသား)။
3. **Authentication > Providers > Google** ကို ဖွင့်ပါ။ Google Cloud Console မှာ OAuth Client (Web) ဖန်တီးပြီး Supabase က ပြတဲ့ callback URL ကို "Authorized redirect URI" မှာ ထည့်၊ Client ID/Secret ကို Supabase မှာ ဖြည့်ပါ။
4. **Authentication > URL Configuration** မှာ Site URL နဲ့ Redirect URLs ထဲ deploy လုပ်မယ့် လိပ်စာ (ဥပမာ `https://your-app.pages.dev`) ကို ထည့်ပါ။
5. **Project Settings > API** က Project URL နဲ့ anon key ကို `config.js` ထဲ ဖြည့်ပါ။

## 2. GitHub
Repo အသစ်ဖွင့်ပြီး ဒီ folder ထဲက ဖိုင်အားလုံး (`index.html`, `config.js`, `fonts/`, `schema.sql`, `README.md`) ကို upload/push ပါ။

## 3. Deploy (တစ်ခုရွေး)
**Cloudflare Pages:** Workers & Pages > Create > Pages > GitHub repo ရွေး။ Framework: None၊ Build command: ဗလာ၊ Output directory: `/`။

**Render:** New > Static Site > GitHub repo ရွေး။ Build command: ဗလာ၊ Publish directory: `.`

Deploy ပြီးရင် ရလာတဲ့ URL ကို Supabase ရဲ့ Redirect URLs ထဲ ထည့်ဖို့ မမေ့ပါနဲ့။
