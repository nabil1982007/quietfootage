---
title: 'What a model retirement does to working code'
description: 'OpenAI, Anthropic and Google all publish a shutdown date for the model IDs in your code. Two of them stop answering on that date. The third keeps answering with a different model at a different price, which is the harder failure to notice.'
lede: 'A retired model ID is not an outage. It is a scheduled change to what your code means, announced months ahead on a page nobody has bookmarked. Two of the three vendors below make the request fail when the date arrives. The third keeps answering, with a different model, at a different rate, and the only thing that changed is your bill.'
source_note: 'OpenAI, Anthropic and Google model deprecation pages, all read on 29 December 2026'
summary: 'The same request can fail with a 404, stop being accepted, or quietly reroute to a different model at a different rate. What the three deprecation pages actually promise, and the dates they print for the next twelve months.'
card_summary: 'Two vendors break your request on the shutdown date. One reroutes it to a different model at a different price. The dates, the IDs, and the notice period that is shorter than the policy says.'
section: 'Tech news'
date: 2026-12-29T11:45
read_time: 7
image: 'assets/shots/openai-deprecations-2026-12-29.webp'
image_alt: 'OpenAI''s Upcoming deprecations table: tts-1 and tts-1-hd shut down on 6 January 2027, gpt-4o, gpt-4o-2024-08-06 and gpt-4o-2024-11-20 on 14 January 2027, gpt-4.1 and gpt-4.1-mini on the same date, with gpt-6-luna named as the replacement'
image_w: 893
image_h: 590
---
<figure class="shot" style="margin-bottom:1.2rem">
  <picture>
    <source media="(max-width:30rem)" srcset="../assets/shots/openai-deprecations-2026-12-29-phone.webp">
    <img src="../assets/shots/openai-deprecations-2026-12-29.webp" alt="OpenAI's Upcoming deprecations table: tts-1 and tts-1-hd shut down on 6 January 2027, gpt-4o, gpt-4o-2024-08-06 and gpt-4o-2024-11-20 on 14 January 2027, gpt-4.1 and gpt-4.1-mini on the same date, with gpt-6-luna named as the replacement" width="893" height="590" loading="lazy" decoding="async">
  </picture>
  <figcaption>OpenAI's deprecations page at platform.openai.com/docs/deprecations, captured 29 December 2026 with the Upcoming deprecations table in view. The page now serves from developers.openai.com/api/docs/deprecations. Each row is one shutdown date and the exact model IDs it applies to, and the gpt-4o row is the one to look at: the alias and both dated snapshots stop on the same day. Screenshot of the public documentation page, not from an account.</figcaption>
</figure>

<p>Every model in your code has a date on it, printed on a page you have probably never opened. OpenAI, Anthropic and Google each publish a table of model IDs, shutdown dates and replacements, and all three tables are public, dated and specific. What they do not share is the answer to the only question that matters on the day: what happens to a request that still names the old ID.</p>

<p>I read all three pages today. Two of them say the request fails. One says the request goes somewhere else.</p>

<h2 id="definitions">Three definitions of retired</h2>
<div class="table-wrap">
  <table class="stack">
    <caption>What each vendor's deprecation page says about a model that has passed its shutdown date, read on 29 December 2026.</caption>
    <thead><tr><th>Page</th><th>What the page calls the end</th><th>What your request gets</th><th>Notice it prints</th></tr></thead>
    <tbody>
      <tr><td data-label="Page">OpenAI, deprecations</td><td data-label="End state">Shutdown</td><td data-label="Your request">"The model no longer accepts requests through the standard API"</td><td data-label="Notice">6 months for generally available models, 3 months for specialized variants and image models, previews "such as 2 weeks"</td></tr>
      <tr><td data-label="Page">Anthropic, model deprecations</td><td data-label="End state">Retired</td><td data-label="Your request">"Requests to retired models fail"; on the Claude API the Messages API returns a 404 not_found_error</td><td data-label="Notice">"At least 60 days" for publicly released models</td></tr>
      <tr><td data-label="Page">Google, Gemini deprecations</td><td data-label="End state">Shutdown</td><td data-label="Your request">"Completely turned off, and the endpoint is no longer available"; for the deprecated models still listed, the endpoint routes to the replacement at the replacement's rates</td><td data-label="Notice">"Earliest possible dates", with the exact date "communicated to users with advance notice"</td></tr>
    </tbody>
  </table>
</div>
<p>The third row is the one worth reading twice. On Google's page, a deprecated model is not necessarily an endpoint that stops. For the Gemini 2.5 models the endpoint stayed up and changed what it does.</p>

