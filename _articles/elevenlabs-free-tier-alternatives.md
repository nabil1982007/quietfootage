---
title: 'ElevenLabs free tier and the free alternatives worth using'
description: 'ElevenLabs'' free plan gives 10,000 credits a month, about ten minutes of speech, and no commercial licence. Here is what that means in practice, and three alternatives with published prices per million characters.'
lede: 'ElevenLabs'' free plan gives you 10,000 credits a month, which is about ten minutes of speech, and a licence that forbids commercial use. That second part is the one that matters. If the voice is going into a monetised video, the free tier is a test drive, not a plan. Three API services will do the same job for cents per video.'
source_note: 'ElevenLabs and the alternatives'' own pages, read on 13 December 2026'
summary: 'What the free plan''s licence allows, what a minute of speech costs on each plan, and three cheaper APIs with published rates.'
card_summary: 'Ten minutes of speech a month and no commercial licence. Three API services that do the same job for four to sixty cents per ten-minute video.'
section: 'AI tools'
date: 2026-12-13T17:00
read_time: 7
image: 'assets/shots/elevenlabs-pricing-plans.webp'
image_alt: 'ElevenLabs'' pricing page comparing the Free plan at $0 a month with 10,000 credits a month and the Starter plan at $6 a month with 30,000 credits a month'
image_w: 1152
image_h: 1560
---
<figure class="shot">
  <img src="../assets/shots/elevenlabs-pricing-plans.webp" alt="ElevenLabs' pricing page comparing the Free plan at $0 a month with 10,000 credits a month and the Starter plan at $6 a month with 30,000 credits a month" width="1152" height="1560" loading="lazy" decoding="async">
  <figcaption>ElevenLabs' pricing page at elevenlabs.io/pricing, captured 13 December 2026. Screenshot from ElevenLabs' site, not from an account. Prices can change after that date.</figcaption>
</figure>

<h2>What the free tier actually allows</h2>
<p>ElevenLabs' pricing page lists the Free plan at $0 with 10,000 credits per month, and includes text to speech, speech to text, sound effects, voice design, music, productions and image. The details that decide whether you can use it:</p>
<ul>
  <li><strong>One credit is one character</strong> for text to speech on the website. Their API is cheaper for some models: Eleven v4, v3 and Multilingual v2 cost one credit per character, while Turbo, Flash and v3 Conversational cost half a credit.</li>
  <li><strong>Ten minutes of speech.</strong> ElevenLabs' own model table equates about 1,000 characters with a minute of audio, so 10,000 credits is roughly ten minutes a month.</li>
  <li><strong>No commercial licence.</strong> Their help centre says the free plan does not include a commercial licence and cannot be used for any commercial purpose.</li>
  <li><strong>Attribution if you publish anyway.</strong> Content made on the free plan, or while signed out, must credit ElevenLabs by including "elevenlabs.io" or "11.ai" in the title. Music made on the free plan has to reference "Eleven Music".</li>
  <li><strong>No rollover.</strong> Free credits reset each billing cycle and do not roll over. Paid credits roll over for up to two months.</li>
  <li><strong>Video is limited.</strong> Image and video generation is included from Starter upward. Free gets images only, up to three a day, and API access to image and video needs Pro.</li>
</ul>
<p>So the honest summary: ten minutes of speech a month for testing, and a watermark-style attribution requirement that makes the output unusable as a finished voiceover for anything you are trying to earn from.</p>

<h2>What the paid plans cost per minute</h2>
<p>If you want ElevenLabs specifically, the cheapest legitimate route is Starter at $6 a month, or $5 on annual billing, with a $1 first month. That is a 30,000 credit allowance, about thirty minutes of speech.</p>
<div class="table-wrap">
  <table class="stack">
    <caption>ElevenLabs plans, credits and the implied cost per minute of speech. On a phone each row reads as a label and its value.</caption>
    <thead><tr><th>Plan</th><th class="num">Monthly price</th><th class="num">Credits</th><th class="num">Minutes of speech</th><th class="num">$ per minute</th><th>Commercial licence</th></tr></thead>
    <tbody>
      <tr><td data-label="Plan">Free</td><td class="num" data-label="Monthly price">$0</td><td class="num" data-label="Credits">10,000</td><td class="num" data-label="Minutes of speech">~10</td><td class="num" data-label="$ per minute">—</td><td data-label="Commercial licence">No</td></tr>
      <tr><td data-label="Plan">Starter</td><td class="num" data-label="Monthly price">$6 ($5 annual)</td><td class="num" data-label="Credits">30,000</td><td class="num" data-label="Minutes of speech">~30</td><td class="num" data-label="$ per minute">$0.20</td><td data-label="Commercial licence">Yes</td></tr>
      <tr><td data-label="Plan">Creator</td><td class="num" data-label="Monthly price">$22 ($18.33 annual)</td><td class="num" data-label="Credits">121,000</td><td class="num" data-label="Minutes of speech">~121</td><td class="num" data-label="$ per minute">$0.18</td><td data-label="Commercial licence">Yes</td></tr>
      <tr><td data-label="Plan">Pro</td><td class="num" data-label="Monthly price">$99 ($82.50 annual)</td><td class="num" data-label="Credits">600,000</td><td class="num" data-label="Minutes of speech">~600</td><td class="num" data-label="$ per minute">$0.17</td><td data-label="Commercial licence">Yes</td></tr>
    </tbody>
  </table>
