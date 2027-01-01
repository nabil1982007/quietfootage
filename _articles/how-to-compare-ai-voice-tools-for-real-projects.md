---
title: 'How to compare AI voice tools for real projects'
description: 'The order to check a voice vendor in: the ratio, the voice tier, characters or tokens, the free allowance, and the request cap that decides your chunking.'
lede: 'Every voice vendor prices in a different unit, publishes a different conversion and moves its terms somewhere other than the price. Comparing two of them properly takes about twenty minutes and seven checks, in this order. Skip the first one and every number after it is off by 39%.'
source_note: 'ElevenLabs API pricing and model documentation, Google Cloud Text-to-Speech pricing, and Amazon Polly pricing, all read on 1 January 2027'
summary: 'Seven checks that decide what a voice project costs, in the order that keeps the numbers comparable, including the price that doubled today and the request limit two pages disagree about.'
card_summary: 'The ratio, the tier, characters against tokens, the free allowance and the request cap, in the order that keeps the numbers comparable.'
section: 'AI Workflows & Practical Guides'
date: 2027-01-01T11:45
read_time: 8
image: 'assets/shots/gemini-tts-price-rows-2027-01-01.webp'
image_alt: "Google's Gemini TTS price table showing Gemini 3.8 Flash TTS at $9.00 per million audio tokens through 31 December 2026 and $18.00 per million starting 1 January 2027"
image_w: 1120
image_h: 362
---
<figure class="shot" style="margin-bottom:1.2rem">
  <picture>
    <source media="(max-width:30rem)" srcset="../assets/shots/gemini-tts-price-rows-2027-01-01-phone.webp">
    <img src="../assets/shots/gemini-tts-price-rows-2027-01-01.webp" alt="Google's Gemini TTS price table showing Gemini 3.8 Flash TTS at $9.00 per million audio tokens through 31 December 2026 and $18.00 per million starting 1 January 2027" width="1120" height="362" loading="lazy" decoding="async">
  </picture>
  <figcaption>Google Cloud's Text-to-Speech pricing page, the Gemini TTS table, captured 1 January 2027. The page carries the old rate and the new one in two adjacent rows: $9.00 per million audio tokens through 31 December 2026, $18.00 per million from 1 January 2027. Neither row has a free usage limit. On a phone this figure is cropped to the price column; the rows are, in order, Flash TTS through 31 December, Flash TTS from 1 January, Flash-Lite through 31 December, Flash-Lite from 1 January. Screenshot of the public pricing page, not from an account.</figcaption>
</figure>

<p>Comparing voice tools is easy to do badly. Every vendor prices in a different unit, publishes a different conversion, and puts the conditions that decide your bill somewhere other than the price. Four of the numbers in this guide changed within the last month, one of them today. This is the order I would check them in, and what each check decides.</p>

<h2 id="ratio">Step 1: fix the unit and write the ratio down</h2>

<p>Convert everything to dollars per finished minute, and write the ratio down before you use it. A character price is not comparable until you say how many characters make a minute, and the vendors who publish that number do not agree.</p>

<p>ElevenLabs publishes 1,000 characters a minute, in its plan table rather than in prose: 275,000 characters are labelled 275 minutes on Creator, 1,238,000 are 1,238 minutes on Pro. Amazon publishes the other end of it on the Polly page: 1 million characters is about 23 hours 8 minutes, which is 1,388 minutes, or 720 characters a minute. Google publishes no ratio on its pricing page at all.</p>

<p>So use 1,000 where the vendor says 1,000, 720 where it says 720, and 720 as the borrowed figure for Google, and keep the same choice throughout. Switching between the two moves a character-priced bill by 39% without changing a single published rate. That is the cheapest way to make two vendors look closer than they are.</p>

<h2 id="tier">Step 2: pick the voice tier before you compare vendors</h2>

