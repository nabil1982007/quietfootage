---
title: 'A 1M-token context window is not a million tokens of room'
description: 'What the context number on a model page actually limits, from the vendors'' own documentation: one budget shared with the answer on Gemini 4, separate budgets on Gemini 3, a 100K surcharge on one Claude model, and a cost that grows with every turn. Read on 22 December 2026.'
lede: 'The context window is not a bucket you fill with documents. It is the whole request: your instructions, your tool definitions, every image, the model''s own thinking, and the answer it is about to write. On Google''s newest models that last part comes out of the same million tokens, which is not how the previous generation worked.'
source_note: 'Anthropic context window documentation and pricing, and Google Gemini long-context documentation and pricing, all read on 22 December 2026'
summary: 'The context number is a ceiling on the whole request, not a container for your document. Gemini 4 shares its million with thinking and output, Gemini 3 keeps a separate 64K output budget, and Claude Haiku 5.5 charges five times more above 100K.'
card_summary: 'What the 1M on the model page really limits: the instructions, the tools, the images, the thinking and the answer, all out of one budget. Plus the arithmetic of what it costs to keep a window full.'
section: 'Explainers'
date: 2026-12-22T11:45
read_time: 8
image: 'assets/shots/gemini-4-shared-context-window.webp'
image_alt: 'Google''s Gemini API long context page, the paragraph explaining that in Gemini 4 the 1M-token context window is shared across input, thinking and output tokens, and that earlier Gemini 3 and 2.5 models use separate 1M input and 64K output budgets'
image_w: 1000
image_h: 199
---
<figure class="shot">
  <img src="../assets/shots/gemini-4-shared-context-window.webp" alt="Google's Gemini API long context page, the paragraph explaining that in Gemini 4 the 1M-token context window is shared across input, thinking and output tokens, and that earlier Gemini 3 and 2.5 models use separate 1M input and 64K output budgets" width="1000" height="199" loading="lazy" decoding="async">
  <figcaption>Google's long-context page at ai.google.dev/gemini-api/docs/long-context, captured 22 December 2026. The sentence in bold is the whole argument of this piece: the million is shared. Screenshot from Google's site, not from an account.</figcaption>
</figure>

<h2 id="ceiling">A ceiling, not a container</h2>
<p>Anthropic defines it plainly: the context window is "all the text a language model can reference when generating a response, including the response itself". The answer is inside the budget, not added to it. That one sentence rules out the way most people picture a long context, as a warehouse where you park documents and then ask questions from outside.</p>
<p>Google makes the consequence explicit, and differently for each generation. On Gemini 4 the 1M-token window is "shared across input, thinking, and output tokens", and the model can generate up to 1M output tokens. If your input plus your requested output exceed 1,048,576 tokens, the API caps the output to whatever is left. On Gemini 3 and 2.5 the budgets are separate: 1M for input, 64K for output.</p>
<p>So "a 1M context window" describes two different products. On the older models you could fill a million tokens of input and still ask for a 64K answer. On the current ones, a million-token input leaves you nothing to answer with.</p>
<div class="table-wrap">
  <table>
    <caption>What the headline number means, from the vendors' own pages, read 22 December 2026</caption>
    <thead><tr><th>Model</th><th>Window</th><th>Output shares it?</th></tr></thead>
    <tbody>
      <tr><td>Gemini 4 (Neon, Helium)</td><td>1M</td><td>Yes, with thinking</td></tr>
      <tr><td>Gemini 3, 2.5</td><td>1M input</td><td>No, separate 64K</td></tr>
      <tr><td>Claude Opus 5.5, Sonnet 5.5, Fable 5.2</td><td>1M</td><td>Yes</td></tr>
      <tr><td>Claude Haiku 5.5</td><td>100K at the low rate</td><td>Yes, and above 100K it costs more</td></tr>
    </tbody>
  </table>
</div>

<h2 id="counts">Everything in the request counts</h2>
<p>The window is not filled by your document alone. Anthropic lists what counts: the system prompt, every message in the request, tool results, images and documents, and your tool definitions. The output counts too, including the extended thinking the model does before it answers.</p>
<p>Prompt caching does not get you out of it either. Caching splits the input figure into fresh input, cache writes and cache reads, and all three still count against the window. Caching changes the price, which is the next section, not the ceiling.</p>
<p>Google says the same thing in the billing language: every token the model processes is counted and billed, "including thinking tokens and internal tool system instructions and function declarations when using grounding". A tool definition is not free space. A search result injected by grounding is not free space. They are tokens in the same window.</p>
<p>This is the part that surprises people who count only their own typing. A request that looks like 200 tokens of question can be 4,000 tokens of context before the model has said anything, because the instructions and tools were already there.</p>

<h2 id="binds">What binds before the tokens do</h2>
<p>Two limits arrive earlier than the window, and neither is measured in tokens.</p>
<p>The first is request size. Anthropic's documentation puts a single request at up to 600 images or PDF pages, or 100 pages on models with a 200K-token context window. A scanned PDF can reach a page limit long before it reaches a token limit, and the error you get will not say "too many tokens".</p>
<p>The second is the application on top. Anthropic notes that chat interfaces such as claude.ai can manage the window on a rolling first-in, first-out basis. In a chat window the oldest turns quietly leave as the new ones arrive. That is why a long conversation in a browser feels unlimited and the same conversation through the API eventually fails: the app is throwing away the beginning, and you are not told where it cut.</p>

