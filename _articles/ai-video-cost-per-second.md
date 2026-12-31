---
title: 'What AI video really costs per second'
description: 'Seven AI video tools at their published per-second rates, then the same retake maths on each: dollars per second of output, and per second you keep.'
lede: 'Monthly prices tell you what a tool costs to own. Per-second prices tell you what it costs to use. Only the second number lets you compare a credit plan, a dollar-billed API and a consumer app in the same sentence, so that is the number below, for seven tools, followed by what those seconds cost once you count the takes you throw away.'
source_note: 'Every rate read from the vendor''s own page on 13 December 2026'
summary: 'Seven tools, their published rates, and the same math applied to each: dollars per second of output, then dollars per second you would actually keep.'
card_summary: 'Seven tools in one unit: dollars per second of output, dollars per second you keep after three takes, and the same 60-second project costed on each of them.'
section: 'AI tools'
date: 2026-12-13T20:00
read_time: 7
image: 'assets/shots/kling-api-per-second-pricing.webp'
image_alt: 'Kling''s API price list for Kling 4.0 video, billed per second of output: 1.0 units per second at 720p, 1.5 at 1080p and 3.5 at 4K with no input video'
image_w: 1740
image_h: 790
---
<figure class="shot">
  <picture>
    <source media="(max-width:30rem)" srcset="../assets/shots/kling-api-per-second-pricing-phone.webp">
    <img src="../assets/shots/kling-api-per-second-pricing.webp" alt="Kling's API price list for Kling 4.0 video, billed per second of output: 1.0 units per second at 720p, 1.5 at 1080p and 3.5 at 4K with no input video" width="1740" height="790" loading="lazy" decoding="async">
  </picture>
  <figcaption>Kling's API price list for video at kling.ai/document-api/pricing/base/video, captured 13 December 2026. Screenshot from Kling's developer site, not from an account. Prices can change after that date. On a phone this figure is cropped to the three per-second price columns; the row labels are No input video, then With input video at input shorter than output, then With input video at input longer than output.</figcaption>
</figure>

<h2>The method, so you can argue with it</h2>
<p>Every rate in the first table comes from the vendor's own pricing or documentation page, opened on 13 December 2026, and the link is in the sources at the end. Where a tool sells credits, I converted them at the plan named in the table, using the renewal price and assuming you spend every credit you pay for. First-month offers, annual discounts and regional pricing are left out, because they make every tool look cheaper and none of them is the price you pay in month six.</p>
<p>The second table multiplies by three. That is my assumption, not any vendor's: three generations per clip you keep. It is roughly what a shot with hands, on-screen text or a specified camera move costs in attempts. If your hit rate is one in two, divide the second table by 1.5; if it is one in five, multiply the first table by five.</p>

