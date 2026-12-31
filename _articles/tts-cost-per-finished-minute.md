---
title: 'What a finished minute of text to speech costs on each vendor''s plans'
description: 'ElevenLabs sells subscriptions, Google and Amazon sell characters. On one unit, a neural minute costs about 1.6 cents against 17 for ElevenLabs.'
lede: 'Three vendors, one unit: dollars per minute of audio you can publish. ElevenLabs sells subscriptions, Google and Amazon sell characters. Put the three published lists on the same line and the gap is not small. A neural minute from Google or Amazon costs about one and a half cents. The cheapest paid ElevenLabs minute costs about seventeen.'
source_note: 'Three vendor pricing pages, read on 14 December 2026'
summary: 'Three vendors on one unit. Neural narration from Google or Amazon is about $0.016 a minute, the cheapest paid ElevenLabs minute is about $0.17, and the plan ladder decides what you actually pay.'
card_summary: 'Three published price lists on one unit: about one and a half cents a minute for Google or Amazon neural voices, seventeen for ElevenLabs, and why the plan you can buy sets the bill, not the script.'
section: 'AI tools'
date: 2026-12-14T00:00
read_time: 7
image: 'assets/shots/google-tts-prices.webp'
image_alt: 'Google Cloud''s text to speech price table showing WaveNet and Standard voices at 4 dollars per million characters, Neural2 and Polyglot at 16 dollars, and Studio voices at 160 dollars per million characters'
image_w: 1232
image_h: 746
---
<figure class="shot">
  <picture>
    <source media="(max-width:30rem)" srcset="../assets/shots/google-tts-prices-phone.webp">
    <img src="../assets/shots/google-tts-prices.webp" alt="Google Cloud's text to speech price table showing WaveNet and Standard voices at 4 dollars per million characters, Neural2 and Polyglot at 16 dollars, and Studio voices at 160 dollars per million characters" width="1232" height="746" loading="lazy" decoding="async">
  </picture>
  <figcaption>Google Cloud's Text-to-Speech pricing page at cloud.google.com/text-to-speech/pricing, captured 14 December 2026. Screenshot from Google's site, not from an account. Prices can change after that date. On a phone this figure is cropped to the price column; the voice families are in the same order as Google's table, WaveNet, Studio, Standard, Neural2 and Polyglot.</figcaption>
</figure>

<h2>The unit problem</h2>
<p>Google and Amazon bill per character. ElevenLabs bills credits, and on the website one credit is one character of text. On its API, Eleven v4, v3 and Multilingual v2 also cost one credit per character, while Turbo, Flash and v3 Conversational cost half a credit. So the same script is half the price on the cheaper ElevenLabs models, and that is the only place a discount appears.</p>
<p>Nobody budgets in characters. You budget in minutes of finished audio, which means every one of these prices has to be converted before it means anything.</p>
<p>I use 1,000 characters per minute of speech, the same assumption as the earlier pieces on this site. Amazon's own worked example on its Polly pricing page puts one million characters at about 23 hours and 8 minutes of speech, which is nearer 720 characters per minute. Use Amazon's number and every per-minute figure below drops by about a quarter. The ranking does not move; the absolute numbers do. If your script is dense with numbers and acronyms, it reads slower, and the cost per minute rises.</p>

