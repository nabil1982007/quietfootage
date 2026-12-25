---
title: 'What an hour of transcription actually costs'
description: 'Four vendors publish their speech-to-text rates in three different units. Converted to the same hour of audio, the same job runs from 15 cents to $2.04. The vendors'' own figures, read on 25 December 2026.'
lede: 'Transcription is priced per minute, per hour, or per second of audio, depending on which vendor you ask, which makes the pages hard to compare at a glance. Put them all on one hour and the spread is more than thirteen to one, before a single add-on.'
source_note: 'Deepgram, AssemblyAI, Google Cloud Speech-to-Text and OpenAI pricing pages, all read on 25 December 2026'
summary: 'Per hour of audio: AssemblyAI $0.15 to $2.04 on OpenAI, with Deepgram in the middle and Google ranging from $0.18 to $0.96 depending on volume and mode. Diarization and keyterms add up to another $0.12 an hour.'
card_summary: 'Four rate cards, three different units, one hour of audio. Where the real spread is, what the add-ons cost, and how volume moves the number.'
section: 'AI tools'
date: 2026-12-25T11:45
read_time: 7
image: 'assets/shots/deepgram-stt-rates.webp'
image_alt: 'Deepgram pricing table listing Flux STT English at $0.0065 per minute, Flux STT Multilingual at $0.0078, Nova-3 Monolingual at $0.0048 and Nova-3 Multilingual at $0.0058'
image_w: 1000
image_h: 657
---
<figure class="shot">
  <img src="../assets/shots/deepgram-stt-rates.webp" alt="Deepgram pricing table listing Flux STT English at $0.0065 per minute, Flux STT Multilingual at $0.0078, Nova-3 Monolingual at $0.0048 and Nova-3 Multilingual at $0.0058" width="1000" height="657" loading="lazy" decoding="async">
  <figcaption>Deepgram's speech-to-text rates at deepgram.com/pricing, captured 25 December 2026. Nova-3 Monolingual is $0.0048 per minute, which is $0.288 an hour. The struck-through figures are the list prices the current ones replaced. Screenshot from Deepgram's public page, not from an account.</figcaption>
</figure>

<h2 id="raw">Four cards, three units, one hour</h2>
<p>Speech-to-text is sold by the minute, by the hour, or by the second, and no two of the four vendors I read on 25 December 2026 chose the same one. Deepgram and Google quote per minute. AssemblyAI quotes per hour. OpenAI quotes per minute for its live transcription model. The numbers are not hard to convert, but the conversion is the whole comparison, so here it is done.</p>
<div class="table-wrap">
  <table>
    <caption>Published rates converted to one hour of audio, read 25 December 2026</caption>
    <thead><tr><th>Service and model</th><th class="num">Per hour</th></tr></thead>
    <tbody>
      <tr><td>AssemblyAI Universal-2 <small>($0.15 / hr)</small></td><td class="num">$0.15</td></tr>
      <tr><td>Google Speech-to-Text, dynamic batch <small>($0.003 / min)</small></td><td class="num">$0.18</td></tr>
      <tr><td>AssemblyAI STT-3.7 <small>($0.21 / hr)</small></td><td class="num">$0.21</td></tr>
      <tr><td>Deepgram Nova-3 Monolingual <small>($0.0048 / min)</small></td><td class="num">$0.288</td></tr>
      <tr><td>Deepgram Nova-3 Multilingual <small>($0.0058 / min)</small></td><td class="num">$0.348</td></tr>
      <tr><td>Deepgram Flux STT English <small>($0.0065 / min)</small></td><td class="num">$0.39</td></tr>
      <tr><td>Google Speech-to-Text, standard <small>($0.016 / min)</small></td><td class="num">$0.96</td></tr>
      <tr><td>OpenAI gpt-live-transcribe <small>($0.017 / min)</small></td><td class="num">$1.02</td></tr>
      <tr><td>OpenAI gpt-realtime-translate <small>($0.034 / min)</small></td><td class="num">$2.04</td></tr>
    </tbody>
  </table>
</div>
<p>The cheapest hour on that list costs fifteen cents. The dearest costs two dollars and four cents, and it is a translation model rather than a straight transcription one, so the fair comparison for plain speech-to-text is the $1.02 line: still nearly seven times the cheapest.</p>
<p>None of those figures is a mistake or a special offer. They are what the four vendors charge for the same sixty minutes of audio, in the same currency, on the same day.</p>