<h2 id="published-rates">Published price, per second of output</h2>
<div class="table-wrap">
  <table class="stack">
    <caption>Rates as published, converted to US dollars per second of generated video. Read 13 December 2026. On a phone each row reads as a label and its value.</caption>
    <thead>
      <tr><th>Tool and model</th><th>How it is sold</th><th class="num">$/s at the cheap tier</th><th class="num">$/s at 1080p-class</th><th class="num">$/s at the top tier</th></tr>
    </thead>
    <tbody>
      <tr>
        <td data-label="Tool and model">Kling AI, VIDEO 3.0 (app)</td>
        <td data-label="How it is sold">6 to 12 credits a second</td>
        <td class="num" data-label="$/s at the cheap tier">$0.08<br><small>720p, no audio</small></td>
        <td class="num" data-label="$/s at 1080p-class">$0.11<br><small>1080p, no audio</small></td>
        <td class="num" data-label="$/s at the top tier">$0.40<br><small>native 4K</small></td>
      </tr>
      <tr>
        <td data-label="Tool and model">Kling AI, Kling-V3 (API)</td>
        <td data-label="How it is sold">Per second, pay as you go</td>
        <td class="num" data-label="$/s at the cheap tier">$0.084<br><small>standard, no audio</small></td>
        <td class="num" data-label="$/s at 1080p-class">$0.126<br><small>standard, with audio</small></td>
        <td class="num" data-label="$/s at the top tier">$0.42<br><small>4K</small></td>
      </tr>
      <tr>
        <td data-label="Tool and model">Runway, Gen-4.5</td>
        <td data-label="How it is sold">60 credits per 5 seconds</td>
        <td class="num" data-label="$/s at the cheap tier">$0.10 to $0.29<br><small>12 credits a second</small></td>
        <td class="num" data-label="$/s at 1080p-class">same rate</td>
        <td class="num" data-label="$/s at the top tier">—</td>
      </tr>
      <tr>
        <td data-label="Tool and model">Google, Gemini Omni 1.2 Flash</td>
        <td data-label="How it is sold">Output tokens, quoted as an effective price per second</td>
        <td class="num" data-label="$/s at the cheap tier">$0.07<br><small>720p</small></td>
        <td class="num" data-label="$/s at 1080p-class">$0.10<br><small>1080p upsampled</small></td>
        <td class="num" data-label="$/s at the top tier">$0.21<br><small>4K upsampled</small></td>
      </tr>
      <tr>
        <td data-label="Tool and model">MiniMax, H3</td>
        <td data-label="How it is sold">Per second, pay as you go</td>
        <td class="num" data-label="$/s at the cheap tier">$0.08<br><small>768p</small></td>
        <td class="num" data-label="$/s at 1080p-class">$0.13<br><small>2K</small></td>
        <td class="num" data-label="$/s at the top tier">$0.04<br><small>H3-Lite, 480p</small></td>
      </tr>
      <tr>
        <td data-label="Tool and model">Luma, Ray 3.2</td>
        <td data-label="How it is sold">20 or 80 credits per 5 seconds</td>
        <td class="num" data-label="$/s at the cheap tier">$0.06<br><small>720p</small></td>
        <td class="num" data-label="$/s at 1080p-class">$0.24<br><small>1080p</small></td>
        <td class="num" data-label="$/s at the top tier">—</td>
      </tr>
      <tr>
        <td data-label="Tool and model">Pika (Pika 2.5, H3 Flex)</td>
        <td data-label="How it is sold">10 or 20 credits per clip</td>
        <td class="num" data-label="$/s at the cheap tier">$0.033 to $0.067<br><small>768p / 720p</small></td>
        <td class="num" data-label="$/s at 1080p-class">—</td>
        <td class="num" data-label="$/s at the top tier">—</td>
      </tr>
      <tr>
        <td data-label="Tool and model">Seedance 2.5 (BytePlus ModelArk)</td>
        <td data-label="How it is sold">Per second, priced by resolution</td>
        <td class="num" data-label="$/s at the cheap tier">$0.103<br><small>480p</small></td>
        <td class="num" data-label="$/s at 1080p-class">$0.57<br><small>1080p</small></td>
        <td class="num" data-label="$/s at the top tier">$0.91<br><small>4K</small></td>
      </tr>
    </tbody>
  </table>
</div>
<p class="sources">Conversions: Kling credits at the Standard renewal price ($8.80 for 660 credits, so $1.33 per 100). Runway at Max billed yearly ($76 a month for 9,500 credits) at the low end and Standard billed monthly ($15 for 625) at the high end. Luma at the $30 a month plan (10,000 credits, $0.30 per 100). Pika at Starter ($10 a month for 600 credits, so 60 credits a dollar). Google, MiniMax and Seedance publish dollars, so nothing is converted.</p>
<p>The spread is wide enough that "AI video costs about a dollar a clip" is not a useful sentence. At the cheap tier the range is $0.03 to $0.23 a second, which is a factor of eight. At 1080p it is $0.10 to $0.57. The tool you pick matters more than the plan you buy.</p>

<h2 id="after-retakes">The same table after retakes</h2>
<div class="table-wrap">
  <table class="stack">
    <caption>Cost per second you keep, assuming three generations per keeper. The assumption is mine, not the vendor's. On a phone each row reads as a label and its value.</caption>
    <thead>
      <tr><th>Tool and model</th><th class="num">$/usable second, cheap tier</th><th class="num">$/usable second, 1080p-class</th></tr>
    </thead>
    <tbody>
      <tr><td data-label="Tool and model">Kling AI, VIDEO 3.0 (app, Standard)</td><td class="num" data-label="$/usable second, cheap tier">$0.24</td><td class="num" data-label="$/usable second, 1080p-class">$0.48</td></tr>
      <tr><td data-label="Tool and model">Kling AI, Kling-V3 (API)</td><td class="num" data-label="$/usable second, cheap tier">$0.25</td><td class="num" data-label="$/usable second, 1080p-class">$0.38</td></tr>
      <tr><td data-label="Tool and model">Runway, Gen-4.5 (Max plan)</td><td class="num" data-label="$/usable second, cheap tier">$0.29</td><td class="num" data-label="$/usable second, 1080p-class">$0.29</td></tr>
      <tr><td data-label="Tool and model">Google, Gemini Omni 1.2 Flash</td><td class="num" data-label="$/usable second, cheap tier">$0.21</td><td class="num" data-label="$/usable second, 1080p-class">$0.31</td></tr>
      <tr><td data-label="Tool and model">MiniMax, H3</td><td class="num" data-label="$/usable second, cheap tier">$0.24</td><td class="num" data-label="$/usable second, 1080p-class">$0.39</td></tr>
      <tr><td data-label="Tool and model">Luma, Ray 3.2</td><td class="num" data-label="$/usable second, cheap tier">$0.18</td><td class="num" data-label="$/usable second, 1080p-class">$0.72</td></tr>
      <tr><td data-label="Tool and model">Pika (H3 Flex / Pika 2.5)</td><td class="num" data-label="$/usable second, cheap tier">$0.10 to $0.20</td><td class="num" data-label="$/usable second, 1080p-class">—</td></tr>
      <tr><td data-label="Tool and model">Seedance 2.5 (BytePlus)</td><td class="num" data-label="$/usable second, cheap tier">$0.31<br><small>480p</small></td><td class="num" data-label="$/usable second, 1080p-class">$1.71</td></tr>
    </tbody>
  </table>
