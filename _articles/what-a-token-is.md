---
title: 'What a token is, and how text turns into a bill'
description: 'A token is not a word: about four characters by OpenAI''s own count. How the counters work, and what the same job costs on nine models.'
lede: 'Every AI bill is written in tokens, and almost nobody knows what one is. It is not a word. OpenAI''s own documentation describes it as a piece of text that can be a character, part of a word, a whole word or a punctuation mark, and prices it by the million. Once you know how the counter works, the invoice stops being mysterious.'
source_note: 'Three vendors'' pricing pages and OpenAI''s token documentation, read on 17 December 2026'
summary: 'One token is about four characters, output costs five times input, and the same summarising job ranges from $0.0002 to $0.019 depending on the model. The counters, in plain English.'
card_summary: 'A token is about four characters, not a word. The three counters every vendor bills on, the same summarising job costed on nine models, and why a chat costs five times the size of the conversation.'
section: 'Explainers'
date: 2026-12-17T00:00
read_time: 7
image: 'assets/shots/openai-token-prices.webp'
image_alt: 'OpenAI''s price table per one million tokens, showing GPT-6.3 Astra at $8 input and $40 output, GPT-6.2 Sol at $2 and $10, GPT-6.1 Terra at $1 and $5, and GPT-6 Luna at $0.10 and $0.50, with cached input at a fraction of the input price'
image_w: 1232
image_h: 530
---
<figure class="shot">
  <picture>
    <source media="(max-width:30rem)" srcset="../assets/shots/openai-token-prices-phone.webp">
    <img src="../assets/shots/openai-token-prices.webp" alt="OpenAI's price table per one million tokens, showing GPT-6.3 Astra at $8 input and $40 output, GPT-6.2 Sol at $2 and $10, GPT-6.1 Terra at $1 and $5, and GPT-6 Luna at $0.10 and $0.50, with cached input at a fraction of the input price" width="1232" height="530" loading="lazy" decoding="async">
  </picture>
  <figcaption>OpenAI's API price table at platform.openai.com/docs/pricing, captured 17 December 2026. Screenshot from OpenAI's site, not from an account. Prices can change after that date. On a phone this figure is cropped to the model, input and output columns.</figcaption>
</figure>

<h2>A token is not a word</h2>
<p>The word "token" makes people picture words, which is where the first wrong estimate comes from. Models do not read words. They read chunks, produced by a tokeniser, and the chunk boundaries fall where the tokeniser's training put them. OpenAI's help centre puts the relationship in three lines:</p>
<ul>
  <li>One token is about four characters.</li>
  <li>One token is about three-quarters of a word.</li>
  <li>A hundred tokens are about seventy-five words.</li>
</ul>
<p>Those are estimates, and OpenAI says so on the same page. The same sentence can produce different counts depending on the model, its encoding and the language. English is well served by the common tokenisers; other languages are not, because the same meaning takes more chunks. If you write in Arabic or in Darija, expect more tokens per word than the four-characters rule suggests, and budget accordingly.</p>
<p>The practical version: a 1,000-word article is roughly 1,333 tokens. A 300-page book of 90,000 words is about 120,000 tokens. Those two numbers are what you multiply by the rate on the pricing page.</p>

<h2>The three counters</h2>
<p>Every vendor splits usage into at least two categories, and the split is where the bill is decided.</p>
<ul>
  <li><strong>Input tokens.</strong> What you send: the instructions, the document, the conversation so far.</li>
  <li><strong>Output tokens.</strong> What the model writes back. On every vendor here, output costs several times what input costs.</li>
  <li><strong>Cached input tokens.</strong> Input the vendor has seen recently and can reuse. Cheaper by an order of magnitude, and only billed as cached if the prefix is identical.</li>
  <li><strong>Reasoning tokens.</strong> The model's internal working on reasoning models. Not shown to you, and still billed. OpenAI's documentation is explicit: reasoning tokens "count toward output usage and are billed as output tokens". Google's Gemini 4 pages say the same in their own words: output price "including thinking tokens".</li>
</ul>
<p>That last one is the surprise in a real bill. A model that thinks for a thousand tokens before answering a short question has charged you for a thousand output tokens you never see.</p>

<h2>What the counters cost</h2>
<div class="table-wrap">
  <table>
    <caption>Published rates per 1 million tokens, read on 17 December 2026, in US dollars. Standard tier, short context where a vendor splits them.</caption>
    <thead><tr><th>Model</th><th>Input</th><th>Output</th><th>Cached input</th></tr></thead>
    <tbody>
      <tr><td>OpenAI GPT-6 Luna</td><td>$0.10</td><td>$0.50</td><td>$0.01</td></tr>
      <tr><td>OpenAI GPT-6.1 Terra</td><td>$1.00</td><td>$5.00</td><td>$0.05</td></tr>
      <tr><td>OpenAI GPT-6.2 Sol</td><td>$2.00</td><td>$10.00</td><td>$0.10</td></tr>
      <tr><td>OpenAI GPT-6.3 Astra</td><td>$8.00</td><td>$40.00</td><td>$0.40</td></tr>
      <tr><td>Claude Haiku 5.5</td><td>$0.10</td><td>$0.50</td><td>$0.01</td></tr>
      <tr><td>Claude Sonnet 5.5</td><td>$2.00</td><td>$10.00</td><td>$0.10</td></tr>
      <tr><td>Claude Opus 5.5</td><td>$4.00</td><td>$20.00</td><td>$0.20</td></tr>
      <tr><td>Claude Fable 5.2</td><td>$8.00</td><td>$40.00</td><td>$0.20</td></tr>
      <tr><td>Gemini 4 Neon</td><td>$3.00</td><td>$15.00</td><td>Not listed</td></tr>
      <tr><td>Gemini 4 Carbon</td><td>$4.00</td><td>$20.00</td><td>Not listed</td></tr>
    </tbody>
  </table>