<h2 id="hour">What an hour actually is</h2>
<p>Before the price matters, the unit does. A meeting that runs forty-seven minutes is not an hour, and how a vendor counts the odd minutes changes the total more than people expect.</p>
<p>Deepgram says on its own pricing page that it bills per second, with no block-based rounding for normal audio requests, and that multichannel audio bills by total processed duration across the channels. A ninety-second voice note is billed as ninety seconds. A two-person interview recorded as two separate channels bills both channels, which is the honest way to do it and also doubles that file.</p>
<p>Google's standard recognition is quoted per minute with volume tiers, which I come back to below. AssemblyAI's card is quoted per hour, and its add-ons are quoted per hour too, so the arithmetic stays in one unit. OpenAI's live model is quoted per minute, which suits the thing it does: it transcribes as the audio arrives rather than in a batch afterwards.</p>
<p>The practical consequence is that a vendor quoting the lower per-minute number is not automatically cheaper for your workload. If you send thousands of short clips, per-second billing is worth more than a cent off the minute rate. If you send long recordings, it is worth almost nothing.</p>

<h2 id="add">The add-ons that move the number</h2>
<p>Plain transcription is the cheap part. The moment you need to know who said what, or you want a list of names transcribed correctly, the price changes, and both vendors that publish add-on rates charge for them per minute or per hour rather than as a plan upgrade.</p>
<div class="table-wrap">
  <table>
    <caption>Published add-on rates, converted to one hour, read 25 December 2026</caption>
    <thead><tr><th>Add-on</th><th class="num">As published</th><th class="num">Per hour</th></tr></thead>
    <tbody>
      <tr><td>Deepgram speaker diarization</td><td class="num">+$0.0020 / min</td><td class="num">+$0.12</td></tr>
      <tr><td>Deepgram redaction</td><td class="num">+$0.0020 / min</td><td class="num">+$0.12</td></tr>
      <tr><td>Deepgram keyterm prompting</td><td class="num">+$0.0013 / min</td><td class="num">+$0.078</td></tr>
      <tr><td>AssemblyAI speaker diarization</td><td class="num">+$0.02 / hr</td><td class="num">+$0.02</td></tr>
      <tr><td>AssemblyAI keyterms</td><td class="num">+$0.05 / hr</td><td class="num">+$0.05</td></tr>
      <tr><td>AssemblyAI medical or veterinary mode</td><td class="num">+$0.15 / hr</td><td class="num">+$0.15</td></tr>
    </tbody>
  </table>
</div>
<p>This is where the ranking gets interesting. Speaker labels on Deepgram's Nova-3 Monolingual take that hour from $0.288 to $0.408. The same feature on AssemblyAI's Universal-2 takes its hour from $0.15 to $0.17. The gap between the two vendors widens from roughly two to one against Deepgram to roughly two and a half to one, purely because one charges twelve cents an hour for the feature and the other charges two.</p>
<p>Deepgram does include smart formatting at no cost, which its page states plainly, so that one is not on the list. Its keyterm prompting is the cheapest of the add-ons at just under eight cents an hour. Redaction, which matters if the audio contains anything you would rather not store, costs the same as diarization.</p>
<p>AssemblyAI's medical and veterinary mode is the one add-on that doubles a bill rather than nudging it: fifteen cents on top of fifteen makes a Universal-2 hour cost thirty cents, which is still below Deepgram's base rate.</p>

<h2 id="volume">What volume does</h2>
<p>Only Google publishes a real volume ladder on the page I read. Standard recognition is $0.016 per minute up to 500,000 minutes a month, then $0.01, then $0.008, then $0.004 above two million minutes. In hours, that is $0.96, then $0.60, then $0.48, then $0.24.</p>
<p>That ladder matters because it crosses the other vendors. At the bottom of it, Google's standard rate is six times Deepgram's. At the top, at $0.24 an hour, it is below Deepgram's monolingual rate and only nine cents above AssemblyAI's Universal-2. A team transcribing two million minutes a month is not shopping in the same market as a team transcribing twenty hours.</p>
<p>Deepgram's page has a second column, Growth, which is lower than pay-as-you-go across the board: $0.0042 a minute for Nova-3 Monolingual against $0.0048, $0.0050 for Multilingual against $0.0058, $0.0057 for Flux English against $0.0065. That takes a monolingual hour from $0.288 to $0.252, a saving of about thirteen percent. The page does not say what qualifies you for the column, so treat it as a rate to ask about rather than one to plan on.</p>
<p>AssemblyAI's card is flat: $0.15 an hour for Universal-2, $0.21 for STT-3.7, no tiers shown. Flat is worth something on its own. You can forecast a year of it without modelling a ladder.</p>
<p>One more number worth doing the arithmetic on: Deepgram advertises a $200 credit before pay-as-you-go starts. At $0.0048 a minute, $200 buys about 41,600 minutes, which is roughly 693 hours of monolingual audio. That is arithmetic on the vendor's own two figures, not a claim about what the credit covers.</p>

