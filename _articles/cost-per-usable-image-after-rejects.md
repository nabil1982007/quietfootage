---
title: 'What an image really costs once you count the ones you throw away'
description: 'The price on the page is per image generated, not per image you keep. With the vendors'' own per-image rates, from three-tenths of a cent to 34 cents, and the arithmetic of a keeper rate. Read on 24 December 2026.'
lede: 'Every image tool quotes a price per image, and every one of those prices is for an image that might be useless. A one-in-three keeper rate turns four cents into twelve. That single division does more to your bill than the difference between most of these vendors.'
source_note: 'Replicate, Google Gemini, Ideogram and OpenAI image pricing pages, all read on 24 December 2026'
summary: 'Per-image prices run from $0.003 on Replicate to $0.34 for an 8K frame on Gemini. Divide by your keeper rate and the ranking can flip: the cheap model at one in twenty costs more than the expensive one at one in two.'
card_summary: 'The list price is per image made, not per image kept. With the vendors'' own rates and a printed keeper rate, what a usable picture actually costs, and where the ranking flips.'
section: 'AI tools'
date: 2026-12-24T11:45
read_time: 7
image: 'assets/shots/replicate-flux-1-1-pro-price.webp'
image_alt: 'Replicate''s pricing card for black-forest-labs/flux-1.1-pro showing $0.04 per output image'
image_w: 800
image_h: 735
---
<figure class="shot">
  <img src="../assets/shots/replicate-flux-1-1-pro-price.webp" alt="Replicate's pricing card for black-forest-labs/flux-1.1-pro showing $0.04 per output image" width="800" height="735" loading="lazy" decoding="async">
  <figcaption>Replicate's pricing page at replicate.com/pricing, captured 24 December 2026: $0.04 per output image for FLUX 1.1 Pro, $0.025 for FLUX dev, and $3.00 per thousand images for FLUX schnell. The same family of models, a factor of thirteen apart. Screenshot from Replicate's site, not from an account.</figcaption>
</figure>

<h2 id="raw">What a raw image costs</h2>
<p>Image generation is one of the few AI prices that is still quoted per thing rather than per token, at least by the vendors that want you to understand it. Read on 24 December 2026, the spread is wide:</p>
<div class="table-wrap">
  <table>
    <caption>Published per-image prices, read 24 December 2026</caption>
    <thead><tr><th>Tool</th><th class="num">Per image</th></tr></thead>
    <tbody>
      <tr><td>Replicate, FLUX schnell</td><td class="num">$0.003</td></tr>
      <tr><td>Replicate, FLUX dev</td><td class="num">$0.025</td></tr>
      <tr><td>Ideogram, GPT Image 2.6 estimate</td><td class="num">~$0.026</td></tr>
      <tr><td>Ideogram 4.6, 2K estimate</td><td class="num">~$0.030</td></tr>
      <tr><td>Gemini Nano Banana 3, 1K</td><td class="num">$0.0336</td></tr>
      <tr><td>Replicate, FLUX 1.1 Pro</td><td class="num">$0.04</td></tr>
      <tr><td>Gemini Nano Banana 3, 4K</td><td class="num">$0.113</td></tr>
      <tr><td>Gemini Nano Banana 3, 8K</td><td class="num">$0.3402</td></tr>
    </tbody>
  </table>
</div>
<p>The sources differ in how they say it. Replicate quotes a flat price per output image, and three tiers of the same model family at $0.04, $0.025 and $3.00 per thousand. Google publishes image output as tokens, $30 per million, and then does the conversion itself: 1,120 tokens for a 1K image, 1,680 for 2K, 3,780 for 4K, 11,340 for 8K, which is $0.0336, $0.0504, $0.113 and $0.3402. Ideogram quotes credits at a cent each and gives an estimate per model: $10 buys about 389 GPT Image 2.6 images at low quality and 1024 square, or about 333 Ideogram 4.6 images at 2K.</p>
<p>Ideogram's page carries one detail the others do not: unused credits roll over and stay good for a full year. For a project that runs in bursts, that changes the shape of the spend. A $10 top-up is not a monthly subscription you have to use up in thirty days, it is a balance that waits, which makes the credit model easier to plan around than a plan that resets.</p>
<p>OpenAI is the exception worth knowing about. Its pricing page lists the image models by token rate, $8 in and $30 out per million for gpt-image-2.6-sunburst, with a cheaper pair at $4 and $15, and sends you to a calculator for a per-image figure. If a vendor will not put a price per image on the page, that is a sign the per-image number depends on settings you have not chosen yet.</p>

<h2 id="rejects">The reject is not free</h2>
<p>Every one of those prices is charged whether or not you keep the picture. There is no refund for a bad prompt, a hand with six fingers, or the fourth attempt at a product shot where the label keeps warping. The rejects are not a rounding error on the bill; they are most of it.</p>
<p>Measuring it is not complicated, and almost nobody does it. Take fifty generations in the tool you are considering, with the prompts you would really write, and count how many you would ship. Fifty is enough to see whether you are near one in two or near one in ten, and those two rates are the difference between a five-cent image and a twenty-five cent one. Write the number down before you compare prices, because every comparison below depends on it.</p>
<p>This is the difference between image work and text work. A bad paragraph costs a fraction of a cent and you edit it. A bad image costs a full generation and you start again. If you make ten images and keep three, you paid for ten.</p>