<p>The tier matters more than the vendor. Inside Amazon, a million characters costs $4 on Standard, $16 on Neural, $30 on Generative and $100 on Long-Form. Inside Google, the same million costs $4 on Standard and WaveNet, $16 on Neural2 and Polyglot, $30 on Chirp 3 HD, $60 on Instant custom voice and $160 on Studio. That is a 40-fold spread within one vendor's price list.</p>

<p>None of those pages says the expensive voice sounds forty times better. They describe what each tier is for, and that description decides the choice more often than the price does: long-form narration is a different model from a real-time assistant.</p>

<p>ElevenLabs splits its ladder differently. It charges $0.08 per 1,000 characters on v4, v3 and Multilingual v2, and $0.04 on v4 Turbo, v3 Conversational and Flash. The half-price tier is the low-latency one, so the trade there is speed rather than voice quality, which is not the trade Amazon and Google are offering.</p>

<h2 id="tokens">Step 3: decide whether you are buying characters or tokens</h2>

<p>Google's newest speech models are not priced per character. Gemini 3.8 Flash TTS bills input text tokens and output audio tokens, and the page defines the audio unit: 25 audio tokens per second of audio. A finished minute is therefore 1,500 audio tokens exactly, with no assumption about speaking speed.</p>

<p>Today that output price doubled. The page carries both rows: $9.00 per million audio tokens through 31 December 2026, and $18.00 per million starting 1 January 2027. Flash-Lite went from $6.00 to $12.00 on the same date, and the input price from $0.50 to $1.00 per million text tokens. At the new rate a minute of Gemini 3.8 Flash TTS output is $0.027, up from $0.0135 yesterday.</p>

<p>The model did not change; only the page did. A comparison built last week between a token-priced model and a character-priced one is out of date by 100% on the output side today.</p>

<h2 id="free">Step 4: read the free allowance as three questions</h2>

<p>Free allowances are where comparisons usually go wrong, because three questions hide in one line: how much, how often, and for how long.</p>

<p>Amazon answers all three in one paragraph. Standard voices get 5 million characters a month with no end date stated. Neural voices get 1 million, Long-Form 500 thousand and Generative 100 thousand, each "for the first 12 months". Google gives 4 million characters a month on WaveNet and Standard, 1 million on Chirp 3 HD, Neural2, Studio and Polyglot, and "Not available" for every Gemini TTS model, so its newest voices have no free allowance at all. ElevenLabs gives 10,000 characters on v4, v3 and Multilingual v2 and 20,000 on the Turbo-class models, and adds a condition that shrinks it: Voice Library voices cannot be used through the API on the Free plan.</p>

<div class="table-wrap">
  <table class="stack">
    <caption>Free allowances as published on 1 January 2027. On a phone each row reads as a label and its value.</caption>
    <thead>
      <tr><th>Vendor</th><th>Free allowance</th><th>Condition on it</th></tr>
    </thead>
    <tbody>
      <tr><td data-label="Vendor">ElevenLabs</td><td data-label="Free allowance">10,000 characters on v4, v3 and Multilingual v2; 20,000 on Turbo-class</td><td data-label="Condition">Voice Library voices not available through the API on Free</td></tr>
      <tr><td data-label="Vendor">Google, legacy table</td><td data-label="Free allowance">4M characters WaveNet and Standard; 1M Chirp 3 HD, Neural2, Studio, Polyglot</td><td data-label="Condition">Per month; the page prints a range starting at zero</td></tr>
      <tr><td data-label="Vendor">Google, Gemini TTS</td><td data-label="Free allowance">None</td><td data-label="Condition">"Not available" on every model in the table</td></tr>
      <tr><td data-label="Vendor">Amazon Polly, Standard</td><td data-label="Free allowance">5M characters a month</td><td data-label="Condition">No end date stated on the page</td></tr>
      <tr><td data-label="Vendor">Amazon Polly, others</td><td data-label="Free allowance">1M Neural, 500k Long-Form, 100k Generative</td><td data-label="Condition">First 12 months only</td></tr>
    </tbody>
  </table>
</div>

<h2 id="count">Step 5: count characters the way the vendor counts them</h2>