</div>
<p>The minutes column is mine, converting credits at one credit per character and 1,000 characters per minute. The dollars per minute assume you use every credit, which is generous: unused credits roll over for two months on paid plans, but they do not roll forever.</p>
<p>Seventeen to twenty cents a minute does not sound like much until you compare it. A ten-minute faceless video is 10,000 characters, so the voice alone is $1.70 to $2.00 on ElevenLabs' paid tiers, and 10,000 credits of the free allowance is the whole month.</p>

<h2>Three alternatives with published prices</h2>
<p>All three are pay-as-you-go APIs billed per character or per second of audio, with no subscription and no attribution requirement. Prices are from each vendor's own pricing page today.</p>
<div class="table-wrap">
  <table class="stack">
    <caption>Text-to-speech prices per million characters, and the implied cost per minute at 1,000 characters a minute. On a phone each row reads as a label and its value.</caption>
    <thead><tr><th>Service and model</th><th class="num">$ per 1M characters</th><th class="num">$ per minute</th><th>Notes</th></tr></thead>
    <tbody>
      <tr><td data-label="Service and model">Amazon Polly, Standard</td><td class="num" data-label="$ per 1M characters">$4.00</td><td class="num" data-label="$ per minute">$0.004</td><td data-label="Notes">Free tier includes 5 million characters a month</td></tr>
      <tr><td data-label="Service and model">Amazon Polly, Neural</td><td class="num" data-label="$ per 1M characters">$16.00</td><td class="num" data-label="$ per minute">$0.016</td><td data-label="Notes">Free tier 1 million characters a month for the first 12 months</td></tr>
      <tr><td data-label="Service and model">Amazon Polly, Generative</td><td class="num" data-label="$ per 1M characters">$30.00</td><td class="num" data-label="$ per minute">$0.030</td><td data-label="Notes">Newest voices, same API</td></tr>
      <tr><td data-label="Service and model">Google Gemini 3.8 Flash-Lite TTS</td><td class="num" data-label="$ per 1M characters">$6.00 per 1M audio tokens</td><td class="num" data-label="$ per minute">$0.009</td><td data-label="Notes">Google quotes $0.0015 per 10 seconds through 31 December 2026</td></tr>
      <tr><td data-label="Service and model">Google Gemini 3.8 Flash TTS</td><td class="num" data-label="$ per 1M characters">$9.00 per 1M audio tokens</td><td class="num" data-label="$ per minute">$0.0135</td><td data-label="Notes">$0.00225 per 10 seconds now, doubling on 1 January 2027</td></tr>
      <tr><td data-label="Service and model">MiniMax speech-2.8-turbo</td><td class="num" data-label="$ per 1M characters">$60.00</td><td class="num" data-label="$ per minute">$0.060</td><td data-label="Notes">Cloning $1.50 per voice, voice design $3</td></tr>
      <tr><td data-label="Service and model">MiniMax speech-2.8-hd</td><td class="num" data-label="$ per 1M characters">$100.00</td><td class="num" data-label="$ per minute">$0.100</td><td data-label="Notes">Same features, higher quality tier</td></tr>
    </tbody>
  </table>
</div>
<p>The gap is large. The same ten-minute voiceover costs about four cents on Polly Standard, nine to fourteen cents on Google's TTS models, sixty cents on MiniMax's turbo tier, and around two dollars on ElevenLabs Starter. You are paying roughly twenty to fifty times Polly's price for ElevenLabs' voice quality and its studio interface. Whether that is worth it depends entirely on whether the voice is the product.</p>

<h3>Amazon Polly: the cheapest voice that works</h3>
<p>Polly's Standard voices are $4 per million characters, and the free tier gives five million characters a month, which is over eighty hours of speech before you pay anything. Neural voices cost four times as much and sound better; Generative voices cost $30 per million and are the closest to a modern AI voice. The trade-off is control: you get an API, SSML and a set of voices, not a studio with sliders.</p>

<h3>Google Gemini TTS: the best price for a natural voice</h3>
<p>Google's 3.8 Flash TTS models are billed per audio token, which works out to $0.00225 per ten seconds of audio on the Flash model and $0.0015 on Flash-Lite, both through 31 December 2026. Both prices double on 1 January 2027, which is worth planning around if you are building something recurring. The free tier exists but Google states it uses your data to improve its products, so keep it out of client work.</p>

