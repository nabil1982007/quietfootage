---
title: 'What an hour of generated video costs'
description: 'An hour of finished video on Runway, Gemini and Luma, priced three ways: the seconds you generate, the plan you have to buy to get them, and the months it takes.'
lede: 'Nobody sells an hour of video. Runway sells credits a month, Google sells tokens a second, and Luma sells credits it does not price in dollars. Put all three against the same hour and the differences that matter are not the per-second rates. They are the plan ceiling and the wait.'
source_note: 'Runway pricing, Gemini API pricing for Gemini Omni 1.2 Flash, and Luma API pricing, all read on 2 January 2027'
summary: 'The same hour of output on three vendors: $345 to $829 on Runway depending on the plan, $252 at 720p on Gemini, and 72,000 credits on Luma, which publishes no dollar price for them.'
card_summary: 'An hour of output and an hour of finished video on three vendors, including the 2.4x spread between Runway plans for the same model.'
section: 'AI tools'
date: 2027-01-02T11:45
read_time: 8
image: 'assets/shots/gemini-omni-price-table-2027-01-02.webp'
image_alt: 'The Gemini Omni 1.2 Flash price table: input $1.50 per million tokens for text, image or video, output $9.00 for text and $12.00 for video, with no free tier'
image_w: 655
image_h: 448
---
<figure class="shot" style="margin-bottom:1.2rem">
  <picture>
    <source media="(max-width:30rem)" srcset="../assets/shots/gemini-omni-price-table-2027-01-02-phone.webp">
    <img src="../assets/shots/gemini-omni-price-table-2027-01-02.webp" alt="The Gemini Omni 1.2 Flash price table: input $1.50 per million tokens for text, image or video, output $9.00 for text and $12.00 for video, with no free tier" width="655" height="448" loading="lazy" decoding="async">
  </picture>
  <figcaption>The Gemini API pricing page, the Gemini Omni 1.2 Flash table, captured 2 January 2027. The footnote is where the per-second price lives: 5,792 output tokens per second of 720p video, which at $12 per million works out to about $0.07 a second, $0.023 at 360p, $0.104 at 1080p and $0.209 at 4K. The free tier column says "Not available" on every row. On a phone this figure is cropped to the paid price column; the rows are Input price, Output price, and Used to improve our products. Screenshot of the public pricing page, not from an account.</figcaption>
</figure>

<p>Nobody sells an hour of video. Runway sells credits a month, Google sells tokens a second, and Luma sells credits it does not price in dollars. Every project plan I have seen is written in hours, though, so the conversion has to happen somewhere, and it is worth doing before the first generation rather than after the tenth.</p>

<p>There are two hours to keep apart. An hour of output is 3,600 seconds of generated footage. An hour of finished video is what survives the edit, and it takes more than an hour of output to make. The gap is the take ratio, and no vendor publishes one.</p>

<h2 id="assumption">The assumption, stated once</h2>

<p>Everything below that says "finished" uses three generations per keeper. That is my number, not a vendor's, and it is the single input that moves the answer most: at two takes an hour of finished video costs two thirds as much, at five takes it costs five thirds. The per-second and per-hour figures need no assumption at all, and those are the ones to compare first.</p>

<h2 id="runway">Runway: the same model costs 2.4 times more on the cheap plan</h2>

<p>Runway's plans are the clearest example of a price that is not a price. The page quotes credits a month and converts them itself: 625 credits is 52 seconds of Gen-4.5, 2,250 credits is 187 seconds, 9,500 credits is 791 seconds. The model costs 60 credits per 5 seconds, so 12 credits a second on every plan.</p>

<p>What changes is what a credit costs you. Standard is $15 a month, or $12 if billed annually, for 625 credits. That is 1.9 cents a credit, and at 12 credits a second it is 23 cents a second of Gen-4.5. Pro is $35 a month, $28 annual, for 2,250 credits: 1.24 cents a credit, 14.9 cents a second. Max is $95 a month, $76 annual, for 9,500 credits: 0.8 cents a credit, 9.6 cents a second.</p>

<p>Same model, same resolution, same output. The plan you buy changes the price of a second by a factor of 2.4.</p>

