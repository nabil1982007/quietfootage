---
title: 'A $20 chat plan against the same month on the API: where the break-even sits'
description: 'Three chat plans cost about $20 a month. Priced on the same vendor''s API, with the assumptions printed, the break-even lands at about 15 exchanges a working day for ChatGPT Plus, 24 for Claude Pro on the model it includes, and 28 for Google''s. The arithmetic, plan by plan, read on 19 December 2026.'
lede: 'A $20 chat plan is not a discount on the API, and the API is not a cheaper version of the plan. They are two prices for the same tokens with different shapes: one flat, one metered. Run the same working day through both and the line where they cross is about 15 exchanges for ChatGPT Plus, 24 for Claude Pro on the model it includes, and 28 for Google AI Pro.'
source_note: 'ChatGPT, Claude and Google AI plan pages, and the three API pricing pages, all read on 19 December 2026'
summary: 'A $20 chat plan or the same month on the API? With the assumptions printed, the break-even is about 15 exchanges a working day on ChatGPT Plus, 24 on Claude Pro, and 28 on Google''s.'
card_summary: 'Three $20 chat plans priced against their own APIs: the break-even at 15 exchanges a working day for ChatGPT Plus, 24 for Claude Pro, 28 for Google AI Pro, and what caching and a cheaper model do to the line.'
section: 'AI tools'
date: 2026-12-19T21:20
read_time: 8
image: 'assets/shots/claude-pro-plan-card.webp'
image_alt: 'Claude Pro plan card showing $17 per month with the annual subscription and $20 if billed monthly'
image_w: 1100
image_h: 1045
---
<figure class="shot">
  <img src="../assets/shots/claude-pro-plan-card.webp" alt="Claude Pro plan card showing $17 per month with the annual subscription and $20 if billed monthly" width="1100" height="1045" loading="lazy" decoding="async">
  <figcaption>Claude Pro at anthropic.com/pricing, captured 19 December 2026: $17 a month on the annual subscription, $20 if billed monthly, with usage limited "every 5 hours and every week", and Fable listed as "paid with usage credits". Screenshot from Anthropic's site, not from an account.</figcaption>
</figure>

<h2 id="plans">Three plans, and the model each one includes</h2>
<p>All three vendors sell a plan at about $20 and give it a name. All three publish per-token prices for the models the plan gives you. Read on 19 December 2026, this is what they say:</p>
<div class="table-wrap">
  <table>
    <caption>Chat plans and the API price of the model each one includes, per 1M tokens, read 19 December 2026</caption>
    <thead><tr><th>Plan</th><th>Model</th><th class="num">Per month</th><th class="num">$ in / out</th></tr></thead>
    <tbody>
      <tr><td>ChatGPT Plus</td><td>GPT-6.3</td><td class="num">$20</td><td class="num">$8 / $40</td></tr>
      <tr><td>Claude Pro</td><td>Opus 5.5</td><td class="num">$20</td><td class="num">$4 / $20</td></tr>
      <tr><td>Google AI Pro</td><td>Gemini Neon</td><td class="num">$19.99</td><td class="num">$3 / $15</td></tr>
    </tbody>
  </table>
</div>
<p>Claude Pro is $17 a month if you pay for a year up front, $200, and $20 monthly. ChatGPT also sells a $8 Go plan and Google an AI Plus at $4.99, but neither includes the top model, so neither is the comparison here.</p>
<p>Claude's row needs one word of explanation, because it is the place where the plan and the API look most alike and are not. Fable 5.2, the $8/$40 model, is not part of the Pro subscription. Anthropic's own pricing page marks Fable as "Usage credits" on Pro and "50% of weekly limits" on Max, and its help centre says the same in longer form: on Pro, the Fable models "aren't included in your plan's usage limits" and "run on pay-as-you-go usage credits from the start". Opus 5.5 is the strongest model the $20 does include, at $4 in and $20 out, so that is the row above and the number used below.</p>

<h2 id="day">What a working day actually sends</h2>
<p>A chat message is not one message. Every turn resends the conversation so far, plus whatever instructions the app puts in front of it. So the cost of a conversation grows faster than the number of things you type.</p>
<p>The model I am using, with every assumption printed: a 2,000-token block of instructions and tool definitions, a 150-token message from you, a 400-token reply, and the whole history re-sent on every turn. Twenty exchanges is a solid working day.</p>
<div class="table-wrap">
  <table>
    <caption>Tokens sent in one day, at the assumptions above, before caching</caption>
    <thead><tr><th>Exchanges</th><th class="num">Input tokens</th><th class="num">Output tokens</th></tr></thead>
    <tbody>
      <tr><td>10</td><td class="num">46,250</td><td class="num">4,000</td></tr>
      <tr><td>20</td><td class="num">147,500</td><td class="num">8,000</td></tr>
      <tr><td>30</td><td class="num">303,750</td><td class="num">12,000</td></tr>
    </tbody>
  </table>
