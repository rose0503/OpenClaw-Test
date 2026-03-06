---
name: daily-news-vn
description: Daily news briefing — gold prices, BTC, Vietnam/world headlines, and ReactJS/NextJS/TanStack tech updates
---

# Daily News Briefing Skill

When the user asks for "tin tức hôm nay", "bản tin", "/news", or when triggered automatically,
perform the following steps using available browser and web tools:

## 1. Gold Prices (Vietnam)
- Search Google for "giá vàng SJC hôm nay"
- Extract buy/sell prices for SJC gold
- Preferred sources: giavang.net, sjc.com.vn, or Google featured snippet

## 2. Bitcoin (BTC) Price
- Search for "BTC price today USD"
- Extract current price (USD) and 24h change (%)
- Preferred sources: CoinGecko, CoinMarketCap, or Google

## 3. Vietnam Domestic News
- Search for "tin tức nổi bật hôm nay Việt Nam"
- List 3–5 most prominent headlines
- Preferred sources: vnexpress.net, tuoitre.vn, dantri.com.vn

## 4. World News
- Search for "world news today" or "tin quốc tế hôm nay"
- List 3–5 most important headlines
- Preferred sources: Google News, Reuters, BBC

## 5. Tech News — ReactJS / NextJS / TanStack
- Search for: "ReactJS news latest", "NextJS updates", "TanStack news"
- Check official blogs and GitHub releases:
  - https://react.dev/blog
  - https://nextjs.org/blog
  - https://tanstack.com/blog
- Include articles or updates from the past 24–48 hours
- Additional sources: Dev.to, Reddit r/reactjs, X (Twitter)

## Response Format

Always respond in Vietnamese using this format:

```
📰 **BẢN TIN NGÀY [DD/MM/YYYY]**

💰 **GIÁ VÀNG**
- SJC: Mua [price] — Bán [price]
- Biến động: [up/down amount]

₿ **BITCOIN**
- Giá: $[price] USD
- 24h: [+/-]%

🇻🇳 **TIN TRONG NƯỚC**
1. [Headline] — [Brief summary]
2. ...

🌍 **TIN QUỐC TẾ**
1. [Headline] — [Brief summary]
2. ...

⚛️ **TIN CÔNG NGHỆ (React/Next/TanStack)**
1. [Headline] — [Brief summary]
2. ...

---
_Nguồn: [list sources]_
_Cập nhật lúc: [time]_
```