<p>Google's page is unusually specific. The total number of characters in the input string is counted, including spaces and newline characters, and all SSML tags except the <code>&lt;mark&gt;</code> tag are included in the count. The markup you use to add pauses and emphasis is billed; the one exception is the tag that places a named reference point in the stream rather than changing it.</p>

<p>Amazon charges for characters of text converted "either to speech or to Speech Marks metadata", at the same rate. Speech Marks are the word and timing data you need to sync animation or captions to audio, so a lip-sync build pays twice per character. Amazon's own example table shows it: an avatar with 2.5 thousand characters of speech and 2.5 thousand characters of Speech Marks costs $0.02 on Standard, which is 5,000 characters at $4 per million, not 2,500.</p>

<p>ElevenLabs bills characters and converts at 1,000 a minute, so a 6,000-character script is about six minutes of audio and about $0.48 on v4. Punctuation counts; it is part of the string you send.</p>

<h2 id="cap">Step 6: check the request cap before you cut the script</h2>

<p>The request cap decides how a long script gets chunked, and it is the number most likely to be wrong on the page you are reading. ElevenLabs' pricing page FAQ says the maximum request is 10,000 characters on v4 and Multilingual v2, 5,000 on v3 and 40,000 on Flash and Turbo v2.5. ElevenLabs' model documentation, read the same day, lists v4 at 100,000 characters, v3 at 5,000, Multilingual v2 at 10,000 and Flash v2.5 at 40,000. The two pages disagree by a factor of ten on v4.</p>

<p>That is not a rounding difference. It decides whether a 20-minute script is two calls or twenty, and every extra cut is a seam you have to listen for. One test request settles which page is right.</p>

<h2 id="maths">Step 7: put your own script through the arithmetic</h2>

<p>With the unit fixed, the tier chosen and the ratio written down, the rest is multiplication. Below is the same finished minute on every tier of the three vendors, at each vendor's own ratio where it publishes one and at Amazon's 720 where it does not.</p>

<div class="table-wrap">
  <table class="stack">
    <caption>Dollars per finished minute at rates published on 1 January 2027. ElevenLabs converted at its own 1,000 characters a minute, Amazon at its own 720, Google at Amazon's 720 because Google publishes none. On a phone each row reads as a label and its value.</caption>
    <thead>
      <tr><th>Voice tier</th><th class="num">Published price</th><th class="num">$ per finished minute</th></tr>
    </thead>
    <tbody>
      <tr><td data-label="Voice tier">ElevenLabs v4, v3, Multilingual v2</td><td class="num" data-label="Published price">$0.08 per 1,000 chars</td><td class="num" data-label="$ per minute">$0.080</td></tr>
      <tr><td data-label="Voice tier">ElevenLabs v4 Turbo, v3 Conversational, Flash</td><td class="num" data-label="Published price">$0.04 per 1,000 chars</td><td class="num" data-label="$ per minute">$0.040</td></tr>
      <tr><td data-label="Voice tier">Google Gemini 3.8 Flash TTS</td><td class="num" data-label="Published price">$18 per 1M audio tokens</td><td class="num" data-label="$ per minute">$0.027</td></tr>
      <tr><td data-label="Voice tier">Google Chirp 3 HD</td><td class="num" data-label="Published price">$30 per 1M chars</td><td class="num" data-label="$ per minute">$0.022</td></tr>
      <tr><td data-label="Voice tier">Google Neural2, Polyglot</td><td class="num" data-label="Published price">$16 per 1M chars</td><td class="num" data-label="$ per minute">$0.012</td></tr>
      <tr><td data-label="Voice tier">Google Studio</td><td class="num" data-label="Published price">$160 per 1M chars</td><td class="num" data-label="$ per minute">$0.115</td></tr>
      <tr><td data-label="Voice tier">Amazon Standard, Google Standard and WaveNet</td><td class="num" data-label="Published price">$4 per 1M chars</td><td class="num" data-label="$ per minute">$0.003</td></tr>
      <tr><td data-label="Voice tier">Amazon Neural</td><td class="num" data-label="Published price">$16 per 1M chars</td><td class="num" data-label="$ per minute">$0.012</td></tr>
      <tr><td data-label="Voice tier">Amazon Generative</td><td class="num" data-label="Published price">$30 per 1M chars</td><td class="num" data-label="$ per minute">$0.022</td></tr>
      <tr><td data-label="Voice tier">Amazon Long-Form</td><td class="num" data-label="Published price">$100 per 1M chars</td><td class="num" data-label="$ per minute">$0.072</td></tr>
    </tbody>
  </table>
