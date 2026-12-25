---
title: 'How to read a quiet price rise: the numbers vendors change without saying so'
description: 'A price rise rarely arrives as an email. Gemini 3.8 Flash is quoted at an introductory rate that ends on 31 December and doubles on 1 January, stated once in the model guide and printed twice on the pricing page. Four shapes to look for, worked through on Google''s own pages and Kling''s membership page, all read on 18 December 2026.'
lede: 'The price rises that get noticed arrive with an email and a paragraph of apology. The ones that cost you money arrive as an introductory rate with an end date, a second number in the same cell, or a unit nobody budgets. Gemini 3.8 Flash is quoted that way today: $0.75 per million input tokens until 31 December, $1.50 after, and the doubling lands in 13 days.'
source_note: 'Gemini API pricing, the Gemini 3.8 Flash model guide, Google Cloud text-to-speech and Kling membership pages, all read on 18 December 2026'
summary: 'Gemini 3.8 Flash is quoted at an introductory rate that doubles on 1 January. Four shapes a quiet rise takes, and what the doubling costs on a real job.'
card_summary: 'Gemini 3.8 Flash doubles on 1 January 2027, from an introductory rate with a stated end date. The four shapes a quiet price rise takes, the arithmetic on one real workload, and the phrases worth searching for on any pricing page.'
section: 'Tech news'
date: 2026-12-18T11:00
read_time: 8
image: 'assets/shots/gemini-3-8-flash-price-change.webp'
image_alt: 'Gemini 3.8 Flash pricing table showing input tokens at $0.75 through December 31, 2026 and $1.50 starting January 1, 2027, with output at $3.75 and $7.50'
image_w: 1200
image_h: 1416
---
<figure class="shot">
  <img src="../assets/shots/gemini-3-8-flash-price-change.webp" alt="Gemini 3.8 Flash pricing table showing input tokens at $0.75 through December 31, 2026 and $1.50 starting January 1, 2027, with output at $3.75 and $7.50" width="1200" height="1416" loading="lazy" decoding="async">
  <figcaption>Gemini 3.8 Flash, Standard tier, at ai.google.dev/gemini-api/docs/pricing, captured 18 December 2026. Both prices are printed in the same cell, separated by a date. Screenshot from Google's documentation, not from a billing account.</figcaption>
</figure>

<h2 id="the-page">The rise that is printed in two places</h2>
<p>Google's Gemini API pricing page, read on 18 December 2026, prices Gemini 3.8 Flash in two columns inside one cell. Input tokens are $0.75 per million through December 31, 2026, and $1.50 per million starting January 1, 2027. Output tokens go from $3.75 to $7.50. Context caching goes from $0.075 to $0.15 per million tokens, and cache storage from $0.50 to $1.00 per million tokens per hour. Every one of those is a doubling, on a date, in a table.</p>
<p>Google did say so, once, and the wording is worth reading closely. The What's new page for the model carries a bullet that reads: "Introductory pricing: Gemini 3.8 Flash is available at introductory pricing through December 31, 2026, with standard pricing taking effect January 1, 2027." The same page then repeats the whole table with both prices in it. So the information is public, in the place a developer reads on the day they adopt the model.</p>
<p>The word doing the work is "introductory". It tells you the rate you are quoted is temporary, and it gives the date it ends, in the same sentence. What makes the rise quiet is not that nobody mentioned it. It is that it was mentioned once, at the start, on a launch page you have no reason to open again, and the number in your own notes from that day is the low one.</p>
<p>That is the practical rule the rest of this article builds on: budget at the standard rate, not the introductory one. If the project only works at the launch price, it does not work, because the launch price has a date on it.</p>
<p>The same page carries a second change with a different date and a different shape. From January 12, 2027, cache writes on all Gemini 4 models cost 1.25 times your service tier's base input rate. The note says prompt caching becomes more predictable in exchange, with a default minimum five-minute lifetime for the 95% read discount, and that you can opt out of cache writes ahead of time. That is a rise inside a benefit, which is the hardest kind to notice.</p>
<p>Two things are worth noticing about the first one. The dated clause is per row, not per page: Gemini 4 Neon and Gemini 4 Carbon carry no such clause today, so this is one model moving, not the table. And the row that moves most in percentage terms is the smallest number on the page. Cache storage goes from half a dollar to a dollar per million tokens per hour, which reads like nothing until you multiply by hours.</p>