</div>
<p>Twenty exchanges send 147,500 input tokens, not the 3,000 you typed. That gap is the whole reason a flat $20 can be a bargain or a subsidy depending on how you use it, and it is the first thing to check before deciding which side of the line you are on.</p>

<h2 id="arithmetic">The same month, priced three ways</h2>
<p>Now the same days at the API rates in the first table, over 20 working days a month.</p>
<div class="table-wrap">
  <table>
    <caption>One month of the same use, 20 working days, at each vendor's API rates, before caching</caption>
    <thead><tr><th>Per day</th><th class="num">OpenAI</th><th class="num">Claude</th><th class="num">Google</th></tr></thead>
    <tbody>
      <tr><td>5</td><td class="num">$4.20</td><td class="num">$2.10</td><td class="num">$1.57</td></tr>
      <tr><td>10</td><td class="num">$10.60</td><td class="num">$5.30</td><td class="num">$3.97</td></tr>
      <tr><td>15</td><td class="num">$19.20</td><td class="num">$9.60</td><td class="num">$7.20</td></tr>
      <tr><td>20</td><td class="num">$30.00</td><td class="num">$15.00</td><td class="num">$11.25</td></tr>
      <tr><td>30</td><td class="num">$58.20</td><td class="num">$29.10</td><td class="num">$21.83</td></tr>
    </tbody>
  </table>
</div>
<p>The Claude column is half the OpenAI one, because Opus 5.5 is $4 in and $20 out against $8 and $40 for GPT-6.3. Google's is cheaper again, because Gemini 4 Neon is $3 and $15. If you want Fable in the comparison at all, price it at $8 in and $40 out, the same as the OpenAI flagship, and add it on top of the $20 subscription, because that is how it is charged on Pro.</p>

<h2 id="breakeven">Where the break-even sits</h2>
<p>At the flagship rate of $8 in and $40 out, the API month crosses $20 at about 15 exchanges a working day. Below that, the API is cheaper. Above it, the plan is. Another way to read it: at 20 exchanges a day the API month is $30, so the $20 plan pays for itself after 13 working days.</p>
<p>Claude Pro's line sits further out, at about 24 exchanges a day, because the model the plan includes is half the price of a flagship. At 20 exchanges a day Opus is $15.00 a month on the API against the $20 plan, so a moderate user is still better off paying per token. Pay the year up front at $17 and the line comes in to about 21.6 exchanges a day.</p>
<p>On Google's rates the line sits at about 28 exchanges a day, because Neon is less than half the price of the other two flagships. At 20 exchanges a day the API month is $11.25 against a $19.99 plan, so the plan only wins for a heavy user.</p>
<p>The annual discount on Claude is small in cash and not small in the arithmetic: 15% off the price moves the break-even by about 10%.</p>
<p>All three lines assume the plan and the API give you the same model and the same quality. They do not, quite: the plan wraps the model in an app, and the API gives you the model and nothing else. On Claude the difference is sharper than that. The subscription's flagship, Fable 5.2, is the one model the $20 does not cover, so the comparison above is already the generous version: it uses the best model you can actually use inside the fee.</p>

<h2 id="changes">Three things that move the line</h2>
<h3>Caching the instructions</h3>
<p>The 2,000-token block at the front of every request is the same every time, and every vendor prices cached input at a fraction of fresh input. On GPT-6.3 cached input is $0.40 per million against $8.00. Cache that block and the 20-exchange day falls from $1.50 to $1.20, the month from $30.00 to $23.92, and the break-even moves out to 16.7 working days. Real caching of a changing history saves less than that, because the history is not identical between turns.</p>
<h3>A cheaper model</h3>
<p>If the flagship is not the point, the API wins by a distance. At the same 20 exchanges a day: gpt-6.1-terra at $1 and $5 is $3.75 a month, Claude Sonnet 5.5 at $2 and $10 is $7.50, Gemini 3.8 Flash at $0.75 and $3.75 is $2.81. The break-even for those against a $20 plan is 36 to 63 exchanges a day, which is more than most people type.</p>
<h3>A heavier day</h3>
<p>Thirty exchanges a day is $58.20 a month at flagship rates, three times the plan. That is the case where the flat price is doing real work, and also the case where the plan's own limits start to matter.</p>

