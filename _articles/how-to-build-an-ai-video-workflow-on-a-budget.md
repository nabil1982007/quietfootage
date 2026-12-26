---
title: 'How to build an AI video workflow on a budget'
description: 'Six steps that decide what an AI video costs before you generate anything: the delivery tier, the takes, the free allowance and the plan you buy. Every figure from the vendors'' own pages, read on 26 December 2026.'
lede: 'A budget video workflow is not a cheaper tool. It is an order of operations: decide the delivery tier first, count the takes before the clips, and keep the expensive step until last. Get those three right and the same video costs a fifth of what it costs done in the obvious order.'
source_note: 'Runway plan and credit prices, and Google''s Gemini API video token rates, both read on 26 December 2026'
summary: 'The same ten-clip video costs $3.50 on the Gemini API at 720p and $14.40 in Runway credits at Standard. The order you work in decides which of those you pay, and retakes decide the rest.'
card_summary: 'Six steps that set the price before you generate anything: delivery tier, takes, free allowance, and which plan you actually need.'
section: 'AI Workflows & Practical Guides'
date: 2026-12-26T01:30
read_time: 8
image: 'assets/shots/runway-plans-2026-12-26.webp'
image_alt: 'Runway pricing cards showing Free with 125 one-time credits, Standard at $15 or $12 a month with 625 credits, Pro at $35 or $28 with 2,250 credits, and Max at $95 or $76 with 9,500 credits'
image_w: 1100
image_h: 336
---
<figure class="shot">
  <img src="../assets/shots/runway-plans-2026-12-26.webp" alt="Runway pricing cards showing Free with 125 one-time credits, Standard at $15 or $12 a month with 625 credits, Pro at $35 or $28 with 2,250 credits, and Max at $95 or $76 with 9,500 credits" width="1100" height="336" loading="lazy" decoding="async">
  <figcaption>Runway's plan cards at runwayml.com/pricing, captured 26 December 2026. The struck figures are the monthly price and the solid ones are the yearly price: Standard $15 or $12, Pro $35 or $28, Max $95 or $76. Credits are per month except the free plan's one-time 125. Screenshot from Runway's public page, not from an account.</figcaption>
</figure>

<p>Every AI video bill is decided before the first generation. Not by the tool you pick, but by three choices that come earlier: the resolution you deliver at, the number of takes you allow yourself, and the plan you buy the credits with. This guide is those three choices turned into an order of work, with the arithmetic printed at each step so you can run it on your own project.</p>
<p>Nothing here is a claim about how any model looks. It is what the vendors' own pages state about price and limits on 26 December 2026, arranged so the cheapest path is also the one you can follow.</p>

<h2 id="seconds">Step 1: price in seconds, not clips</h2>
<p>Vendors sell in three units that all convert to one: credits per generation, dollars per second, tokens per second. Convert everything to dollars per second of finished video before you compare anything, because that is the only unit that survives a change of clip length.</p>
<p>Runway sells credits inside monthly plans. Divide the plan price by its credit allowance and you have a price per credit, and every model on its page is quoted in credits per generation:</p>
<div class="table-wrap">
  <table class="stack">
    <caption>Runway plan prices and what a credit costs, from runwayml.com/pricing, read 26 December 2026. On a phone each row reads as a label and its value.</caption>
    <thead><tr><th>Plan</th><th class="num">Monthly</th><th class="num">Yearly</th><th class="num">Credits / month</th><th class="num">$ per credit, monthly</th><th class="num">$ per credit, yearly</th></tr></thead>
    <tbody>
      <tr><td data-label="Plan">Free</td><td class="num" data-label="Monthly">$0</td><td class="num" data-label="Yearly">$0</td><td class="num" data-label="Credits / month">125, once</td><td class="num" data-label="$ per credit, monthly">—</td><td class="num" data-label="$ per credit, yearly">—</td></tr>
      <tr><td data-label="Plan">Standard</td><td class="num" data-label="Monthly">$15</td><td class="num" data-label="Yearly">$12</td><td class="num" data-label="Credits / month">625</td><td class="num" data-label="$ per credit, monthly">$0.0240</td><td class="num" data-label="$ per credit, yearly">$0.0192</td></tr>
      <tr><td data-label="Plan">Pro</td><td class="num" data-label="Monthly">$35</td><td class="num" data-label="Yearly">$28</td><td class="num" data-label="Credits / month">2,250</td><td class="num" data-label="$ per credit, monthly">$0.0156</td><td class="num" data-label="$ per credit, yearly">$0.0124</td></tr>
      <tr><td data-label="Plan">Max</td><td class="num" data-label="Monthly">$95</td><td class="num" data-label="Yearly">$76</td><td class="num" data-label="Credits / month">9,500</td><td class="num" data-label="$ per credit, monthly">$0.0100</td><td class="num" data-label="$ per credit, yearly">$0.0080</td></tr>
    </tbody>
  </table>
