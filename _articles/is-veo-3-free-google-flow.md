---
title: 'Is Veo 3 free? What Google Flow actually gives you'
description: 'Veo is not free, but Flow''s free tier is real: 50 credits a day, what they buy at each resolution, and what the paid plans cost per second.'
lede: 'No. Veo is a paid model, and the free tier people mean when they ask is Google Flow''s daily credit allowance. That allowance is real, it is small, and it is worth understanding before you plan anything around it: 50 credits a day, which is about sixteen seconds of 720p video, or five eight-second clips on the cheapest model.'
source_note: 'Google''s own pages, read on 13 December 2026'
summary: 'Fifty credits a day, what that buys at each resolution, and the state of Veo after the Gemini API previews were shut down.'
card_summary: 'The free 50 credits a day, what they buy at each resolution, what the paid plans cost per second, and why the Veo 3.1 previews in the Gemini API are gone.'
section: 'AI tools'
date: 2026-12-13T19:00
read_time: 7
image: 'assets/shots/flow-credit-costs.webp'
image_alt: 'Google''s Flow help page table of credit costs: 1 credit per second at 360p and 3 credits per second at 720p for all users, with clips longer than 10 seconds limited to Google AI Plus, Pro and Ultra subscribers'
image_w: 1436
image_h: 1314
---
<figure class="shot">
  <picture>
    <source media="(max-width:30rem)" srcset="../assets/shots/flow-credit-costs-phone.webp">
    <img src="../assets/shots/flow-credit-costs.webp" alt="Google's Flow help page table of credit costs: 1 credit per second at 360p and 3 credits per second at 720p for all users, with clips longer than 10 seconds limited to Google AI Plus, Pro and Ultra subscribers" width="1436" height="1314" loading="lazy" decoding="async">
  </picture>
  <figcaption>Google's Flow help page on credit costs at support.google.com/flow/answer/16526234, captured 13 December 2026. Screenshot from Google's support site, not from an account. Prices can change after that date. On a phone this figure is cropped to the resolution and credit-cost columns; the rows are the feature list in the order Google prints it.</figcaption>
</figure>

<h2>Where Veo actually lives now</h2>
<p>Three things changed in the last year, and they explain most of the confusion in the search results.</p>
<ul>
  <li><strong>The Gemini API previews are gone.</strong> Google's own documentation says the Veo 3.1 preview models in the Gemini API, including the fast and lite previews, were shut down on 22 October 2026, with Gemini Omni Flash named as the replacement. Any tutorial that still tells you to call a <code>veo-3.1-generate-preview</code> endpoint is describing a product you cannot buy.</li>
  <li><strong>Veo still exists inside Flow.</strong> Google Flow's own model list names Veo 3.1 alongside Gemini Omni and Nano Banana, and Flow's help pages still publish Veo 3.1 Lite credit costs. Flow is the consumer route.</li>
  <li><strong>Veo is still sold to developers on Google Cloud.</strong> Google's April 2026 announcement of Veo 3.1 Lite describes three tiers, Veo 3.1, Veo 3.1 Fast and Veo 3.1 Lite, all with native audio, available through the Vertex AI API. That is a separate bill from Flow, priced on Google Cloud's pricing page rather than in credits.</li>
</ul>
<p>So the honest answer to "is Veo 3 free" is: the model is not, the studio has a free allowance, and the free allowance is worth about a minute of video a week if you keep it at 720p.</p>

<h2>What the free Flow allowance actually is</h2>
<p>Flow runs on credits. Google's Flow help page is explicit about the free part:</p>
<ul>
  <li>Everyone gets <strong>50 Flow credits per day</strong>, with or without a subscription. That is the whole free allowance.</li>
  <li>During peak hours, roughly 2 PM to 5 PM UTC, non-subscribers may not be able to generate videos at all. Images and the Flow agent still work.</li>
  <li>Unused daily credits do not roll over. The day's 50 are the day's 50.</li>
  <li>Subscribers get monthly credits on top: 200 on Google AI Plus, 1,000 on Pro, 10,000 on Ultra at $99.99, 25,000 on Ultra at $199.99. Unused monthly credits do not roll over either.</li>
