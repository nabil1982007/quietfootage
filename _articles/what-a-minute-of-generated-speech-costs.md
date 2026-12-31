---
title: 'What a minute of generated speech costs'
description: 'Three vendors, three billing units, one finished minute. ElevenLabs charges per 1,000 characters, Google and Amazon per character or per token, and the two published characters-per-minute ratios disagree by 39%. All rates read on 31 December 2026.'
lede: 'Every text-to-speech page quotes a price in the unit it bills in, and none of those units is a minute. ElevenLabs sells 1,000 characters. Google sells single characters, and for its newest models, audio tokens. Amazon sells a million characters at a time. Converting them to the thing you actually pay for, a minute of finished audio, takes one number that two of the three vendors publish and disagree about.'
source_note: 'ElevenLabs API pricing, Google Cloud Text-to-Speech pricing and Amazon Polly pricing, all read on 31 December 2026'
summary: 'Three vendors bill speech in characters or tokens, and the two published characters-per-minute ratios disagree by 39%. What a finished minute costs on each, and the price that doubles tomorrow.'
card_summary: 'The unit each vendor bills in, the two characters-per-minute ratios that disagree, and what a finished minute costs on every tier.'
section: 'AI tools'
date: 2026-12-31T11:45
read_time: 8
image: 'assets/shots/elevenlabs-tts-price-cards-2026-12-31.webp'
image_alt: 'ElevenLabs pricing cards for the v4 and v4 Turbo text-to-speech models: $0.08 and $0.04 per 1,000 characters'
image_w: 1020
image_h: 440
---
<figure class="shot" style="margin-bottom:1.2rem">
  <img src="../assets/shots/elevenlabs-tts-price-cards-2026-12-31.webp" alt="ElevenLabs pricing cards for the v4 and v4 Turbo text-to-speech models: $0.08 and $0.04 per 1,000 characters" width="1020" height="440" loading="lazy" decoding="async">
  <figcaption>ElevenLabs' API pricing page, the two text-to-speech cards for its current models, captured 31 December 2026. The unit is the point: $0.08 and $0.04 are prices per 1,000 characters, not per minute. The page converts them itself further down, in the plan table, where 275,000 characters are labelled as 275 minutes. Screenshot of the public pricing page, not from an account.</figcaption>
</figure>

<p>Speech is sold by the character almost everywhere, and you buy it by the minute. That mismatch is small per file and large per project, and it hides in one number: how many characters a minute of speech actually contains. Two of the three vendors below publish that number. They do not agree.</p>

<h2 id="units">The unit each vendor bills in</h2>

<p>ElevenLabs quotes per 1,000 characters: $0.08 for v4, v3 and v2 Multilingual, $0.04 for v4 Turbo, v3 Conversational and Flash. Google quotes per character, at four decimal places, and switches to tokens for its newest models. Amazon quotes per million characters, in four tiers.</p>

<p>Google's token-priced models are the only place where a minute can be priced exactly without a conversion, because the page defines the unit: 25 audio tokens per second of audio. That is 1,500 tokens a minute, and at Gemini 3.8 Flash TTS's audio output price of $9.00 per million tokens it is $0.0135 a minute. No assumption about speaking speed, no characters, no rounding guess.</p>

<h2 id="ratio">Two published ratios, 39% apart</h2>

<p>ElevenLabs' plan table prints the conversion next to the allowance: 10,000 characters beside "~10 min", 275,000 beside "~275 min". Its own arithmetic is 1,000 characters to the minute.</p>

<p>Amazon's pricing examples print a different one. A million characters, it says, is "~23 hours, 8 min". That is 1,388 minutes, or 720 characters to the minute.</p>

<p>The gap is 39%. At 1,000 characters a minute, every character-priced rate converts to a cost 39% higher than at 720. So the conversion you pick changes the answer more than the difference between some of these vendors' tiers. Where a vendor publishes its own ratio I use it, and where it does not, I use 1,000 characters a minute and say so, because that is the ratio a vendor publishes and the more cautious of the two.</p>

<h2 id="table">What a finished minute costs</h2>