</div>
<p>The same page quotes each model in credits per generation: Gen-4.5 at 60 credits for five seconds, Kling 4.5 Preview at 1080p at 123 for five seconds, Aleph 2.0 at 140 for five seconds, and Seedance 2.6 at 720p at 128 for four seconds. Divide by the seconds in the generation for the per-second rate, then multiply by the price per credit for your plan. Gen-4.5 on Standard billed yearly is 60 credits for five seconds, which is $1.15 a clip. The same clip on Max billed yearly is 60 credits at $0.0080, which is $0.48. Same model, same output, less than half the price, decided entirely by which plan the credits came from.</p>

<h2 id="tier">Step 2: choose the delivery tier before the tool</h2>
<p>Resolution is the largest single lever on the bill, and it is the one people decide last. Google's Gemini API prices video by output tokens, and its own note converts that to seconds at each resolution: about $0.023 a second at 360p, $0.07 at 720p, $0.104 at 1080p upsampled, and $0.209 at 4K upsampled, at $12.00 per million video output tokens. Moving a one-minute video from 720p to 4K takes it from about $4.20 to about $12.54, a factor of three, for the same content.</p>
<p>So decide the delivery tier from where the video will be watched, and work backwards. A vertical clip for a phone feed at 720p and a hero shot for a landing page at 1080p are different budgets, and choosing between them after generating is how a cheap project becomes an expensive one.</p>

<h2 id="takes">Step 3: count takes, not clips</h2>
<p>No vendor charges per clip you keep. They charge per generation, and a generation you throw away costs exactly as much as one you keep. That is why a budget built on "ten clips" is wrong by a factor of two or three: ten keepers at three takes each is thirty generations.</p>
<p>Put your own take rate into the arithmetic before you choose a plan. On Runway, ten Gen-4.5 clips at five seconds is 600 credits, which fits inside one month of Standard at 625 credits, $15 monthly or $12 yearly. The same ten keepers at three takes each is 1,800 credits: three months of Standard, or one month of Pro at 2,250 credits for $35 monthly or $28 yearly. The take rate, not the model, decides which plan you are on.</p>

<h2 id="free">Step 4: treat the free allowance as a test bench</h2>
<p>Free credits are enough to answer one question and not enough to make anything. Runway's free plan gives 125 credits once: two Gen-4.5 clips at 60 credits each with 5 left over, or one Kling 4.5 Preview clip at 1080p at 123 credits with 2 left. That is a sample, not a budget.</p>
<p>Use it to settle the questions that change the price: whether 720p is good enough for the slot, how many takes you actually need, and whether the model's motion suits the shot. Then spend money on the answer, not on discovering the question. The <a href="runway-free-plan-credits.html">Runway free plan piece</a> works through what those 125 credits buy on every model on the page, and the <a href="kling-ai-free-pricing-credits.html">Kling piece</a> does the same for Kling's own credits, read on 13 December 2026.</p>

<h2 id="order">Step 5: put the cheap step first and the expensive one last</h2>
<p>A workflow is an order, and the order is worth money. Draft everything at the lowest resolution that lets you judge the shot, keep only the takes that survive, and pay for the higher tier once, on the final cut.</p>
<p>The numbers behind that habit: at Google's rates a 720p draft of a five-second shot is about $0.35, the 1080p version is about $0.52, and the 4K version is about $1.05. Three drafts and one final at 1080p costs about $1.57; three drafts and one final at 4K costs about $4.20. If your editor can upscale a 720p draft you are happy with, you never pay the 4K rate at all.</p>
<p>The same logic applies across vendors rather than resolutions. If a shot is simple motion that any model handles, the cheapest per-second rate on your plan is the right one; save the expensive model for the shot that needs it. The <a href="ai-video-cost-per-second.html">cost-per-second piece</a> puts seven tools on that single unit so you can see which ones you are choosing between.</p>

<h2 id="plan">Step 6: check the limits that decide whether a plan fits</h2>
<p>Price per credit is only half of a plan. The other half is what the plan does with credits you do not spend, and what it does to your output:</p>
<ul>
  <li>Runway states that unused credits roll over for one month on Max only. On Standard and Pro, a credit unspent at the end of the month is gone, so buying a big month to cover a project that runs over two months wastes the difference.</li>
  <li>Runway lists no watermark and 4K upscaling as features of Standard and above, not of the free plan, on the same page.</li>
  <li>Your own plan's numbers are the ones that matter. If you already pay for a subscription, the marginal cost of a clip is the credit cost inside a plan you have bought, not the list price of a new one.</li>