<div class="table-wrap">
  <table class="stack">
    <caption>Runway Gen-4.5 at 12 credits a second, from the plan prices and credit allowances published on 2 January 2027, using the annual price. On a phone each row reads as a label and its value.</caption>
    <thead>
      <tr><th>Plan</th><th class="num">$ per second</th><th class="num">Hour of output</th><th class="num">Months of credits</th></tr>
    </thead>
    <tbody>
      <tr><td data-label="Plan">Standard, $12/month</td><td class="num" data-label="$ per second">$0.230</td><td class="num" data-label="Hour of output">$829</td><td class="num" data-label="Months of credits">69</td></tr>
      <tr><td data-label="Plan">Pro, $28/month</td><td class="num" data-label="$ per second">$0.149</td><td class="num" data-label="Hour of output">$538</td><td class="num" data-label="Months of credits">19</td></tr>
      <tr><td data-label="Plan">Max, $76/month</td><td class="num" data-label="$ per second">$0.096</td><td class="num" data-label="Hour of output">$346</td><td class="num" data-label="Months of credits">4.6</td></tr>
    </tbody>
  </table>
</div>

<p>The last column is the one that decides a project. Runway does not sell credits by the second; it sells an allowance a month, and on Standard that allowance is 52 seconds of Gen-4.5. To generate an hour of output you need 43,200 credits, which is 69 months of the Standard plan. On Max it is 4.6 months, and an hour of finished video at three takes is 13.7 months.</p>

<p>Three conditions make that worse or better. On Standard and Pro the monthly credits do not roll over: they reset within 24 hours of the billing date. On Max, up to one month of unused credits rolls into the next. Credits you buy separately never expire, the minimum purchase is 1,000, and "top-up credits anytime" is listed as a feature of Pro and Max but not of Standard, which is worth confirming before you plan a project around it.</p>

<h2 id="google">Google: a dollar price, and a 15-second ceiling</h2>

<p>Gemini Omni 1.2 Flash is priced the other way round. There is no plan and no credit: you pay $12 per million video output tokens, the page converts that to $0.07 a second at 720p, and it prints the other resolutions beside it. 360p is $0.023 a second, 1080p with upsampling is $0.104, and 4K with upsampling is $0.209. There is no free tier on any row.</p>

<p>An hour of 720p output is therefore $252, and an hour of 4K output is $752. At three takes, an hour of finished 720p video is $756. The input side is billed too, at $1.50 per million tokens for text, image and video, but it is small next to the output: the output rate is what the hour costs.</p>

<p>The ceiling here is not money, it is length. The model generates up to 15 seconds at a time, so an hour of output is at least 240 separate generations, each one a call you have to make, check and keep. That is a different kind of cost from a plan allowance, and it lands on whoever is running the project.</p>

<h2 id="luma">Luma: credits, and no dollar to convert them with</h2>

<p>Luma's API page prices Ray3.2 in credits per task and resolution. A 5-second text or image to video generation is 20 credits at 360p, 50 at 540p, 100 at 720p and 400 at 1080p. A 10-second generation is 60, 150, 300 and 1,200. HDR output is billed at twice the SDR price and HDR with EXR at three times.</p>

<p>In credits per second that is 4, 10, 20 and 80, so an hour of 720p output is 72,000 credits and an hour of 1080p is 288,000. What the page does not give you is a dollar. There is no credit price on the API page at all, so the hour cannot be converted from that page, and a comparison that needs it has to come from somewhere else: a plan, a top-up, or an invoice.</p>

<p>That is worth saying plainly rather than filling in from memory. A credits-only page is not a price, and a vendor that publishes one is asking you to compare it against a vendor that publishes dollars.</p>

<h2 id="table">The hour, three ways</h2>