</div>

<h2>What the numbers hide</h2>
<h3>The resolution ladder is not linear</h3>
<p>Going from 720p to 1080p costs 1.5 times as much on Google, 2.5 times as much on Seedance 2.5, and four times as much on Luma. On Kling the jump is smaller (6 to 8 credits a second) but turning on native audio as well takes it to 12, a straight doubling. If your output ends up on a phone screen at 1080 wide, the cheaper tier is usually indistinguishable and half the price.</p>

<h3>Credit plans have a floor</h3>
<p>Per-second rates for credit tools assume you buy the plan. A 20-second project at Luma's $0.06 a second looks like $3.60 of credits, but the smallest plan that sells credits is $30 a month, so that is what you spend. Pika's floor is $10, Runway's $15, Kling's $8.80. Google, MiniMax and Seedance have no floor at all: you pay for the seconds you generate and nothing else. For a single small project, the pay-as-you-go APIs are often the cheaper route even when their headline rate looks higher.</p>

<h3>Commercial rights are part of the price</h3>
<p>Kling's free plan excludes commercial use and keeps a watermark; its paid plans remove both. Pika's free plan excludes the commercial licence, and the Starter plan includes it. A rate that cannot be used on a monetised video is not a rate you can compare, so every figure above is the paid tier.</p>

<h3>Some models left the price list entirely</h3>
<p>Google's own documentation says the Veo 3.1 preview models in the Gemini API were shut down on 22 October 2026, with Gemini Omni Flash named as the replacement. Any 2026 comparison that still quotes Veo 3.1 preview prices is quoting a page that no longer applies.</p>
<p>OpenAI's deprecations page is blunter. It lists the Videos API and the sora-2 and sora-2-pro models as shut down on 24 September 2026, with "no one-to-one replacement". Sora is therefore missing from the table above, and any guide that still prices it per second is describing a product you cannot buy.</p>
<p>This is the main reason I re-read the vendor pages for every article instead of keeping a spreadsheet.</p>

<h2 id="one-project">One project, costed end to end</h2>
<p>Take a 60-second video at 720p, three takes per clip, so 180 seconds of output to generate. Same job, different tools:</p>
<div class="table-wrap">
  <table class="stack">
    <caption>60 seconds of finished video at 720p, three takes per keeper. On a phone each row reads as a label and its value.</caption>
    <thead><tr><th>Tool</th><th class="num">Generation cost</th><th class="num">What you actually have to buy</th></tr></thead>
    <tbody>
      <tr><td data-label="Tool">Google, Gemini Omni 1.2 Flash</td><td class="num" data-label="Generation cost">$12.60</td><td class="num" data-label="What you actually have to buy">$12.60, pay as you go</td></tr>
      <tr><td data-label="Tool">Pika, Pika 2.5</td><td class="num" data-label="Generation cost">$12.00</td><td class="num" data-label="What you actually have to buy">$10 Starter, plus a credit pack</td></tr>
      <tr><td data-label="Tool">MiniMax, H3 at 768p</td><td class="num" data-label="Generation cost">$14.40</td><td class="num" data-label="What you actually have to buy">$14.40, pay as you go</td></tr>
      <tr><td data-label="Tool">Kling AI, API</td><td class="num" data-label="Generation cost">$15.12</td><td class="num" data-label="What you actually have to buy">$15.12, pay as you go</td></tr>
      <tr><td data-label="Tool">Runway, Gen-4.5 on Max</td><td class="num" data-label="Generation cost">$17.28</td><td class="num" data-label="What you actually have to buy">$76 a month</td></tr>
      <tr><td data-label="Tool">Luma, Ray 3.2</td><td class="num" data-label="Generation cost">$10.80</td><td class="num" data-label="What you actually have to buy">$30 a month</td></tr>
      <tr><td data-label="Tool">Kling AI, app on Standard</td><td class="num" data-label="Generation cost">$14.40</td><td class="num" data-label="What you actually have to buy">$32.56 a month (Pro: 1,080 credits)</td></tr>
      <tr><td data-label="Tool">Seedance 2.5 at 720p</td><td class="num" data-label="Generation cost">$41.58</td><td class="num" data-label="What you actually have to buy">$41.58, pay as you go</td></tr>
    </tbody>
  </table>