<h2 id="archive">A thousand hours</h2>
<p>Single hours are easy to wave away. Archives are where the choice actually shows up, so here is the same job at a thousand hours of audio, using the rates above and nothing else.</p>
<div class="table-wrap">
  <table>
    <caption>One thousand hours of audio, arithmetic on the rates above</caption>
    <thead><tr><th>Service</th><th class="num">Per hour</th><th class="num">1,000 hours</th></tr></thead>
    <tbody>
      <tr><td>AssemblyAI Universal-2</td><td class="num">$0.15</td><td class="num">$150</td></tr>
      <tr><td>Google, dynamic batch</td><td class="num">$0.18</td><td class="num">$180</td></tr>
      <tr><td>AssemblyAI STT-3.7</td><td class="num">$0.21</td><td class="num">$210</td></tr>
      <tr><td>Deepgram Nova-3 Monolingual</td><td class="num">$0.288</td><td class="num">$288</td></tr>
      <tr><td>Deepgram Nova-3 Monolingual with diarization</td><td class="num">$0.408</td><td class="num">$408</td></tr>
      <tr><td>Google, standard, first tier</td><td class="num">$0.96</td><td class="num">$960</td></tr>
      <tr><td>OpenAI gpt-live-transcribe</td><td class="num">$1.02</td><td class="num">$1,020</td></tr>
    </tbody>
  </table>
</div>
<p>Fifteen hundred dollars is the difference between the top and the bottom of that table for the same thousand hours. That is not a rounding error, and it is not a reason on its own to pick the cheapest row either. Batch transcription you can wait a day for is a different product from live transcription of a call as it happens, and the pages price them differently because they are different.</p>
<p>The useful reading is narrower: if you are paying the standard rate on a service that has a batch mode, you are paying five times the batch price for speed you may not need. Google's dynamic batch rate of $0.003 a minute is a fifth of its standard rate, and the only thing it asks in return is that you can wait.</p>

<h2 id="check">What I would check before committing</h2>
<ul>
  <li>Convert everything to hours before comparing. A per-minute rate looks smaller than a per-hour rate by a factor of sixty, and that is the whole trick.</li>
  <li>Decide whether you need speaker labels first, then compare. Diarization costs twelve cents an hour on one vendor and two on another, which is enough to flip a close call.</li>
  <li>Check the billing granularity if you send short files. Per-second billing is worth more than a discount when your average file is under two minutes.</li>
  <li>Look for a batch mode before you look for a cheaper vendor. A fifth of the standard rate for work you can queue is the largest single lever on any of these pages.</li>
  <li>Ask what the cheaper column requires. Deepgram's Growth rates are lower across the board, and the page does not say how you get them.</li>
</ul>
<p>None of this is a quality comparison, and I have not measured word error rates on any of these services. The rates, the tiers and the add-on prices are the vendors' own figures read on 25 December 2026; the per-hour conversions, the thousand-hour totals and the 693 hours of credit are arithmetic on them.</p>

<ol class="sources">
  <li>Deepgram per-minute speech-to-text rates, the Growth column, the per-second billing note and the $200 credit: <a href="https://deepgram.com/pricing" rel="nofollow noopener">deepgram.com/pricing</a></li>
  <li>AssemblyAI per-hour rates for Universal-2 and STT-3.7, plus diarization, keyterms and medical mode add-ons: <a href="https://assemblyai.com/pricing" rel="nofollow noopener">assemblyai.com/pricing</a></li>
  <li>Google Cloud Speech-to-Text per-minute rates, the volume tiers and the dynamic batch rate: <a href="https://cloud.google.com/speech-to-text/pricing" rel="nofollow noopener">cloud.google.com/speech-to-text/pricing</a></li>
  <li>OpenAI gpt-live-transcribe and gpt-realtime-translate per-minute rates: <a href="https://platform.openai.com/docs/pricing" rel="nofollow noopener">platform.openai.com pricing</a></li>
</ol>
<p class="sources">All pages read on 25 December 2026, in US dollars, standard pay-as-you-go tier unless stated. Per-hour figures are the vendors' published rates multiplied by sixty, or the published hourly rate as printed; the thousand-hour totals and the credit conversion are arithmetic on those rates. No usage of my own is described here.</p>