</div>

<p>Two things fall out of that table. The spread inside a vendor is larger than the spread between vendors at the same tier: Neural on Amazon and Neural2 on Google land within a tenth of a cent of each other at about $0.012 a minute, while Long-Form on Amazon is six times that. And the cheapest and most expensive Google voices sit in the same table: Standard and WaveNet at $4 beside Studio at $160, both under Google's heading for legacy models, while the new models are priced separately in tokens.</p>

<p>The plan side deserves one more check, because a subscription looks like a discount and here it is not. ElevenLabs charges the same dollar rate on every plan, and its own table shows the arithmetic: Starter is $6 for 75,000 characters, Creator $22 for 275,000, Pro $99 for 1,238,000, Scale $299 for 3,738,000, Business $990 for 12,375,000. Every one of those is the list rate multiplied out. What the subscription buys is the first month, discounted to $1 on Starter and $11 on Creator, and credits that expire 12 months after purchase.</p>

<h2 id="repeat">What is free to repeat</h2>

<p>Amazon says you can cache and replay Polly's generated speech at no additional cost, so a fixed intro replayed a thousand times is billed once. ElevenLabs bills the characters you send, so a line regenerated is a line paid for twice.</p>

<h2 id="limits-of-this">What this guide does not tell you</h2>

<p>It does not tell you which voice sounds better, because none of these pages says anything about output quality and I have not run a listening test. It does not tell you the latency you will get: ElevenLabs quotes about 100ms for v4 Turbo and 75ms for Flash, on its own terms. And it does not cover the parts that cost more than synthesis: rewriting a script so it reads aloud, and the retakes a client asks for.</p>

<p>The per-minute arithmetic for a full narration, tool by tool, with the two ratios side by side and the sensitivity of each number shown, is worked out in <a href="what-a-minute-of-generated-speech-costs.html">what a minute of generated speech costs</a>. This page is the order to check things in; that one is the arithmetic.</p>

<h2>Sources</h2>
<ol class="sources">
  <li>ElevenLabs Text to Speech API prices per 1,000 characters, the characters and minutes in each plan, the free allowance per model class, the request-size limits in the FAQ, and pay-as-you-go credit expiry: <a href="https://elevenlabs.io/pricing/api" rel="nofollow noopener">elevenlabs.io/pricing/api</a></li>
  <li>ElevenLabs model character limits, including the 100,000 limit listed for v4: <a href="https://elevenlabs.io/docs/models" rel="nofollow noopener">elevenlabs.io/docs/models</a></li>
  <li>Gemini TTS token prices before and after 1 January 2027, 25 audio tokens per second, per-character counting rules and the <code>&lt;mark&gt;</code> exception, legacy voice prices and free usage limits: <a href="https://cloud.google.com/text-to-speech/pricing" rel="nofollow noopener">cloud.google.com/text-to-speech/pricing</a></li>
  <li>Polly prices for Standard, Neural, Long-Form and Generative voices, Speech Marks billed at the same per-character rate, the 12-month conditions on the free tier, the 1 million characters to 23 hours 8 minutes example, and caching at no additional cost: <a href="https://aws.amazon.com/polly/pricing" rel="nofollow noopener">aws.amazon.com/polly/pricing</a></li>
</ol>
<p class="sources">All four pages read on 1 January 2027, signed out, in US dollars. The 39% spread, the per-minute column and the plan arithmetic are my own calculations on those published figures, not quotes from any vendor. No hands-on testing is claimed here.</p>
