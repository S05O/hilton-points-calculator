# Hilton Points Stay Value Calculator (KRW)

A single-file, dependency-free web calculator that answers one question in a hurry:

**"Is paying with Hilton Honors points actually cheaper than paying cash — and by how much?"**

Live: **https://s05o.github.io/hilton-points-calculator/**

Built for Korean travelers: all money is compared in KRW, with live FX for 7 currencies
(USD · KRW · JPY · EUR · GBP · SGD · THB), and every input is a value real Hilton bookings
publish — points per night, cash total, and the price you actually pay per point.

---

## Why it exists

Hotel point blogs usually stop at "1.2 cents per point". That number hides the only thing that
matters to a traveler: *what did I pay to acquire the point, and how many points does this stay
really need?* Hilton's 5th-night-free benefit, long-stay multipliers, and points-buying bonuses
all shift the answer, so the arithmetic is easy to get wrong by hand.

This tool turns the honest version of the calculation into a page you can poke at:

```
paidNights      = nights − floor(nights / 5)        # 5th-night-free
pointsNeeded    = pointsPerNight × paidNights
pointCost       = pointsNeeded × acquisition price per point
valuePerPoint   = cashTotal ÷ pointsNeeded
efficiency      = valuePerPoint ÷ acquisition price # > 1 → points win
shortfall       = max(0, pointsNeeded − points you hold)
buyCost         = shortfall × $0.005 × USD rate     # 100% purchase bonus
```

`BEST` marks the strongest candidate in the comparison board (highest efficiency, ties broken by
absolute savings).

## Features

- **Core math** — points per night × paid nights, cash total, average nightly cash rate, and net
  savings versus cash, recomputed on every keystroke.
- **5th-night-free automation** — paid nights are derived from the stay length (10 nights → 8 paid,
  14 → 12), with quick buttons for `5 nights (4+1)`, `10 nights (8+2)`, `14 nights`.
- **7 currencies with live FX** — rates pulled from `open.er-api.com`; on any failure the calculator
  falls back to built-in static rates and says so, so it never breaks offline or behind a firewall.
  Rates stay manually editable.
- **Maldives presets** — one-tap point values for Amilla, Conrad Rangali, Baros, Hilton Amingiri and
  Niva Velassaru (points only; cash is user-entered, so no scraping and no stale prices).
- **Comparison board** — park up to 5 scenarios side by side (resort, nights, points needed, point
  cost, cash total, net savings, efficiency), with a `BEST` badge, per-item delete, clear-all, and
  `localStorage` persistence across reloads.
- **Points shortfall simulator** — enter the points you hold to see the gap and what it would cost to
  buy the difference at the 100% bonus rate ($0.005/pt).
- **Share text** — one click copies a summary sentence including resort name and shortfall.

## Implementation notes

- **One HTML file, ~78 KB.** No build step, no framework, no CDN, no webfonts. Styles, markup and
  logic live together so the file can be dropped into any static host, opened from `file://`, or
  shipped to a phone.
- **No tracking, no backend.** Nothing leaves the browser except the optional FX request; saved
  scenarios stay in `localStorage`.
- **Mobile first.** Designed at 390 px and verified at 1180 px: no horizontal overflow, 44 px touch
  targets, sticky result bar, and a board that collapses into stacked cards.
- **Verified, not eyeballed.** Two harnesses ship with the design source: a structural check (HTML
  ids, JavaScript syntax, math cases) and a Playwright run that drives the real page in mobile and
  desktop viewports — calculation results, quick buttons, the simulator, board add/BEST/delete/
  5-item limit/reload persistence, currency switching, offline FX fallback, copy text, and links.

## Preset data

Point values were read from live Hilton searches for a **5-night stay, Feb 15–20 2027, 2 adults,
taxes included**:

| Resort | Points per night | Cash (5 nights, at lookup) |
|---|---|---|
| Amilla Maldives | 180,000 | $10,816 |
| Conrad Maldives Rangali | 180,000 | $7,722 |
| Baros Maldives | 180,000 | $6,821 |
| Hilton Maldives Amingiri | 175,000 | $6,395 |
| Niva Velassaru | 140,000 | $3,688 |

Only the point values are prefilled. Cash rates are left to the visitor because they change daily —
prefilling them would mean showing numbers that age badly.

## Run it

Open `index.html` in a browser. That is the whole install.

## 한국어 요약

힐튼 아너스 포인트로 묵는 게 현금 결제보다 얼마나 이득인지 바로 계산하는 **단일 HTML 파일** 도구입니다.

- 1박 포인트 × 결제 박수로 필요 포인트를 계산하고, **5박 4+1**(10박=8박, 14박=12박)을 자동 반영합니다.
- 현금 총액·1박 평균가, 7개 통화(원화 기준) 실시간 환율과 오프라인 기본 환율, 내 포인트 취득 단가를 넣으면 **순 절감액과 효율 배수**가 나옵니다.
- 몰디브 리조트 5곳 포인트 프리셋, 최대 5개까지 담는 **비교함**(BEST 표시, 새로 고침 유지), 보유 포인트 부족분과 100% 보너스 매수 금액 계산을 지원합니다.
- 외부 라이브러리·폰트·빌드 도구 없이 파일 하나로 동작하고, 모바일 390px부터 데스크톱까지 확인했습니다.

만든 곳: **Local FullFillment (LFF)** — [blog.naver.com/fullfill_ment](https://blog.naver.com/fullfill_ment) · [@fullfill_ment](https://www.instagram.com/fullfill_ment/)