<h2 id="shapes">Four shapes a quiet rise takes</h2>
<p>Once you know what to look for, most of them are visible on a pricing page in under a minute. These four cover almost everything I have had to re-budget for.</p>

<h3>The dated cell</h3>
<p>Two numbers, one cell, two dates: "through December 31, 2026" and "starting January 1, 2027". This is the most honest form, because both numbers are printed and neither is hidden. It is also the easiest to miss, because the eye stops at the first number and treats it as the price.</p>

<h3>The discount that expires</h3>
<p>Kling's membership page, read on 18 December 2026, prints the Standard plan as "$6.99 / 1st mo" and then, in smaller type, "Then $8.8/month", with 660 credits a month. The same page prints "100 Credits = $1.06", which is the first-month figure. At renewal the same 100 credits cost $1.33. Nothing on the page is false. The rise lives in the gap between the number you read and the number you pay, and the page states it twice if you read both lines.</p>

<h3>The preview price becoming list</h3>
<p>Google Cloud's text-to-speech pricing page, read the same day, lists Gemini 3.8 Flash TTS twice: "(Preview) through December 31, 2026" at $0.50 per million text tokens and $9.00 per million audio tokens, then "(Preview) starting January 1, 2027" at $1.00 and $18.00. Flash-Lite TTS goes from $6.00 to $12.00 on the same date. A preview price is a loan. The word "preview" is the notice, and it sits next to the number.</p>

<h3>The multiplier on a unit you do not watch</h3>
<p>The Gemini 4 cache-write change is the purest example: 1.25 times your base input rate, from 12 January 2027. You budget the tokens you send. Nobody budgets a multiplier on a write, and a 25% rise on a line you were not tracking costs more than a 100% rise on one you were.</p>

<h2 id="what-it-costs">What a doubling costs on a real job</h2>
<p>Percentages hide scale, so here is the arithmetic on one workload. The assumptions are mine and they are printed: a summarising service that runs 500 documents a month, 10,000 input tokens each and 800 output tokens each. That is 5 million input tokens and 400,000 output tokens a month, before caching.</p>
<div class="table-wrap">
  <table>
    <caption>One month of summarising, Gemini 3.8 Flash Standard rates, before and after 1 January 2027</caption>
    <thead><tr><th>Line</th><th class="num">Today</th><th class="num">From 1 Jan</th></tr></thead>
    <tbody>
      <tr><td>5M input at $0.75, then $1.50</td><td class="num">$3.75</td><td class="num">$7.50</td></tr>
      <tr><td>0.4M output at $3.75, then $7.50</td><td class="num">$1.50</td><td class="num">$3.00</td></tr>
      <tr><td>Total per month</td><td class="num">$5.25</td><td class="num">$10.50</td></tr>
      <tr><td>Per document</td><td class="num">$0.0105</td><td class="num">$0.021</td></tr>
    </tbody>
  </table>
