---
title: 'How to turn a script into an AI video'
description: 'Seven steps from a written script to generated footage: cut it into shots the API will accept, set the length in the call rather than the prompt, pick the resolution before you generate, and price every second first. Figures from Google''s and Runway''s own pages, read on 30 December 2026.'
lede: 'A script is written in scenes. A video model is billed in seconds, and it will not accept a scene that runs longer than its own limit. The whole job is turning one into the other without paying for footage you cannot use: cut the script into shots the model accepts, set each shot''s length in the API call, and do the arithmetic before the first generation rather than after the tenth.'
source_note: 'Gemini API video documentation and pricing, Runway''s developer pricing page, and OpenAI''s deprecation page, all read on 30 December 2026'
summary: 'Seven steps from a script to generated footage, with the duration limits, the resolution price ladder and the arithmetic done before the first generation.'
card_summary: 'Shot lengths the APIs actually accept, why the number goes in the call and not the prompt, and what 64 seconds of output costs on four models.'
section: 'AI Workflows & Practical Guides'
date: 2026-12-30T11:45
read_time: 8
image: 'assets/shots/gemini-omni-duration-2026-12-30.webp'
image_alt: 'Gemini API documentation section headed Control video duration: the duration parameter takes any whole second from 3 to 15, the default is 10 seconds, and a duration over 15 returns an invalid argument error'
image_w: 920
image_h: 462
---
<figure class="shot" style="margin-bottom:1.2rem">
  <img src="../assets/shots/gemini-omni-duration-2026-12-30.webp" alt="Gemini API documentation section headed Control video duration: the duration parameter takes any whole second from 3 to 15, the default is 10 seconds, and a duration over 15 returns an invalid argument error" width="920" height="462" loading="lazy" decoding="async">
  <figcaption>Google's Gemini API documentation for Gemini Omni Flash, section "Control video duration", captured 30 December 2026. The page is published at ai.google.dev/gemini-api/docs/omni and now serves from aistudio.google.com/docs/omni. Three rules in one paragraph: the range is 3 to 15 seconds, the default is 10, and a duration set in the call overrides any length written in the prompt. Screenshot of the public documentation page, not from an account.</figcaption>
</figure>

<p>The gap between a script and a finished clip is mostly a units problem. A script counts scenes, beats and lines of dialogue. A generation API counts seconds, pixels and references, and it rejects a request that asks for more than its limit rather than trimming it for you. Everything below is about closing that gap before you spend anything.</p>

<h2 id="shots">Step 1: cut the script into shots the model will accept</h2>

<p>Read the script once with a stopwatch and mark where the picture would change anyway. That is a shot. Then check each shot against the model's own duration range, because that range is not negotiable and it is different on every model.</p>

<p>Gemini Omni Flash, Google's current video model in the Gemini API, takes any whole second from 3 to 15, and defaults to 10 when you say nothing. First-and-last-frame interpolation and per-turn extension are narrower: 3 to 10 seconds each. Kling 3.0 Pro, sold through Runway's API, is documented as 1080p text and image to video at 3 to 15 seconds with optional audio and multishot prompts. Runway's Gen-4.5 and Gen-4 Turbo are sold by the second, and their model cards print a rate rather than a duration range.</p>

<p>A 40-second opening scene in the script is therefore not one shot. It is four shots of ten seconds, or three of fifteen, and the script has to be rewritten so each of them can stand on its own: one camera move, one subject action, one lighting state.</p>

<h2 id="duration">Step 2: put the length in the call, not in the prompt</h2>

<p>This is the mistake that costs the most, because it looks like it should work. Writing "a ten second shot" in the prompt does not set the length. The duration parameter does, and on Gemini Omni Flash it overrides whatever the prompt says. Set it to 15 and the model produces 15 seconds even if the prompt asks for 8. Set it to 21 and the API returns an invalid argument error rather than a long video.</p>

<p>The same applies to the shape. Aspect ratio is a parameter, 16:9 by default and 9:16 for vertical, not a phrase in the prompt. If the finished piece is going to a phone screen, set 9:16 at the call and write the prompt for that frame; asking a landscape generation to "be vertical" wastes the take.</p>