<h3>MiniMax: cloning without the subscription</h3>
<p>MiniMax charges $60 per million characters on speech-2.8-turbo and $100 on the hd tier, with rapid voice cloning at $1.50 per voice and voice design at $3 per voice, charged when the voice is first used. If you want your own voice in the videos and you do not want a monthly plan, this is the cheapest route to a cloned voice in the table.</p>

<h2>The same video, four ways</h2>
<p>A ten-minute faceless video, about 10,000 characters of script:</p>
<ul>
  <li><strong>ElevenLabs free:</strong> exactly one video a month, with no commercial licence and an attribution requirement. Fine for testing, not for publishing.</li>
  <li><strong>ElevenLabs Starter:</strong> three videos a month for $6, commercial licence included. Around $2.00 per video.</li>
  <li><strong>Google Gemini 3.8 Flash TTS:</strong> about $0.14 per video today, $0.27 from January 2027.</li>
  <li><strong>Amazon Polly Neural:</strong> about $0.16 per video, with the first million characters each month free for a year.</li>
</ul>
<p>The comparison decides one thing: whether the voice is the product or the wallpaper. Under screen recordings and b-roll, the cheapest published rate wins and nobody watching will tell the difference. Where the voice carries the piece, the gap between a free plan with no commercial licence and a $6 month with one is the whole decision, and the per-video cost stops mattering.</p>

<h2>Where the free tier runs out</h2>
<ul>
  <li><strong>At the licence.</strong> Ten minutes of speech you cannot monetise is not a free tier for a channel; it is a sample.</li>
  <li><strong>At the attribution.</strong> Putting "elevenlabs.io" in your video title to satisfy the licence is a strange look for a channel about tools.</li>
  <li><strong>At ten minutes.</strong> One long video, or three short ones with retakes, and the month is gone.</li>
  <li><strong>At the API.</strong> If you want to automate the voiceover, the API is a paid feature from Pro upward for image and video, and paid plans are where the commercial licence lives anyway.</li>
  <li><strong>At the next month.</strong> Free credits do not roll over. There is no saving up for a bigger project.</li>
</ul>

<h2>What I would do</h2>
<p>Use the free 10,000 credits to compare voices on your own script, which is the only way to hear whether a voice suits your writing. Then decide what the voice is worth. If it is a background narration under screen recordings, Polly Neural or Gemini Flash-Lite at under two cents a minute is the rational buy, and nobody watching will know. If the voice is the thing people come for, pay ElevenLabs $6 for the month you need it, because at that point the twenty cents a minute is the cheapest part of the production.</p>
<p>What I would not do is publish on the free plan and hope the attribution rule goes unnoticed. It is written down in their help centre, and it is the kind of thing that surfaces the week a video starts working.</p>
<p>Put a number on the voice the way you would on any other input: the monthly price divided by the videos you will actually publish. One $6 month is a single video's worth of testing if you publish once, and cheap if you publish three. What does not work is carrying the subscription through months when nothing ships.</p>

<h2>Sources</h2>
<ol class="sources">
  <li>ElevenLabs pricing, plans and credits per plan: <a href="https://elevenlabs.io/pricing" rel="nofollow noopener">https://elevenlabs.io/pricing</a></li>
  <li>ElevenLabs help centre, commercial use and attribution on the free plan: <a href="https://elevenlabs.io/docs/help-center/legal/can-i-publish-the-content-i-generate-on-the-platform" rel="nofollow noopener">elevenlabs.io - can I publish the content I generate</a></li>
  <li>ElevenLabs model documentation, character limits and approximate audio duration: <a href="https://elevenlabs.io/docs/models" rel="nofollow noopener">https://elevenlabs.io/docs/models</a></li>
  <li>Amazon Polly pricing, per-character rates and free tier: <a href="https://aws.amazon.com/polly/pricing/" rel="nofollow noopener">https://aws.amazon.com/polly/pricing/</a></li>
  <li>Google Gemini API pricing, Gemini 3.8 Flash TTS and Flash-Lite TTS: <a href="https://ai.google.dev/gemini-api/docs/pricing" rel="nofollow noopener">https://ai.google.dev/gemini-api/docs/pricing</a></li>
  <li>MiniMax API pricing, text to speech, voice design and cloning: <a href="https://platform.minimax.io/docs/pricing/overview" rel="nofollow noopener">https://platform.minimax.io/docs/pricing/overview</a></li>
</ol>
<p class="sources">Read on 13 December 2026, in US dollars. Per-minute figures assume 1,000 characters per minute of speech and are conversions of the published rates, not vendor quotes. Taxes excluded. Google's TTS prices change on 1 January 2027.</p>