</div>
<p>The rise is $5.25 a month, and it is a hundred percent. Both statements are true and only one of them matters, which is why the percentage on its own is a bad way to read a price change. At 50,000 documents the same rise is $525 a month, and that is the scale where someone notices.</p>
<p>What the doubling does change is the comparison. Gemini 4 Carbon, on the same page and with no dated clause, is $4.00 input and $20.00 output. The same job on Carbon is $20.00 plus $8.00, so $28.00 a month. Before 1 January, Flash is 5.3 times cheaper than Carbon for this work. After, it is 2.7 times cheaper. Flash does not become expensive. It stops being the obvious default, and that is the decision a quiet rise actually changes.</p>
<p>Caching is where the arithmetic turns. If four of the five million input tokens come from cache, the input line is 1M at the full rate plus 4M at the cache read rate: $0.75 plus $0.30 today, $1.50 plus $0.60 after. The storage line is the one to sit with. Five million tokens held for one hour is five million-token-hours at $0.50, so $2.50 today and $5.00 after. Held continuously for a month, 720 hours, the same cache is $1,800 today and $3,600 after. Most teams keep a cache for minutes, not a month. The number scales with hours, so the hours are the thing to check.</p>

<h2 id="phrases">The phrases worth searching for</h2>
<p>Every quiet rise I have found was announced by one of a handful of phrases, sitting next to the number rather than in a blog post. On any pricing page, search the text for these:</p>
<ul>
  <li>"through" and "starting", followed by a date. Both numbers are usually on the page.</li>
  <li>"then", "first month", "introductory", "one-time". The discount is the headline; "then" is the price.</li>
  <li>"preview". A preview price is temporary by definition, and the real one is often printed beside it.</li>
  <li>"per hour", "per 1,000 requests", "per seat", "subject to". These are the units that scale while you are not looking.</li>
  <li>"up to". A cap is not a price, and the cap can move without the price moving.</li>
</ul>
<p>One search for the next calendar year, "2027" on a page you read in December, finds every dated change in about ten seconds. That is the whole trick.</p>

<h2 id="what-i-would-do">What I would do before 1 January</h2>
<p>Record the rate you are actually billed, with its unit and the date you read it. Not the plan price, the unit: dollars per million input tokens, dollars per million audio tokens, dollars per million-token-hour. A number without its unit cannot be compared with the page in three months, and the page is where the change will appear.</p>
<p>Budget at the standard rate from the first day. An introductory rate is a discount with an end date, and the number that matters for a decision that lasts a year is the one after the window, not the one on the launch page.</p>
<p>Then recompute the one workload that carries the bill, not the whole invoice. The table above took five minutes and settled the only question that mattered: whether to move this work to another model before January, or leave it and pay double.</p>
<p>Check the retention and storage lines separately from the usage lines, because they are billed in different units and they scale with time rather than volume. And read the opt-out sentence if there is one. Google's note says you can opt out of cache writes ahead of time, which is a decision with a deadline attached.</p>
<p>Then put the effective date in a calendar and read the page again that week. A dated cell can be re-dated. The number you check in December is not a promise about March.</p>

<ol class="sources">
  <li>Gemini Developer API pricing, Gemini 3.8 Flash rates and the Gemini 4 caching note: <a href="https://ai.google.dev/gemini-api/docs/pricing" rel="nofollow noopener">ai.google.dev pricing</a></li>
  <li>What's new in Gemini 3.8 Flash, the introductory pricing bullet and the same rate table: <a href="https://aistudio.google.com/docs/whats-new-gemini-3.8" rel="nofollow noopener">aistudio.google.com model guide</a></li>
  <li>Google Cloud Text-to-Speech pricing, Gemini 3.8 Flash TTS and Flash-Lite TTS: <a href="https://cloud.google.com/text-to-speech/pricing" rel="nofollow noopener">cloud.google.com pricing</a></li>
  <li>Kling AI membership plans, Standard and Pro renewal prices: <a href="https://app.klingai.com/global/membership/membership-plan" rel="nofollow noopener">app.klingai.com membership</a></li>
</ol>
<p class="sources">All four pages read on 18 December 2026, in US dollars. The monthly workload, the document sizes and the cache retention are stated assumptions, not vendor figures; change any of them and the totals move proportionally. Token counts are the vendors' own billing units. Prices change; read the page before you commit a budget to it.</p>