</ul>
<p>One inconsistency worth knowing: the Google AI plans comparison table lists the free row as "100/mo + 50/day" Flow credits, while the Flow help page describes 50 a day for people without a subscription. I would plan on 50 a day and treat any extra as a bonus.</p>

<div class="table-wrap">
  <table class="stack">
    <caption>Flow credits by plan, from Google's AI plans page and Flow help, read 13 December 2026. On a phone each row reads as a label and its value.</caption>
    <thead><tr><th>Plan</th><th class="num">Price</th><th class="num">Flow credits</th><th class="num">$ per credit</th></tr></thead>
    <tbody>
      <tr><td data-label="Plan">No subscription</td><td class="num" data-label="Price">$0</td><td class="num" data-label="Flow credits">50 per day</td><td class="num" data-label="$ per credit">—</td></tr>
      <tr><td data-label="Plan">Google AI Plus</td><td class="num" data-label="Price">$4.99/mo</td><td class="num" data-label="Flow credits">200 per month</td><td class="num" data-label="$ per credit">$0.025</td></tr>
      <tr><td data-label="Plan">Google AI Pro</td><td class="num" data-label="Price">$19.99/mo</td><td class="num" data-label="Flow credits">1,000 per month</td><td class="num" data-label="$ per credit">$0.020</td></tr>
      <tr><td data-label="Plan">Google AI Ultra</td><td class="num" data-label="Price">$99.99/mo</td><td class="num" data-label="Flow credits">10,000 per month</td><td class="num" data-label="$ per credit">$0.010</td></tr>
      <tr><td data-label="Plan">Google AI Ultra 20x</td><td class="num" data-label="Price">$199.99/mo</td><td class="num" data-label="Flow credits">25,000 per month</td><td class="num" data-label="$ per credit">$0.008</td></tr>
    </tbody>
  </table>
</div>
<p>The dollars per credit column is mine: plan price divided by monthly credits, assuming you spend every credit. It is the only way to compare a $4.99 plan with a $199.99 one.</p>

<h2>What a clip costs inside Flow</h2>
<p>Google publishes credit costs per generation in the Flow help centre. Two models matter for video.</p>
<div class="table-wrap">
  <table class="stack">
    <caption>Flow credit cost per second of video, as published by Google</caption>
    <thead><tr><th>Model and setting</th><th>Who can use it</th><th class="num">Credits</th></tr></thead>
    <tbody>
      <tr><td data-label="Model and setting">Gemini Omni Flash 1.2, 360p, up to 10s</td><td data-label="Who can use it">Everyone</td><td class="num" data-label="Credits">1 per second</td></tr>
      <tr><td data-label="Model and setting">Gemini Omni Flash 1.2, 720p, up to 10s</td><td data-label="Who can use it">Everyone</td><td class="num" data-label="Credits">3 per second</td></tr>
      <tr><td data-label="Model and setting">Gemini Omni Flash 1.2, 720p, 11 to 15s</td><td data-label="Who can use it">Subscribers</td><td class="num" data-label="Credits">6 per extra second</td></tr>
      <tr><td data-label="Model and setting">Veo 3.1 Lite, 720p, 4s, 6s or 8s clip</td><td data-label="Who can use it">Everyone</td><td class="num" data-label="Credits">10 per clip</td></tr>
      <tr><td data-label="Model and setting">Veo 3.1 Lite, 720p, same lengths</td><td data-label="Who can use it">Ultra subscribers</td><td class="num" data-label="Credits">5 per clip</td></tr>
      <tr><td data-label="Model and setting">Veo 3.1 Lite, lower priority mode</td><td data-label="Who can use it">Ultra 20x and family managers</td><td class="num" data-label="Credits">0</td></tr>
      <tr><td data-label="Model and setting">Upscale to 1080p, 1 to 10s</td><td data-label="Who can use it">Subscribers</td><td class="num" data-label="Credits">0, then 1 per extra second</td></tr>
      <tr><td data-label="Model and setting">Upscale to 4K, 1 to 10s</td><td data-label="Who can use it">Ultra</td><td class="num" data-label="Credits">50 flat</td></tr>
    </tbody>
  </table>