<div class="table-wrap">
  <table class="stack">
    <caption>One hour of output and one hour of finished video, from rates published on 2 January 2027. The finished column assumes three generations per keeper, which is my assumption, not a vendor's. Luma is left in credits because its API page publishes no dollar price. On a phone each row reads as a label and its value.</caption>
    <thead>
      <tr><th>Vendor and model</th><th class="num">Hour of output</th><th class="num">Hour finished, 3 takes</th></tr>
    </thead>
    <tbody>
      <tr><td data-label="Vendor and model">Runway Gen-4.5, Standard plan</td><td class="num" data-label="Hour of output">$829</td><td class="num" data-label="Hour finished">$2,488</td></tr>
      <tr><td data-label="Vendor and model">Runway Gen-4.5, Pro plan</td><td class="num" data-label="Hour of output">$538</td><td class="num" data-label="Hour finished">$1,613</td></tr>
      <tr><td data-label="Vendor and model">Runway Gen-4.5, Max plan</td><td class="num" data-label="Hour of output">$346</td><td class="num" data-label="Hour finished">$1,037</td></tr>
      <tr><td data-label="Vendor and model">Gemini Omni 1.2 Flash, 360p</td><td class="num" data-label="Hour of output">$83</td><td class="num" data-label="Hour finished">$248</td></tr>
      <tr><td data-label="Vendor and model">Gemini Omni 1.2 Flash, 720p</td><td class="num" data-label="Hour of output">$252</td><td class="num" data-label="Hour finished">$756</td></tr>
      <tr><td data-label="Vendor and model">Gemini Omni 1.2 Flash, 1080p</td><td class="num" data-label="Hour of output">$374</td><td class="num" data-label="Hour finished">$1,123</td></tr>
      <tr><td data-label="Vendor and model">Gemini Omni 1.2 Flash, 4K</td><td class="num" data-label="Hour of output">$752</td><td class="num" data-label="Hour finished">$2,257</td></tr>
      <tr><td data-label="Vendor and model">Luma Ray3.2, 720p</td><td class="num" data-label="Hour of output">72,000 credits</td><td class="num" data-label="Hour finished">216,000 credits</td></tr>
      <tr><td data-label="Vendor and model">Luma Ray3.2, 1080p</td><td class="num" data-label="Hour of output">288,000 credits</td><td class="num" data-label="Hour finished">864,000 credits</td></tr>
    </tbody>
  </table>
</div>

<p>Read down the middle column and the vendors look far apart. Read down the last column with the plan ceilings in mind and the gap narrows: the cheapest way to an hour on Runway is $346, and it arrives over 4.6 months of credits. Google's $252 at 720p arrives as soon as you can make 240 calls. Those are different products even when the number per second is close.</p>

<h2 id="limits">What this does not tell you</h2>

<p>It does not tell you which model looks better, because none of these pages says anything about output quality and I have not compared the footage. It does not price the retries a generation sometimes needs for reasons that have nothing to do with the take ratio. It does not cover the edit, the sound or the versions, which on a real hour of finished video usually cost more than the generation does.</p>

<p>The per-second rates for seven tools, and the same retake arithmetic applied to each of them, are in <a href="ai-video-cost-per-second.html">what AI video really costs per second</a>. This piece is the same question asked at the scale a project is planned in.</p>

<h2>Sources</h2>
<ol class="sources">
  <li>Runway plan prices, monthly credit allowances, the seconds of Gen-4.5 each allowance buys, the 60 credits per 5 seconds rate, rollover rules, the 1,000-credit minimum top-up and the parallel generation limits: <a href="https://runway.com/pricing" rel="nofollow noopener">runway.com/pricing</a></li>
  <li>Gemini Omni 1.2 Flash input and output prices, the 5,792 tokens per second of 720p, the effective per-second prices at 360p, 1080p and 4K, the 15-second generation limit and the absence of a free tier: <a href="https://ai.google.dev/gemini-api/docs/pricing" rel="nofollow noopener">ai.google.dev/gemini-api/docs/pricing</a>, now served as aistudio.google.com/docs/pricing</li>
  <li>Luma Ray3.2 credit prices per task and resolution, the 10-second rates, the HDR multipliers, and the absence of a dollar credit price on the page: <a href="https://lumalabs.ai/api/pricing" rel="nofollow noopener">lumalabs.ai/api/pricing</a></li>
</ol>
<p class="sources">All three pages read on 2 January 2027, signed out, in US dollars. The conversion from credits to dollars on Runway, the per-hour and finished-hour columns, and the three-takes assumption are my arithmetic on those published figures, not quotes from any vendor. No hands-on testing is claimed here.</p>