</ul>
<p>That last point is where most budgets go wrong in the other direction: paying twice for capacity already owned. Check the plan you have before you price a new one.</p>

<h2 id="worked">A worked example: fifty seconds, three ways</h2>
<p>Take a real shape of project: ten shots of five seconds, so fifty seconds of finished video, with three takes per shot. That is thirty generations, 150 seconds of generated footage.</p>
<div class="table-wrap">
  <table class="stack">
    <caption>Thirty five-second generations, priced on the vendors' own figures read 26 December 2026. On a phone each row reads as a label and its value.</caption>
    <thead><tr><th>Route</th><th class="num">Per second</th><th class="num">150 seconds</th><th>What it needs</th></tr></thead>
    <tbody>
      <tr><td data-label="Route">Gemini API, 720p</td><td class="num" data-label="Per second">$0.07</td><td class="num" data-label="150 seconds">$10.50</td><td data-label="What it needs">Pay as you go, no plan</td></tr>
      <tr><td data-label="Route">Gemini API, 1080p upsampled</td><td class="num" data-label="Per second">$0.104</td><td class="num" data-label="150 seconds">$15.60</td><td data-label="What it needs">Pay as you go, no plan</td></tr>
      <tr><td data-label="Route">Runway Gen-4.5, Standard yearly</td><td class="num" data-label="Per second">$0.2304</td><td class="num" data-label="150 seconds">$34.56</td><td data-label="What it needs">1,800 credits: three months of Standard</td></tr>
      <tr><td data-label="Route">Runway Gen-4.5, Pro yearly</td><td class="num" data-label="Per second">$0.1488</td><td class="num" data-label="150 seconds">$22.32</td><td data-label="What it needs">1,800 credits: one month of Pro, 450 spare</td></tr>
      <tr><td data-label="Route">Runway Gen-4.5, Max yearly</td><td class="num" data-label="Per second">$0.0960</td><td class="num" data-label="150 seconds">$14.40</td><td data-label="What it needs">1,800 credits inside 9,500 a month</td></tr>
    </tbody>
  </table>
</div>
<p>Read the last column before the prices. The Runway routes only make sense if you will use the rest of the month's credits; a single 150-second project that buys a 9,500-credit month is paying for capacity it will not spend. On the numbers alone, the API route at 720p is the cheapest way to produce this project, and Runway's value appears when the same subscription covers several projects in the month.</p>
<p>Now change one variable: if your take rate is one in two rather than one in three, the project is twenty generations, 100 seconds, and every figure in the table falls by a third. If it is one in five, they rise by two thirds. That is why the take rate belongs in the budget and not in the post-mortem.</p>

<h2 id="limits-of-this">What this guide does not tell you</h2>
<p>It does not tell you which model looks best, because I have not run a side-by-side test and will not pretend otherwise. It does not promise that a vendor's credit allowance stays the same next month; prices and limits change, and the date on every figure here is the day I read it. And it cannot tell you your own take rate: that is a fact about your standards and your shots, and the only way to learn it is to count the first twenty generations you make.</p>
<p>Where a step depends on your plan, the step says so. Where a figure comes from a vendor's page, the sources below name the page and the date.</p>

<p>The full arithmetic across every video vendor, with the same dollars-per-second unit applied to seven tools, is in <a href="ai-video-cost-per-second.html">what AI video really costs per second</a>. If you want the consumer side rather than the API side, the <a href="is-veo-3-free-google-flow.html">Google Flow and Veo piece</a> covers what the free credits actually buy.</p>

<ol class="sources">
  <li>Runway plan prices, credit allowances, per-model credit costs, rollover and watermark terms: <a href="https://runwayml.com/pricing" rel="nofollow noopener">runwayml.com/pricing</a></li>
  <li>Gemini API video output token price and the per-second conversions at 360p, 720p, 1080p and 4K: <a href="https://ai.google.dev/gemini-api/docs/pricing" rel="nofollow noopener">ai.google.dev/gemini-api/docs/pricing</a></li>
</ol>
<p class="sources">Both pages read on 26 December 2026, in US dollars. Per-credit prices are the plan price divided by the credit allowance; per-second rates are the vendor's credit cost divided by five, or the vendor's own token-to-second conversion. The 150-second example, the take rates and the totals are arithmetic on those published figures, not quotes from either vendor. No hands-on testing is claimed here.</p>