<h2 id="keeper">The keeper rate multiplies everything</h2>
<p>So the number that matters is the raw price divided by the share of images you keep. I cannot measure your keeper rate and neither can a vendor, so here is the arithmetic at three rates, printed so you can slide in your own:</p>
<div class="table-wrap">
  <table>
    <caption>Cost per usable image, raw price divided by the keeper rate</caption>
    <thead><tr><th>Raw</th><th class="num">1 in 2</th><th class="num">1 in 3</th><th class="num">1 in 5</th></tr></thead>
    <tbody>
      <tr><td>$0.003</td><td class="num">$0.006</td><td class="num">$0.009</td><td class="num">$0.015</td></tr>
      <tr><td>$0.025</td><td class="num">$0.050</td><td class="num">$0.075</td><td class="num">$0.125</td></tr>
      <tr><td>$0.0336</td><td class="num">$0.067</td><td class="num">$0.101</td><td class="num">$0.168</td></tr>
      <tr><td>$0.113</td><td class="num">$0.226</td><td class="num">$0.339</td><td class="num">$0.565</td></tr>
      <tr><td>$0.3402</td><td class="num">$0.680</td><td class="num">$1.02</td><td class="num">$1.70</td></tr>
    </tbody>
  </table>
</div>
<p>The last row is the one that surprises people. An 8K frame at $0.34 is cheap next to a stock photo and expensive next to a 1K frame: at a one-in-three keeper rate it is a dollar and two cents for every image you actually use. If you only needed a web-sized picture, that dollar bought you resolution you downsampled away.</p>

<h2 id="flip">Where the ranking flips</h2>
<p>The raw prices are ranked. The usable prices are not, unless the keeper rate is the same across tools, and it rarely is. A cheap model that misses more often can beat an expensive one that misses less, and the crossover is arithmetic rather than opinion.</p>
<p>Take FLUX schnell at $0.003 against FLUX 1.1 Pro at $0.04, a factor of thirteen. Pro at a one-in-two keeper rate costs $0.08 per usable image. Schnell stays cheaper than that until its keeper rate falls past one in twenty-seven, where it reaches $0.081. So the cheap model wins unless it is worse than twenty-six rejects for every usable frame, which is a very low bar to clear.</p>
<p>Now put the same question to a 4K Gemini frame at $0.113. At one in two it is $0.226 per usable image, roughly three times what the cheap model costs at a dreadful one in twenty. Resolution is the reason to pay that, and nothing else is.</p>

<h2 id="second">The third cost: the second attempt at the same picture</h2>
<p>There is a cost the keeper rate hides, and it is the edit. Rerunning the same picture with one word changed is another generation, and on an image-editing model it is also an input cost: Gemini's image input is $1.50 per million tokens, charged alongside the output. A workflow that generates, looks, edits, looks again and regenerates is three or four billable steps per image that ships.</p>
<p>Google does offer one lever on the output side. Its batch price for image output is half the standard rate: $15 per million tokens instead of $30, which puts a 1K image at $0.0168 and a 4K image at $0.0567. That is for work you can queue rather than watch, which is most of a large library and none of a live design session.</p>

<h2 id="do">What I would do</h2>
<ul>
  <li>Measure your keeper rate before you compare vendors. Fifty generations in the tool you are considering, counted, tells you more than any price page.</li>
  <li>Compare usable cost, not raw price: raw price divided by the share you keep.</li>
  <li>Match the resolution to the delivery. Paying 4K prices for a 1K slot is the most common way to double a bill for nothing.</li>
  <li>Use the batch price where the work allows it. Half the output rate is the largest discount on the page.</li>
  <li>Count the edits as generations. If a typical final image takes three passes, your real price is three times the number you wrote down.</li>
</ul>
<p>Nothing here is a benchmark and I have not measured a keeper rate for any model. The per-image prices, the token conversions and the batch rate are the vendors' own figures read on 24 December 2026; the keeper rates are stated assumptions, and the usable costs and the one-in-twenty-seven crossover are arithmetic on them. Your prompts, your standards and your resolution will move all of it.</p>

<ol class="sources">
  <li>Replicate per-image prices for FLUX 1.1 Pro, FLUX dev and FLUX schnell: <a href="https://replicate.com/pricing" rel="nofollow noopener">replicate.com/pricing</a></li>
  <li>Google Gemini API pricing, Nano Banana 3 image output and the per-resolution conversions, plus the batch rate: <a href="https://ai.google.dev/gemini-api/docs/pricing" rel="nofollow noopener">ai.google.dev pricing</a></li>
  <li>Ideogram credits and the per-model image estimates: <a href="https://ideogram.ai/pricing" rel="nofollow noopener">ideogram.ai/pricing</a></li>
  <li>OpenAI image model token rates: <a href="https://platform.openai.com/docs/pricing" rel="nofollow noopener">platform.openai.com pricing</a></li>
</ol>
<p class="sources">All pages read on 24 December 2026, in US dollars, standard tier unless stated. Per-image prices are the vendors' own figures or their own conversions; the Ideogram figures are its published estimates, which it says vary with actual token use. The keeper rates, the three passes per image and the resolution choices are stated assumptions, and every total in the tables is arithmetic on those assumptions.</p>