<h2 id="loud">The two that fail loudly</h2>
<p>OpenAI's page is a list of dates with a notice date beside each one. Shutdown is defined as a state, not an error code, and the page's own migration section warns against reading too much into the error you do see: "A <code>model_not_found</code> error alone doesn't confirm retirement." The instruction is to check the model list for a <code>shutdown_date</code> field, and a value of <code>null</code> means no date has been announced. The table is the authority; the error is a hint.</p>
<p>The nearest dates on it are 6 January 2027 for <code>tts-1</code> and <code>tts-1-hd</code>, 14 January 2027 for <code>gpt-4o</code>, <code>gpt-4o-mini</code>, <code>gpt-4.1</code> and <code>gpt-4.1-mini</code>, and 20 January 2027 for the realtime and audio models. Later rows run to 1 April 2027 for <code>gpt-5.1</code> and <code>gpt-5.3-codex</code>, and 1 June 2027 for <code>gpt-realtime-2</code> and <code>gpt-live-1</code>.</p>
<p>Anthropic's page uses four states rather than three, and the one that matters is Retired: the model is no longer available and requests to it fail. The table prints a deprecated date and a tentative retirement date for each model. The nearest is <code>claude-opus-4-5-20251101</code>, deprecated on 23 November 2026 and due to retire on 22 January 2027, with <code>claude-opus-5-6</code> or <code>claude-opus-5-5</code> named as the replacement. That is 60 days, exactly what the notice section promises. The most recent retirement was <code>claude-sonnet-4-5-20250929</code>, on 30 November 2026, a month ago.</p>
<p>Both pages also carry a caveat that is easy to skip. OpenAI says a retirement notice covering only ChatGPT or Codex does not set an API shutdown date. Anthropic goes further: its dates apply to the Claude API, Claude Platform on AWS, Claude on Google Cloud where Anthropic manages it, and Microsoft Foundry, while partner-operated platforms, including Amazon Bedrock and Google-managed Claude on Google Cloud, "set their own retirement schedules". The same model ID can be retired on one platform and alive on another on the same afternoon.</p>

<h2 id="quiet">The one that does not fail</h2>
<p>Google's page opens by defining shutdown as the endpoint being turned off, then describes what actually happened to the models most people were calling.</p>
<p><code>gemini-2.5-pro</code> has a shutdown date of 1 December 2026. Requests to it "automatically route to the replacement model, <code>gemini-3.8-flash</code>, at Gemini 3.8 Flash rates". <code>gemini-2.5-flash</code> went the same day, routed to <code>gemini-3.5-flash-lite</code> at Gemini 3.5 Flash-Lite rates. <code>gemini-4-argon</code>, released 13 October 2026, was shut down on 15 December 2026 and routes to <code>gemini-4-carbon</code> at Gemini Carbon rates; new projects cannot call it at all.</p>
<p>Three things change at once in those rows, and only one of them is the model name. The model changes, the rate changes, and for the 2.5 models the billing unit changes too: grounding with Google Search and Google Maps moves "from per-prompt to per-query billing, and one prompt can run several queries". A request that returned 200 on 30 November returned 200 on 1 December, ran on a different model, and could cost more than it did the day before.</p>
<p>That is the failure mode worth designing against. A 404 gets noticed within minutes. A reroute gets noticed when someone reads the invoice, or when the output quality shifts and nobody can say why.</p>

<h2 id="pinning">Pinning an ID does not buy time</h2>
<p>The usual advice is to pin a dated snapshot instead of calling a floating alias, on the grounds that a pinned ID cannot change under you. That is true, and it is not the same as having longer.</p>
<p>On OpenAI's table, <code>gpt-4o</code>, <code>gpt-4o-2024-08-06</code> and <code>gpt-4o-2024-11-20</code> share one row and one shutdown date, 14 January 2027. So do <code>gpt-4.1</code> and <code>gpt-4.1-2025-04-14</code>, and <code>gpt-4o-mini</code> and its snapshot. Pinning tells you exactly which model you are running. It does not move the deadline, and on this page it does not soften it either.</p>
<p>On Google's page the pinned ID is the thing being rerouted. <code>gemini-2.5-pro</code> is as pinned as an ID gets, and the routing rule is written against that exact string. Anthropic's table is the one place where pinning and the deadline are separate facts: <code>claude-opus-4-5-20251101</code> carries its own retirement date, and the floating names are retired on schedules of their own.</p>

<h2 id="notice">The notice column against the policy paragraph</h2>
<p>OpenAI's page states the notice periods plainly: at least 6 months for generally available models, at least 3 months for specialized variants of those models and for image generation models, and preview models "may be retired with much shorter notice, such as 2 weeks".</p>
<p>Then the table prints this, for four IDs that are not specialized variants and not previews:</p>
<ul>
  <li><code>gpt-4o</code>: notice 14 October 2026, shutdown 14 January 2027. That is 92 days.</li>
  <li><code>gpt-4o-mini</code>: the same two dates, 92 days.</li>
  <li><code>gpt-4.1</code>: the same two dates, 92 days.</li>
  <li><code>gpt-4.1-mini</code>: the same two dates, 92 days.</li>