<h2 id="resolution">Step 3: pick the resolution before you generate, because it sets the price</h2>

<p>Resolution is the largest single multiplier in the bill and it is chosen before anything is rendered. Google publishes the ladder as an effective price per second: $0.07 a second at 720p, the default; $0.023 at 360p; $0.104 at 1080p; $0.209 at 4K. The page is explicit that the 1080p and 4K outputs are upscaled, and that 720p is billed at 5,792 tokens per second of video at $12 per million output video tokens.</p>

<p>That is a threefold jump from 720p to 4K for pixels the model did not generate. Unless the delivery is a cinema screen or a broadcast master, 720p is the tier to write and test at, and 1080p is the one to re-render the keepers at. Doing it in the other order means paying 4K rates for the takes you throw away.</p>

<h2 id="audio">Step 4: decide whether the audio is the model's job</h2>

<p>Some models generate a soundtrack with the picture and some charge separately for it, and the difference is a doubling. On Runway's API, Veo 3.1 is 20 credits a second without audio and 40 with it, which at $0.01 a credit is $0.20 against $0.40. Kling 3.0 Standard is 9 credits without audio and 13 with. Gemini Omni Flash includes native audio in the same output price, so there is no second line to weigh.</p>

<p>If the plan is a voice-over and a music bed cut in an editor afterwards, generate silent and pay the lower rate. If the plan is dialogue in shot, the audio has to come from the model, and the price per second roughly doubles on the models that bill it separately.</p>

<h2 id="maths">Step 5: do the arithmetic per shot before the first generation</h2>

<p>Take a 60-second script cut into eight shots of eight seconds. That is 64 seconds of output, and 64 seconds is the number every rate multiplies.</p>

<div class="table-wrap">
  <table class="stack">
    <caption>64 seconds of generated footage at each model's published rate, read 30 December 2026. On a phone each row reads as a label and its value.</caption>
    <thead><tr><th>Model</th><th>Rate</th><th>64 seconds</th></tr></thead>
    <tbody>
      <tr><td data-label="Model">Gemini Omni Flash, 720p</td><td data-label="Rate">$0.07 a second</td><td class="num" data-label="64 seconds">$4.48</td></tr>
      <tr><td data-label="Model">Gemini Omni Flash, 1080p</td><td data-label="Rate">$0.104 a second</td><td class="num" data-label="64 seconds">$6.66</td></tr>
      <tr><td data-label="Model">Gemini Omni Flash, 4K</td><td data-label="Rate">$0.209 a second</td><td class="num" data-label="64 seconds">$13.38</td></tr>
      <tr><td data-label="Model">Runway Gen-4 Turbo</td><td data-label="Rate">$0.05 a second</td><td class="num" data-label="64 seconds">$3.20</td></tr>
      <tr><td data-label="Model">Runway Veo 3.1, no audio</td><td data-label="Rate">$0.20 a second</td><td class="num" data-label="64 seconds">$12.80</td></tr>
      <tr><td data-label="Model">Runway Veo 3.1, with audio</td><td data-label="Rate">$0.40 a second</td><td class="num" data-label="64 seconds">$25.60</td></tr>
      <tr><td data-label="Model">Runway Kling 3.0 Standard, no audio</td><td data-label="Rate">$0.09 a second</td><td class="num" data-label="64 seconds">$5.76</td></tr>
    </tbody>
  </table>
</div>

<p>Then multiply by the takes. Three generations per shot you keep is the working assumption I use everywhere on this site, and it turns the $4.48 row into $13.44 for one minute of finished video. That number, not the headline rate, is the budget.</p>

<p>Two floors sit under those figures. Runway charges a six-credit minimum per request on Gemini Omni Flash routed through its API, and its credits are bought at $0.01 each, so a very short shot costs more than its per-second rate implies. Google's free tier does not include Gemini Omni Flash at all: the pricing page lists it as unavailable there, so every test generation is paid.</p>

<h2 id="exists">Step 6: check the model still exists before you build a pipeline on it</h2>