<div class="table-wrap">
  <table class="stack">
    <caption>Cost per minute of finished audio, from the published rate and the conversion noted. Rates read 31 December 2026.</caption>
    <thead><tr><th>Service</th><th>Published rate</th><th>Per minute</th></tr></thead>
    <tbody>
      <tr><td data-label="Service">ElevenLabs v4, v3, v2 Multilingual</td><td data-label="Published rate">$0.08 per 1K characters</td><td class="num" data-label="Per minute">$0.080</td></tr>
      <tr><td data-label="Service">ElevenLabs v4 Turbo, Flash</td><td data-label="Published rate">$0.04 per 1K characters</td><td class="num" data-label="Per minute">$0.040</td></tr>
      <tr><td data-label="Service">Google Gemini 3.8 Flash TTS</td><td data-label="Published rate">$9 per 1M audio tokens</td><td class="num" data-label="Per minute">$0.0135</td></tr>
      <tr><td data-label="Service">Google Gemini 3.8 Flash TTS, from 1 January 2027</td><td data-label="Published rate">$18 per 1M audio tokens</td><td class="num" data-label="Per minute">$0.027</td></tr>
      <tr><td data-label="Service">Google Gemini 3.8 Flash-Lite TTS</td><td data-label="Published rate">$6 per 1M audio tokens</td><td class="num" data-label="Per minute">$0.009</td></tr>
      <tr><td data-label="Service">Google Chirp 3 HD</td><td data-label="Published rate">$30 per 1M characters</td><td class="num" data-label="Per minute">$0.030</td></tr>
      <tr><td data-label="Service">Google Neural2</td><td data-label="Published rate">$16 per 1M characters</td><td class="num" data-label="Per minute">$0.016</td></tr>
      <tr><td data-label="Service">Google Standard, WaveNet</td><td data-label="Published rate">$4 per 1M characters</td><td class="num" data-label="Per minute">$0.004</td></tr>
      <tr><td data-label="Service">Amazon Polly Standard</td><td data-label="Published rate">$4 per 1M characters</td><td class="num" data-label="Per minute">$0.003</td></tr>
      <tr><td data-label="Service">Amazon Polly Neural</td><td data-label="Published rate">$16 per 1M characters</td><td class="num" data-label="Per minute">$0.012</td></tr>
      <tr><td data-label="Service">Amazon Polly Generative</td><td data-label="Published rate">$30 per 1M characters</td><td class="num" data-label="Per minute">$0.022</td></tr>
      <tr><td data-label="Service">Amazon Polly Long-Form</td><td data-label="Published rate">$100 per 1M characters</td><td class="num" data-label="Per minute">$0.072</td></tr>
    </tbody>
  </table>
</div>

<p>Two things fall out of that column. The first is the spread: the cheapest tier here is about a twenty-fourth of the most expensive, for the same minute of audio, before anyone has listened to it. The second is that the two headline prices people compare, ElevenLabs' $0.08 and Google's $30 per million characters, are not the same kind of number at all. One is a per-thousand rate on a page that converts at 1,000 characters a minute; the other is a per-million rate on a page that publishes no ratio.</p>

<p>One reconciliation, because this site has priced ElevenLabs before. <a href="tts-cost-per-finished-minute.html">The 14 December piece on finished minutes</a> put ElevenLabs at $0.17 to $0.20 a minute. That was the creative plans on elevenlabs.io/pricing, where a credit covers every product on the platform and Starter buys 30,000 of them for $6. This table uses the API page, where the same $6 plan includes 10,000 characters of text to speech and the rate is $0.08 per 1,000 characters. Two products, two ladders, both printed by the vendor on the same day.</p>

<p>Google's character prices in that table use my 1,000-characters-a-minute conversion. At Amazon's 720, Chirp 3 HD falls to $0.022 a minute, Neural2 to $0.0115 and Standard to $0.0029. The Polly rows already use Amazon's own ratio, so they do not move.</p>

<h2 id="tomorrow">The one that doubles tomorrow</h2>

<p>Google's pricing page lists Gemini 3.8 Flash TTS twice, by date. Through 31 December 2026 the audio output price is $9.00 per million tokens. Starting 1 January 2027 it is $18.00. The text input price goes from $0.50 to $1.00 per million tokens in the same step, and Gemini 3.8 Flash-Lite TTS goes from $6.00 to $12.00.</p>

<p>That is the whole of the change: the same model, the same 25 audio tokens a second, twice the price, with the switch dated on the page rather than announced somewhere else. Even after it, at $0.027 a minute, it is still below every ElevenLabs tier and below Polly's Long-Form tier. But a budget built this week on Google's token prices is wrong next week, and this is what that looks like when a vendor says so in advance.</p>

<h2 id="free">The free tiers are worth more than the price lists</h2>