</div>
<p>Two numbers stand out. First, 720p costs three times what 360p costs, which is a steep price for pixels most phone screens will not show. Second, Veo 3.1 Lite is priced per clip rather than per second: ten credits for an eight-second clip is the cheapest video in Flow by a wide margin, at 1.25 credits a second against three for Omni Flash at 720p.</p>

<h2>The free day, in real clips</h2>
<p>Fifty credits, spent carefully:</p>
<ul>
  <li><strong>Five eight-second Veo 3.1 Lite clips</strong> at 720p, ten credits each. That is forty seconds of finished video a day, before retakes.</li>
  <li><strong>Sixteen seconds of Omni Flash at 720p</strong>, or one ten-second clip and two six-second ones with a couple of credits spare.</li>
  <li><strong>Fifty seconds of Omni Flash at 360p</strong>, if you only need a draft to check the camera move.</li>
</ul>
<p>Now add the part the free tier hides: retakes. A generated clip is not a finished shot. At three attempts per keeper, which is normal for anything with hands, text or a specified camera move, the free day is really one usable eight-second clip and a bit. Over a month that is roughly one minute of publishable 720p video, and it arrives fifty credits at a time with no way to save up for a bigger run.</p>
<p>The number worth taking from the free day is not the forty seconds, it is your keeper rate: count the attempts behind the one clip you would actually publish. That ratio is what every figure in the rest of this article depends on, and it is the only thing the free allowance can measure for you. Fifty credits a day will not carry a real shoot, however carefully you spend them.</p>

<h2>What the paid plans cost per second</h2>
<p>Convert the credit prices at the plan rates and the picture changes with the tier, not with the model:</p>
<div class="table-wrap">
  <table class="stack">
    <caption>Cost of one second of Flow video at each plan's credit price</caption>
    <thead><tr><th>Plan</th><th class="num">720p Omni Flash<br>3 credits/s</th><th class="num">360p Omni Flash<br>1 credit/s</th><th class="num">Veo 3.1 Lite clip<br>10 credits per 8s</th></tr></thead>
    <tbody>
      <tr><td data-label="Plan">Plus, $4.99</td><td class="num" data-label="720p Omni Flash3 credits/s">$0.075</td><td class="num" data-label="360p Omni Flash1 credit/s">$0.025</td><td class="num" data-label="Veo 3.1 Lite clip10 credits per 8s">$0.25 per clip</td></tr>
      <tr><td data-label="Plan">Pro, $19.99</td><td class="num" data-label="720p Omni Flash3 credits/s">$0.060</td><td class="num" data-label="360p Omni Flash1 credit/s">$0.020</td><td class="num" data-label="Veo 3.1 Lite clip10 credits per 8s">$0.20 per clip</td></tr>
      <tr><td data-label="Plan">Ultra, $99.99</td><td class="num" data-label="720p Omni Flash3 credits/s">$0.030</td><td class="num" data-label="360p Omni Flash1 credit/s">$0.010</td><td class="num" data-label="Veo 3.1 Lite clip10 credits per 8s">$0.10 per clip</td></tr>
      <tr><td data-label="Plan">Ultra 20x, $199.99</td><td class="num" data-label="720p Omni Flash3 credits/s">$0.024</td><td class="num" data-label="360p Omni Flash1 credit/s">$0.008</td><td class="num" data-label="Veo 3.1 Lite clip10 credits per 8s">$0.08 per clip</td></tr>
    </tbody>
  </table>