<p>This is the step nobody puts in a guide, and it is the one that breaks projects. OpenAI's video generation guide still documents sora-2 and sora-2-pro in the present tense, with 16- and 20-second generations and extensions up to 120 seconds. OpenAI's deprecation page lists the Videos API, sora-2, sora-2-pro and both dated snapshots as shut down on 24 September 2026, with "no one-to-one replacement", announced on 24 March 2026.</p>

<p>The documentation page is not the authority; the deprecation page is. When two pages on the same site disagree, the one with the shutdown dates wins, and any guide that still prices the model is describing something you cannot call. I wrote about how to read those pages in <a href="what-a-model-retirement-does-to-working-code.html">what a model retirement does to working code</a>.</p>

<h2 id="assemble">Step 7: assemble, and plan for what the API will not do</h2>

<p>Generation gives you clips. Continuity across them is your job, and the vendors say so in their own limits. Gemini Omni Flash extends a clip by 3 to 10 seconds per turn up to 30 seconds in total, reads only the last 10 seconds of the input for context, and can only append to the end: no prepending, no filling in the middle. Extension of videos you uploaded yourself is not available in the EEA, Switzerland or the UK.</p>

<p>So the shot list has to survive being cut apart. Repeat the wardrobe, the light and the lens in every prompt for the same scene, keep each shot inside the duration the model accepts, and treat extension as a way to lengthen a shot you already like rather than a way to build a scene.</p>

<h2 id="limits-of-this">What this guide does not tell you</h2>

<p>It does not tell you which model looks best, because no pricing page or documentation page says anything about output quality, and I have not tested them side by side. It does not promise that any of these rates will still be there next month: every figure here was read on 30 December 2026 and vendors change them without notice. And it does not cover the parts of the job that happen outside the API, which for most projects are the expensive ones: the edit, the sound mix, the titles and the versioning.</p>

<p>The arithmetic behind each rate, in dollars per second and in dollars per second you keep after retakes, is worked out tool by tool in <a href="ai-video-cost-per-second.html">what AI video really costs per second</a>. Read that before you choose the model, then come back here for the order of work.</p>

<h2>Sources</h2>
<ol class="sources">
  <li>Gemini Omni Flash duration rules, aspect ratio, resolution tiers, reference limits and extension constraints: <a href="https://ai.google.dev/gemini-api/docs/omni" rel="nofollow noopener">ai.google.dev/gemini-api/docs/omni</a>, now served as aistudio.google.com/docs/omni</li>
  <li>Gemini Omni 1.2 Flash price per second at each resolution, the token rate, and the absence of a free tier: <a href="https://ai.google.dev/gemini-api/docs/pricing" rel="nofollow noopener">ai.google.dev/gemini-api/docs/pricing</a></li>
  <li>Runway Dev credits at one cent each, per-second rates for Gen-4.5, Gen-4 Turbo, Veo 3.1 and Kling 3.0, the six-credit minimum and the 720p default: <a href="https://docs.dev.runwayml.com/guides/pricing/" rel="nofollow noopener">docs.dev.runwayml.com/guides/pricing</a></li>
  <li>Kling 3.0 Pro at 1080p, 3 to 15 seconds, optional audio: <a href="https://docs.dev.runwayml.com/guides/models/" rel="nofollow noopener">docs.dev.runwayml.com/guides/models</a></li>
  <li>Sora-2 and sora-2-pro shut down on 24 September 2026 with no one-to-one replacement: <a href="https://platform.openai.com/docs/deprecations" rel="nofollow noopener">platform.openai.com/docs/deprecations</a>. The video generation guide that still documents them: <a href="https://platform.openai.com/docs/guides/video-generation" rel="nofollow noopener">platform.openai.com/docs/guides/video-generation</a></li>
</ol>
<p class="sources">All five pages read on 30 December 2026, signed out, in US dollars. Per-second prices are the vendor's own published rate or its token price converted at the token-per-second figure on the same page. The eight-shot example, the three-take assumption and every total in the table are arithmetic on those published figures, not quotes from any vendor. No hands-on testing is claimed here.</p>