<p>Amazon's free tier is the largest of the three and the only one that does not expire on the standard voices: 5 million characters a month, which at Amazon's own ratio is about 115 hours of speech, every month, indefinitely. Neural voices get 1 million characters a month for the first 12 months, Generative 100,000 and Long-Form 500,000, also for 12 months.</p>

<p>Google's free allowance is per voice family: 1 million characters a month on Chirp 3 HD, Neural2, Studio and the Instant custom voice, 4 million on Standard and WaveNet. The Gemini TTS models have none at all; the page lists the free usage limit as not available for every one of them.</p>

<p>ElevenLabs' allowances are tied to the plan rather than a monthly free pool. Read against its own per-character rate, the Creator plan's 275,000 characters are worth $22.00, which is exactly what the plan costs. Pro is the same: 1,238,000 characters at $0.08 a thousand is $99.04 against a $99 plan. Starter is the odd one: 10,000 characters is 80 cents of speech for $6 a month. On speech alone, Starter is buying platform access, not characters.</p>

<h2 id="characters">What counts as a character</h2>

<p>Both character-priced vendors are explicit, and both count more than the words. Google counts spaces and newlines, and every SSML tag except the <code>&lt;mark&gt;</code> tag. Amazon bills Speech Marks as characters at the same rate as speech, which matters for lip-sync: its own avatar example charges 2,500 characters of speech plus 2,500 characters of Speech Marks, doubling the line.</p>

<p>Neither is a rounding error at scale. A script with a pause tag on every line, or a video pipeline that needs word timings for every sentence, pays for the markup as if it were dialogue.</p>

<h2 id="worked">A ten-minute narration, priced</h2>

<p>Ten minutes is roughly 10,000 characters at ElevenLabs' ratio. On the published rates that narration costs $0.80 on ElevenLabs v4, $0.40 on v4 Turbo, $0.30 on Google Chirp 3 HD, $0.16 on Polly Neural, $0.14 on Gemini 3.8 Flash TTS today and $0.27 from 1 January, $0.03 on Polly Standard.</p>

<p>Now make a hundred of them. The same 1,000 minutes is $800 on ElevenLabs v4, $400 on v4 Turbo, $300 on Chirp 3 HD, $160 on Polly Neural, $135 on Gemini 3.8 Flash TTS at today's price and $270 at next year's. That is the number worth putting in a plan, and it is the number the per-character prices never show.</p>

<p>The comparison this site made for video, where every vendor's rate is reduced to dollars per second of output and then to dollars per second you keep after retakes, is in <a href="ai-video-cost-per-second.html">what AI video really costs per second</a>. Speech has no retake problem of the same kind, because a sentence is generated in one pass, so the published rate converts to the budget without a multiplier.</p>

<h2 id="limits-of-this">What this piece does not tell you</h2>

<p>It does not tell you which voice sounds better. I have not listened to any of these models side by side and will not pretend otherwise; nothing on a pricing page says anything about quality, and the words "emotive", "lifelike" and "studio-grade" are marketing, not measurements. It does not cover voice cloning, licensing or consent, which is a separate problem from price. And it cannot tell you how long your own script will take to read: the characters-per-minute ratio depends on the text, and the two published ratios here differ by 39% before your script has any say.</p>

<p>Every figure was read on 31 December 2026, and one of them changes the next day.</p>

<h2>Sources</h2>
<ol class="sources">
  <li>ElevenLabs per-1,000-character prices, the plan allowances and the page's own character-to-minute equivalences: <a href="https://elevenlabs.io/pricing/api" rel="nofollow noopener">elevenlabs.io/pricing/api</a></li>
  <li>Google Cloud Text-to-Speech character prices, free allowances, Gemini TTS token prices for both date ranges, the 25-audio-tokens-per-second definition and the character-counting rules: <a href="https://cloud.google.com/text-to-speech/pricing" rel="nofollow noopener">cloud.google.com/text-to-speech/pricing</a></li>
  <li>Amazon Polly per-million-character prices, Speech Marks billing, free tier and the "1 million characters ~ 23 hours, 8 min" examples: <a href="https://aws.amazon.com/polly/pricing/" rel="nofollow noopener">aws.amazon.com/polly/pricing</a></li>
</ol>
<p class="sources">All three pages read on 31 December 2026, signed out, in US dollars, excluding tax. Per-minute figures are the published rate multiplied by the vendor's own characters-per-minute ratio where it publishes one, and by 1,000 characters a minute where it does not, which is stated in the text. The ten-minute and hundred-narration totals are arithmetic on those figures, not quotes from any vendor. No listening test or quality comparison is claimed.</p>