</div>
<p>For comparison, the same generation through the Gemini API on Gemini Omni 1.2 Flash costs about $0.07 per second at 720p, $0.10 at 1080p upsampled and $0.21 at 4K, per Google's API price list. So the Pro plan at $0.06 a second for 720p is roughly the API rate with a timeline, a library and a chat interface attached. Plus is worse value per credit, and that is the point of it: you are buying a low entry price, not a good rate.</p>

<h2>Where the free tier runs out</h2>
<ul>
  <li><strong>At 2 PM UTC.</strong> Peak hours can lock non-subscribers out of video generation entirely. If your only free window is the evening in Europe, you will meet that wall.</li>
  <li><strong>At 1080p.</strong> Generation is 360p or 720p. Getting to 1080p is an upscale, and upscaling is a subscriber feature.</li>
  <li><strong>At fifteen seconds.</strong> Longer clips are subscriber-only, and the extra seconds cost double from second eleven.</li>
  <li><strong>At the end of the day.</strong> Nothing banks. A quiet Monday does not buy you a longer Tuesday.</li>
  <li><strong>At the second model.</strong> The cheap per-clip price belongs to Veo 3.1 Lite, a lower tier. If your shot needs the full Veo 3.1 or Omni quality, you are back on the per-second rate.</li>
</ul>

<h2>What I would do with this</h2>
<p>Spend a week on the free 50 a day at 360p, and treat it as a prompting lesson rather than production. You will learn how Flow handles camera moves and how often it gives you a keeper, and that number decides everything afterwards. If your keeper rate is one in three, one month of Plus at $4.99 buys about 200 credits, which is sixty-six seconds of 720p output, or roughly twenty-two usable seconds. That is enough to make one short piece properly, and it is the cheapest honest way to find out whether Flow belongs in your workflow at all.</p>
<p>If you already know it does, the API is the better buy per second, and the Pro plan is the better buy per evening.</p>
<p>What justifies a subscription is a shot you cannot get in one take: hands, text, or a specified camera move, where the keeper rate falls to the one in three the arithmetic above assumes. A talking head or a slow pan lands often enough on the free fifty credits that paying for it buys convenience, not capability. Pay for the shot that keeps failing, not for more attempts at the ones that already work.</p>

<h2>Sources</h2>
<ol class="sources">
  <li>Google Flow help, credits and generation limits (50 credits a day, peak hours, refresh rules, credit costs per model): <a href="https://support.google.com/flow/answer/16526234" rel="nofollow noopener">https://support.google.com/flow/answer/16526234</a></li>
  <li>Google AI plans, prices and Flow credits per plan: <a href="https://gemini.google/subscriptions/" rel="nofollow noopener">https://gemini.google/subscriptions/</a></li>
  <li>Google Flow model list, including Veo 3.1: <a href="https://labs.google/flow/about" rel="nofollow noopener">https://labs.google/flow/about</a></li>
  <li>Gemini API pricing, Gemini Omni 1.2 Flash effective price per second: <a href="https://ai.google.dev/gemini-api/docs/pricing" rel="nofollow noopener">https://ai.google.dev/gemini-api/docs/pricing</a></li>
  <li>Gemini API Veo documentation, Veo 3.1 preview shutdown on 22 October 2026: <a href="https://ai.google.dev/gemini-api/docs/veo" rel="nofollow noopener">https://ai.google.dev/gemini-api/docs/veo</a></li>
  <li>Google Cloud blog, Veo 3.1, Fast and Lite tiers with native audio on Vertex AI: <a href="https://cloud.google.com/blog/products/ai-machine-learning/veo-3-1-lite-and-a-new-veo-upscaling-capability-on-vertex-ai" rel="nofollow noopener">cloud.google.com blog</a></li>
</ol>
<p class="sources">Read on 13 December 2026, signed out, in US dollars. Plan prices exclude tax. Google changes Flow's credit costs and eligibility without notice; the help page says limits are subject to change at any time.</p>