</ul>
<p>Three months, on the four most widely used IDs on the page, against a paragraph that promises six. Other rows do match the promise: <code>gpt-realtime</code> was announced 20 July 2026 for a 20 January 2027 shutdown, 184 days, and <code>whisper-1</code> was announced 26 August 2026 for 26 February 2027, also 184. <code>gpt-5.1</code> got 182 days. So the six-month rule is real on this page; it just did not apply to <code>gpt-4o</code>.</p>
<p>I am not going to guess why. What I can say is which column to trust. The policy paragraph describes what the vendor intends. The notice-date column describes what you got, and it is the one that decides how long you have to migrate.</p>

<h2 id="month">What stopped this month</h2>
<p>Retirements are not rare events on a long horizon. In the last five weeks, on these three pages:</p>
<ul>
  <li>11 December 2026: <code>gpt-5</code>, <code>gpt-5-mini</code>, <code>gpt-5-nano</code>, <code>gpt-5-pro</code>, <code>o3</code> and <code>o3-pro</code>, all on one day, announced 11 June 2026.</li>
  <li>1 December 2026: <code>gpt-image-1.5</code>, <code>gpt-image-1-mini</code> and <code>chatgpt-image-latest</code>; and on Google's side, <code>gemini-2.5-pro</code> and <code>gemini-2.5-flash</code>, both rerouted rather than stopped.</li>
  <li>30 November 2026: <code>claude-sonnet-4-5-20250929</code>, retired.</li>
  <li>15 December 2026: <code>gemini-4-argon</code>, rerouted; and OpenAI's self-serve fine-tuning API, which shut "ahead of the original January 6, 2027 cutoff", with the <code>/v1/fine_tuning</code> endpoints returning HTTP 410.</li>
</ul>
<p>That last one has a detail that applies to anyone who has paid to train a model. OpenAI's note says you can still use each fine-tuned model for inference "until its base model shuts down". A fine-tune is not a separate asset with its own life. It is an attachment to a base model, and it expires when the base model does, on the date printed in the row above it.</p>

<h2 id="check">The check that actually works</h2>
<p>None of this needs a monitoring service. It needs the date in a test.</p>
<ul>
  <li>List every model ID your code can send, including the ones inside eval scripts and prompt templates, and look each one up in the vendor's table by its exact string. For a fine-tuned model, OpenAI says to look up the base model ID.</li>
  <li>Read the field, not the error. OpenAI's model list carries a <code>shutdown_date</code> per model, <code>null</code> when nothing is announced. Anthropic's status table prints the state and both dates. Google's tables print a shutdown date or "No shutdown date announced", with the caveat that the date is the earliest possible one.</li>
  <li>Treat a passing request as no evidence at all. On Google's page a deprecated model can still answer, with a different model and a different rate behind it.</li>
  <li>When the date is close, migrate on a real item rather than a smoke test. OpenAI's own guidance is to run one pending item with the credentials, endpoint and settings the updated job will use, wait for a usable result, and only then resume the queue.</li>
</ul>
<p>The arithmetic is the part that makes this urgent rather than tidy. Four IDs that most code written in the last two years still calls have 16 days left at the time of writing, and the replacement named for all four is the same model. If your code names any of them, the migration is not a project you can schedule for the new year; it is a change you make this week, or a bill you pay in January when the endpoint answers with something you did not choose.</p>

<ol class="sources">
  <li>Upcoming and past API deprecations, the shutdown definition, the notice periods, the <code>shutdown_date</code> field, the <code>model_not_found</code> caveat and the self-serve fine-tuning shutdown: <a href="https://platform.openai.com/docs/deprecations" rel="nofollow noopener">platform.openai.com/docs/deprecations</a> (served as developers.openai.com/api/docs/deprecations)</li>
  <li>Model states, the retirement table, the 60-day notice, the 404 <code>not_found_error</code> and the partner-platform caveat: <a href="https://docs.anthropic.com/en/docs/resources/model-deprecations" rel="nofollow noopener">docs.anthropic.com/en/docs/resources/model-deprecations</a></li>
  <li>Gemini model shutdown dates, the rerouting rules for <code>gemini-4-argon</code>, <code>gemini-2.5-pro</code> and <code>gemini-2.5-flash</code>, and the grounding billing change: <a href="https://ai.google.dev/gemini-api/docs/deprecations" rel="nofollow noopener">ai.google.dev/gemini-api/docs/deprecations</a></li>
</ol>
<p class="sources">All three pages read on 29 December 2026, signed out. Every date, model ID and notice period above is quoted from those pages; the day counts (92, 60, 97, 182, 183, 184) are my arithmetic on the dates the pages print, and "16 days left" counts from 29 December 2026 to the 14 January 2027 shutdown. The reasons behind any vendor's notice period are not stated on the pages and are not guessed at here.</p>