<h2 id="cost">What it costs to keep the window full</h2>
<p>Filling the window is not a one-off payment, because every turn resends it. Take a 200,000-token document held in context for ten turns, with short answers of about 1,000 tokens each. That is 2 million input tokens and 10,000 output tokens over the session.</p>
<div class="table-wrap">
  <table>
    <caption>Ten turns with a 200K-token document in context, at the vendors' published rates, read 22 December 2026</caption>
    <thead><tr><th>Model</th><th class="num">Uncached</th><th class="num">Cached reads</th></tr></thead>
    <tbody>
      <tr><td>Gemini 4 Neon, $3 / $15</td><td class="num">$6.15</td><td class="num">$0.45</td></tr>
      <tr><td>Claude Sonnet 5.5, $2 / $10</td><td class="num">$4.10</td><td class="num">$0.30</td></tr>
    </tbody>
  </table>
</div>
<p>The cached column uses the vendors' own cache-read rates: $0.15 per million tokens on Neon, and $0.10 per million on Sonnet 5.5, which is five percent of its input price. The gap is the point. A long context is expensive when you resend it fresh every turn and cheap when the unchanged part is cached, and the model does not care which: the window is full either way.</p>
<p>It also explains a pricing detail that looks generous until you read it twice. Anthropic's long-context note says Claude 4.6 and later models, apart from Haiku 5.5, include the full 1M window at standard pricing, and a 900k-token request is billed at the same per-token rate as a 9k-token one. That is true, and it is about the rate, not the total: nine hundred thousand tokens still cost a hundred times what nine thousand cost.</p>
<p>The exception is worth knowing before you build on Haiku. On Claude Haiku 5.5 the input price is $0.10 per million tokens for prompts up to 100,000 tokens and $0.50 per million above that, with output going from $0.50 to $2.50. A prompt that crosses 100K does not just cost more per token at the margin, it re-prices the whole request at five times the rate.</p>

<h2 id="rot">The ceiling is not a working size</h2>
<p>Anthropic is direct about the part vendors rarely volunteer: "more context isn't automatically better. As token count grows, accuracy and recall degrade, a phenomenon known as context rot." Their own guidance is that curating what is in context matters as much as how much space is available.</p>
<p>That reframes the number on the model page. It tells you what will be accepted, not what will be used well. A model that accepts a million tokens does not promise to weigh the first hundred thousand as carefully as the last, and every vendor's documentation now says some version of this in the fine print while the headline stays a million.</p>

<h2 id="do">What I would do</h2>
<ul>
  <li>Read the window as a budget for the whole request. Before assuming a document fits, subtract the system prompt, the tool definitions and the answer you want.</li>
  <li>Cache the part that does not change. On the arithmetic above it is the difference between $6.15 and $0.45 for the same ten turns.</li>
  <li>Check which generation's window you are buying. Shared with output on Gemini 4 and Claude 4.6 and later, separate on Gemini 3 and 2.5.</li>
  <li>Watch the page and image limits, not just the token count. 600 pages, or 100 on a 200K model, arrives quietly.</li>
  <li>Do not use a big window as a substitute for choosing what to send. The vendors' own documentation says accuracy falls as the window fills, so the cheap move and the accurate move are usually the same one.</li>
</ul>
<p>Nothing here is a benchmark, and I have not measured accuracy at any context length. The window sizes, the shared-budget rule, the page limits, the cache rates and the context-rot wording are all from the vendors' pages read on 22 December 2026. The ten-turn example is arithmetic on those published rates, with the 200,000-token document and the 1,000-token answers as stated assumptions.</p>

<ol class="sources">
  <li>Anthropic, context windows: what counts toward the window, context rot, page limits: <a href="https://docs.claude.com/en/docs/build-with-claude/context-windows" rel="nofollow noopener">docs.claude.com context windows</a></li>
  <li>Anthropic API pricing, long context pricing and Haiku 5.5 above 100K: <a href="https://docs.anthropic.com/en/docs/about-claude/pricing" rel="nofollow noopener">docs.anthropic.com pricing</a></li>
  <li>Google Gemini API, long context and the shared window in Gemini 4: <a href="https://ai.google.dev/gemini-api/docs/long-context" rel="nofollow noopener">ai.google.dev long context</a></li>
  <li>Google Gemini API pricing, Neon input and output rates and context caching: <a href="https://ai.google.dev/gemini-api/docs/pricing" rel="nofollow noopener">ai.google.dev pricing</a></li>
</ol>
<p class="sources">All pages read on 22 December 2026, in US dollars, paid tier. Window sizes and billing rules are the vendors' statements; the ten-turn totals are arithmetic on their published rates, with the document size, answer length and turn count stated as assumptions. Prices change; check the page before you commit to a long-context design.</p>