</div>
<p>Two patterns hold across all three vendors. Output costs exactly five times input on every OpenAI model in the list, and the same ratio holds on Claude Haiku, Sonnet and Opus, and on Gemini 4. Cached input is ten to twenty times cheaper than fresh input. Neither pattern is an accident: reading is cheap, writing is expensive, and re-reading the same thing should not be billed twice.</p>

<h2>The same job on each</h2>
<p>Take a real task: summarise a 1,000-word article. That is about 1,333 input tokens, and a 200-token summary back. Priced at the rates above:</p>
<div class="table-wrap">
  <table>
    <caption>One summarised article, input 1,333 tokens and output 200 tokens, at the published rates.</caption>
    <thead><tr><th>Model</th><th>Per article</th><th>Per 1,000</th></tr></thead>
    <tbody>
      <tr><td>GPT-6 Luna</td><td>$0.00023</td><td>$0.23</td></tr>
      <tr><td>Claude Haiku 5.5</td><td>$0.00023</td><td>$0.23</td></tr>
      <tr><td>GPT-6.1 Terra</td><td>$0.0023</td><td>$2.33</td></tr>
      <tr><td>Claude Sonnet 5.5</td><td>$0.0047</td><td>$4.67</td></tr>
      <tr><td>Gemini 4 Neon</td><td>$0.0070</td><td>$7.00</td></tr>
      <tr><td>Claude Opus 5.5</td><td>$0.0093</td><td>$9.33</td></tr>
      <tr><td>Gemini 4 Carbon</td><td>$0.0093</td><td>$9.33</td></tr>
      <tr><td>GPT-6.3 Astra</td><td>$0.0187</td><td>$18.66</td></tr>
      <tr><td>Claude Fable 5.2</td><td>$0.0187</td><td>$18.66</td></tr>
    </tbody>
  </table>
</div>
<p>Eighty times between the cheapest and the dearest, for the same job on the same document. That spread is the whole reason the per-million rate matters less than the model choice, and why a model that costs eight times more per token has to be eight times better at the task to be worth it.</p>

<h2>Where the money actually goes</h2>
<p>A single summarised document is the easy case. The expensive case is a conversation, because a chat re-sends its own history on every turn. Ten turns where each side adds 200 tokens bills about 20,000 input tokens in total, for a conversation whose final text is 4,000 tokens: you pay five times the size of the conversation to have it.</p>
<p>On Claude Sonnet 5.5 that is about four cents; on GPT-6 Luna about a fifth of a cent. Small numbers, until the same shape appears in a product with a thousand users, or in an agent that loops twenty times over the same document.</p>
<p>This is what prompt caching exists for. If the first part of every request is identical, a long instruction block or a reference document, the vendor can bill it at the cached rate instead of the fresh one. On GPT-6.3 Astra that is $0.40 instead of $8.00 per million tokens, and on Claude Haiku 5.5 it is a cent instead of ten. The catch is that the prefix has to be byte-identical and the cache has a lifetime; move a word in the system prompt and you are paying full price again.</p>

<h2>Why the rate on the page is not the bill</h2>
<p>OpenAI's own documentation makes the point better than I can: "A lower price per million tokens does not necessarily produce a lower total cost: models can tokenize the same text differently and generate different amounts of output or reasoning."</p>
<p>So the honest way to budget is not to multiply words by a rate. It is to count the tokens for your actual text and multiply by the rate for the model you actually use. OpenAI's input-token counting endpoint is free and does not consume inference quota, according to the same page; the vendors all publish token-counting documentation for their own models. Guessing from word count is fine for a rough number and wrong for a budget.</p>

<h2>What to do about it</h2>
<ul>
  <li>Count before you commit. Paste the real document into a token counter once, and you will stop estimating.</li>
  <li>Watch the output side. Five times the input rate, plus reasoning tokens you never see, is where a surprising bill comes from.</li>
  <li>Keep the repeated part of a prompt identical so it can be cached, and put the variable part at the end.</li>
  <li>Use the cheap model for the job it can do. The eighty-times spread above is not a rounding error.</li>
</ul>
<p>None of this makes the pricing pages less confusing. It does make the invoice predictable, which is the part you can control.</p>

<h2>Sources</h2>
<ol class="sources">
  <li>OpenAI API pricing, per 1 million tokens: <a href="https://platform.openai.com/docs/pricing" rel="nofollow noopener">https://platform.openai.com/docs/pricing</a></li>
  <li>OpenAI Help Center, Understanding and counting tokens, including the three rules of thumb, the reasoning-token billing sentence and the token counting endpoint: <a href="https://help.openai.com/en/articles/4936856-what-are-tokens-and-how-to-count-them" rel="nofollow noopener">help.openai.com</a></li>
  <li>Anthropic Claude pricing, per million tokens: <a href="https://docs.anthropic.com/en/docs/about-claude/pricing" rel="nofollow noopener">docs.anthropic.com pricing</a></li>
  <li>Google Gemini API pricing, Gemini 4 Carbon and Neon: <a href="https://ai.google.dev/gemini-api/docs/pricing" rel="nofollow noopener">ai.google.dev pricing</a></li>
</ol>
<p class="sources">Read on 17 December 2026, in US dollars, Standard tier. Token counts are conversions using OpenAI's own estimate of 100 tokens to about 75 words, not vendor quotes. The conversation example assumes ten turns of 200 tokens a side with the full history re-sent each time. Taxes excluded. Prices change; check the vendor page before you commit to a budget.</p>