<h2>What each vendor publishes</h2>
<div class="table-wrap">
  <table class="stack">
    <caption>Published rates converted to one unit. Read on 14 December 2026, in US dollars.</caption>
    <thead><tr><th>Vendor and voice</th><th>Published rate</th><th>Per 1,000 characters</th><th>Per finished minute</th></tr></thead>
    <tbody>
      <tr><td data-label="Vendor and voice">ElevenLabs Starter</td><td data-label="Published rate">$6 a month for 30,000 credits</td><td data-label="Per 1,000 characters">$0.200</td><td data-label="Per finished minute">$0.20</td></tr>
      <tr><td data-label="Vendor and voice">ElevenLabs Creator</td><td data-label="Published rate">$22 a month for 121,000 credits</td><td data-label="Per 1,000 characters">$0.182</td><td data-label="Per finished minute">$0.18</td></tr>
      <tr><td data-label="Vendor and voice">ElevenLabs Pro</td><td data-label="Published rate">$99 a month for 600,000 credits</td><td data-label="Per 1,000 characters">$0.165</td><td data-label="Per finished minute">$0.17</td></tr>
      <tr><td data-label="Vendor and voice">ElevenLabs Scale</td><td data-label="Published rate">$299 a month for 1,800,000 credits</td><td data-label="Per 1,000 characters">$0.166</td><td data-label="Per finished minute">$0.17</td></tr>
      <tr><td data-label="Vendor and voice">ElevenLabs Business</td><td data-label="Published rate">$990 a month for 6,000,000 credits</td><td data-label="Per 1,000 characters">$0.165</td><td data-label="Per finished minute">$0.17</td></tr>
      <tr><td data-label="Vendor and voice">Google Standard or WaveNet</td><td data-label="Published rate">$4 per 1 million characters</td><td data-label="Per 1,000 characters">$0.004</td><td data-label="Per finished minute">$0.004</td></tr>
      <tr><td data-label="Vendor and voice">Google Neural2</td><td data-label="Published rate">$16 per 1 million characters</td><td data-label="Per 1,000 characters">$0.016</td><td data-label="Per finished minute">$0.016</td></tr>
      <tr><td data-label="Vendor and voice">Google Chirp 3: HD</td><td data-label="Published rate">$30 per 1 million characters</td><td data-label="Per 1,000 characters">$0.030</td><td data-label="Per finished minute">$0.030</td></tr>
      <tr><td data-label="Vendor and voice">Google Studio</td><td data-label="Published rate">$160 per 1 million characters</td><td data-label="Per 1,000 characters">$0.160</td><td data-label="Per finished minute">$0.16</td></tr>
      <tr><td data-label="Vendor and voice">Amazon Polly Standard</td><td data-label="Published rate">$4 per 1 million characters</td><td data-label="Per 1,000 characters">$0.004</td><td data-label="Per finished minute">$0.004</td></tr>
      <tr><td data-label="Vendor and voice">Amazon Polly Neural</td><td data-label="Published rate">$16 per 1 million characters</td><td data-label="Per 1,000 characters">$0.016</td><td data-label="Per finished minute">$0.016</td></tr>
      <tr><td data-label="Vendor and voice">Amazon Polly Generative</td><td data-label="Published rate">$30 per 1 million characters</td><td data-label="Per 1,000 characters">$0.030</td><td data-label="Per finished minute">$0.030</td></tr>
      <tr><td data-label="Vendor and voice">Amazon Polly Long-form</td><td data-label="Published rate">$100 per 1 million characters</td><td data-label="Per 1,000 characters">$0.100</td><td data-label="Per finished minute">$0.10</td></tr>
    </tbody>
  </table>
</div>
<p>ElevenLabs' own comparison table prints the same arithmetic, as a footnote to each plan: about $0.36 for an extra minute on the free plan, $0.20 on Starter, $0.18 on Creator, $0.17 from Pro upward. Our numbers agree, which is worth saying because it is rare that a vendor's summary line survives the division.</p>

<h2>The subscription ladder is where the money goes</h2>
<p>This piece prices each vendor's published plans: ElevenLabs' creative tiers, and the per-character list prices Google and Amazon publish. The API side of the same question, where ElevenLabs' plan allowances and Google's token pricing give different numbers for the same minute, is worked through in <a href="what-a-minute-of-generated-speech-costs.html">what a minute of generated speech costs</a>, written on 31 December 2026.</p>
<p>The per-minute rate flattens at Pro and never improves again. What changes with each step is how many characters you are allowed to buy in one go, and the steps are wide: from Creator's 121,000 to Pro's 600,000 is $77 a month, and from Pro to Scale's 1,800,000 is another $200.</p>
<p>So the plan decides the bill, not the script. If you need one million characters a month, the cheapest published ElevenLabs plan that covers it is Scale at $299, and you have bought 1.8 million credits to use one million. At the plan's own rate, the million characters you use are worth about $166. The other $133 buys an allowance you will not touch.</p>
<p>ElevenLabs does sell pay-as-you-go top-ups, and its page says they expire twelve months after purchase. It does not print a top-up rate on the pricing page, so I cannot price that route from the page. If you are close to a plan boundary, that is the number to ask their sales team for.</p>
<p>Google and Amazon have no such step. One million characters is $16 at Neural on either, or nothing if you are inside the monthly free allowance.</p>