<h2 id="included">What the plan includes that the API does not</h2>
<p>The plan buys an application: chat history, memory, file uploads, voice, image generation, deep research, a phone app, and no key to manage. The API buys tokens. Everything else in that list is work you do yourself or pay someone else for.</p>
<p>The plan also has caps, and they are printed. Claude Pro's card says usage is limited "every 5 hours and every week", and lists "Fable, paid with usage credits". That is not a cap that bites past a point: on Pro, Anthropic's help centre says the Fable models "aren't included in your plan's usage limits" and "run on pay-as-you-go usage credits from the start", with the same rule for standard seats on Team and Enterprise. Max, Ultra and premium seats are different: there Fable is part of the plan, up to half the weekly limit. ChatGPT Plus promises "expanded messages and uploads" without a number. A cap is not a price, but it decides whether a heavy user gets through the month on the flat fee at all, and on Claude Pro the top model is outside the fee entirely.</p>
<p>The API's equivalent risk is the bill. There is no ceiling, and the arithmetic above shows why: the second half of a long conversation costs more than the first, because the first half is resent.</p>

<h2 id="what-i-would-do">What I would do</h2>
<p>Count your exchanges for one week before deciding. Not messages, exchanges: one question and one answer. If you are above about 15 a day on the OpenAI flagship, or above about 24 on Opus inside Claude Pro, the $20 plan is the cheaper side, and the gap widens the heavier you are. If you are under 10, the API is cheaper, and at 5 exchanges a day it is a fraction of the price.</p>
<p>Then check which model you actually need. A lot of everyday work does not need the $8/$40 flagship, and on a mid-tier model the API stays cheaper until you are at 36 to 63 exchanges a day. Paying $20 for access to a flagship you use twice a week is the worst of both. And if the model you want on Claude is Fable, the subscription is not a route to it: you pay API rates for it on Pro either way, so compare Fable against the API alone, not against the plan.</p>
<p>The other side of the same line is worth saying plainly. Two exchanges a day for a month is $1.42 of flagship tokens. Five a day is $4.20. If that is how you use a chat plan, you are paying $20 for about a fifth of what the plan costs, and the thing you are really buying is the app, the memory and the convenience of not managing a key.</p>
<p>And decide what the app is worth to you separately from the tokens. If you need images, voice, deep research and a phone app, the plan bundles them and the API prices them one by one. If you are building something that runs on its own, the API is the only one of the two that can.</p>

<ol class="sources">
  <li>ChatGPT plans and prices: <a href="https://openai.com/chatgpt/pricing/" rel="nofollow noopener">openai.com/chatgpt/pricing</a></li>
  <li>OpenAI API rates, gpt-6.3-astra, gpt-6.1-terra, cached input: <a href="https://platform.openai.com/docs/pricing" rel="nofollow noopener">platform.openai.com pricing</a></li>
  <li>Claude plans, Pro, Max and the Fable row: <a href="https://claude.com/pricing" rel="nofollow noopener">claude.com/pricing</a></li>
  <li>Which Claude models are included in which plan, and Fable on Pro: <a href="https://support.claude.com/en/articles/15424964-claude-fable-models-on-your-plan" rel="nofollow noopener">support.claude.com, Claude Fable models on your plan</a></li>
  <li>Claude API rates, Opus 5.5, Fable 5.2 and Sonnet 5.5: <a href="https://docs.anthropic.com/en/docs/about-claude/pricing" rel="nofollow noopener">docs.anthropic.com pricing</a></li>
  <li>Google AI plans, AI Plus, Pro and Ultra: <a href="https://gemini.google/subscriptions/" rel="nofollow noopener">gemini.google/subscriptions</a></li>
  <li>Gemini API rates, Neon and 3.8 Flash: <a href="https://ai.google.dev/gemini-api/docs/models/gemini-4-neon" rel="nofollow noopener">ai.google.dev Neon</a> and <a href="https://ai.google.dev/gemini-api/docs/pricing" rel="nofollow noopener">ai.google.dev pricing</a></li>
</ol>
<p class="sources">All pages read on 19 December 2026, in US dollars, at standard tier and short context. The message sizes, the 2,000-token instruction block, the reply length and the 20 working days are stated assumptions, not vendor figures; change any of them and the totals move. Token counts are the vendors' own billing units. Prices change; check the page before you commit to either side.</p>