</div>
<p>Read the second column, not the first. The cheapest generation cost here belongs to a tool whose cheapest plan is $30 a month, and the app that looked competitive per second needs a $32.56 month to hold 1,080 credits. The three pay-as-you-go APIs let you spend twelve to fifteen dollars and stop.</p>
<p>Then the honest caveat: none of these prices says anything about whether the output is good. A tool that takes two takes instead of three is worth 50% more per second. That is the number no pricing page can give you, and the reason to test with a single paid month before committing to a year.</p>

<h2>What I would pay for, by job</h2>
<ul>
  <li><strong>One short project, no commitment:</strong> a pay-as-you-go API. Google and MiniMax are cheapest at the low tier, and you can walk away after the invoice.</li>
  <li><strong>Native audio in the model:</strong> Kling, where 1080p with audio is $0.16 a second on Standard and the API charges $0.126 for the standard tier. Nothing else in this table bundles dialogue and effects at that price.</li>
  <li><strong>Many models, one workspace:</strong> Runway, at $0.10 a second for Gen-4.5 on the annual Max plan. You pay for the workspace, not the seconds.</li>
  <li><strong>1080p or 4K delivery:</strong> Google at $0.10 a second upsampled to 1080p, or Seedance at $0.57 if you need its look. Luma's 1080p rate is four times its 720p rate, which is hard to justify.</li>
</ul>

<h2>Related</h2>
<p>Tool-by-tool breakdowns: <a href="kling-ai-free-pricing-credits.html">Kling's credits and plans</a>, <a href="runway-free-plan-credits.html">Runway's free plan</a>, <a href="is-veo-3-free-google-flow.html">Google Flow and Veo</a>, and for the voice track, <a href="elevenlabs-free-tier-alternatives.html">ElevenLabs' free tier against three cheaper APIs</a>.</p>

<h2>Sources</h2>
<ol class="sources">
  <li>Kling AI membership plans: <a href="https://kling.ai/app/membership/membership-plans" rel="nofollow noopener">https://kling.ai/app/membership/membership-plans</a></li>
  <li>Kling VIDEO 3.0 model guide, credits per second: <a href="https://kling.ai/quickstart/klingai-video-3-model-user-guide" rel="nofollow noopener">https://kling.ai/quickstart/klingai-video-3-model-user-guide</a></li>
  <li>Kling API video pricing: <a href="https://kling.ai/document-api/pricing/base/video" rel="nofollow noopener">https://kling.ai/document-api/pricing/base/video</a></li>
  <li>Runway plans and credits per model: <a href="https://runwayml.com/pricing" rel="nofollow noopener">https://runwayml.com/pricing</a></li>
  <li>Google Gemini API pricing, Gemini Omni 1.2 Flash effective price per second: <a href="https://ai.google.dev/gemini-api/docs/pricing" rel="nofollow noopener">https://ai.google.dev/gemini-api/docs/pricing</a></li>
  <li>Google Veo 3.1 retirement notice (preview models shut down 22 October 2026): <a href="https://ai.google.dev/gemini-api/docs/veo" rel="nofollow noopener">https://ai.google.dev/gemini-api/docs/veo</a></li>
  <li>MiniMax API pricing, H3 and Hailuo per-second rates: <a href="https://platform.minimax.io/docs/pricing/overview" rel="nofollow noopener">https://platform.minimax.io/docs/pricing/overview</a></li>
  <li>Luma Ray 3.2 credits per second: <a href="https://docs.agents.lumalabs.ai/guides/pricing/" rel="nofollow noopener">https://docs.agents.lumalabs.ai/guides/pricing/</a></li>
  <li>Luma plans and credit allowances: <a href="https://lumalabs.ai/pricing" rel="nofollow noopener">https://lumalabs.ai/pricing</a></li>
  <li>Pika plans and credits per generation: <a href="https://pika.art/pricing" rel="nofollow noopener">https://pika.art/pricing</a></li>
  <li>OpenAI deprecations list (Videos API and sora-2 models shut down 24 September 2026): <a href="https://platform.openai.com/docs/deprecations" rel="nofollow noopener">https://platform.openai.com/docs/deprecations</a></li>
  <li>Seedance 2.5 per-second prices on BytePlus ModelArk: <a href="https://docs.byteplus.com/docs/en/modelark/model-pricing.md" rel="nofollow noopener">https://docs.byteplus.com/docs/en/modelark/model-pricing.md</a></li>
</ol>
<p class="sources">All rates read on 13 December 2026, signed out, in US dollars. Taxes, regional pricing, annual discounts and first-month offers are excluded on purpose. The retake assumption is mine and is stated in each table.</p>