<h2>What one ten-minute video costs</h2>
<p>A ten-minute narration is about 10,000 characters. Priced at each vendor's published rate:</p>
<ul>
  <li>Google Neural2, or Polly Neural: $0.16</li>
  <li>Google Chirp 3: HD, or Polly Generative: $0.30</li>
  <li>Google Standard, or Polly Standard: $0.04</li>
  <li>Google Studio: $1.60</li>
  <li>ElevenLabs on the Pro plan: $1.65</li>
  <li>ElevenLabs on Starter: $2.00, and Starter's 30,000 credits cover three videos a month, so the plan sets the real limit long before the price does.</li>
</ul>

<h2>A hundred videos a month</h2>
<p>That is one million characters, and it is where the two pricing models separate completely. Google Neural2: $16. Polly Neural: $16. ElevenLabs: the Scale plan at $299, because nothing smaller covers the month. About eighteen times more for the same word count.</p>
<p>Retakes apply, but less than they do to video. A text-to-speech render of the same text with the same voice and settings produces the same audio, so the only reason to render twice is a mistake in the script. ElevenLabs gives two free regenerations within two hours on the website if text, voice and model stay the same, and none through the API. Google and Polly charge every render. Add about 20% for a second pass on a script you edited, and the ranking still holds.</p>

<h2>The free allowances</h2>
<ul>
  <li>Google: Neural2 from 0 to 1 million characters a month free, Chirp 3: HD 0 to 1 million, Studio 0 to 1 million, Standard and WaveNet 0 to 4 million. A hundred ten-minute videos is exactly one million characters, so a month at that volume costs nothing on Neural2.</li>
  <li>Amazon Polly: 5 million standard characters and 1 million neural characters a month, for the first 12 months of an account.</li>
  <li>ElevenLabs: 10,000 credits a month, about ten minutes of speech. I went through the licence on that plan in the earlier piece, and the short version is that it does not grant commercial use.</li>
</ul>

<h2>What the cheap voice does not buy</h2>
<p>This compares prices, not performances. Google's Neural2 and Polly's Neural are clear, neutral narration voices and they sound like it. ElevenLabs' models are the ones people clone a voice with, and the ones that carry a performance. If the video needs a particular voice or an emotional read, the seventeen-cent minute is buying something real.</p>
<p>I did not run a listening test for this piece, so I am not going to rank them by ear. The prices above are published prices, and the quality sentence is the vendors' own positioning rather than a measurement of mine. Where I have used these voices, it was for neutral narration, and the cheap ones were fine for that.</p>

<h2>What I would do</h2>
<ul>
  <li>Under ten minutes a month: ElevenLabs' free plan, if the licence covers what you are doing with it.</li>
  <li>Neutral narration, one to a hundred videos a month: Google Neural2 or Polly Neural. Inside the free allowance for a while, $16 a month at a million characters after that.</li>
  <li>A recognisable voice, or a performance: pay ElevenLabs, and budget for the plan that covers your volume rather than the one that matches your character count.</li>
</ul>

<h2>Sources</h2>
<ol class="sources">
  <li>ElevenLabs pricing page, plans, credits and the credit-per-character FAQ: <a href="https://elevenlabs.io/pricing" rel="nofollow noopener">https://elevenlabs.io/pricing</a></li>
  <li>Google Cloud Text-to-Speech pricing, including the free usage column: <a href="https://cloud.google.com/text-to-speech/pricing" rel="nofollow noopener">https://cloud.google.com/text-to-speech/pricing</a></li>
  <li>Amazon Polly pricing, including the worked example that puts one million characters at about 23 hours of speech: <a href="https://aws.amazon.com/polly/pricing/" rel="nofollow noopener">https://aws.amazon.com/polly/pricing/</a></li>
  <li>The earlier piece on the ElevenLabs free tier and its licence: <a href="elevenlabs-free-tier-alternatives.html">ElevenLabs free tier and the free alternatives worth using</a></li>
</ol>
<p class="sources">Read on 14 December 2026, in US dollars. Per-minute figures assume 1,000 characters per minute of speech and are conversions of the published rates, not vendor quotes. Amazon's own example implies about 720 characters per minute, which would lower every per-minute figure by about a quarter. Taxes excluded. Google's Gemini TTS prices change on 1 January 2027.</p>
