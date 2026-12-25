---
title: '16GB or 32GB of laptop memory: what each size actually runs'
description: 'Model sizes from Ollama''s own tag pages, and Apple''s memory bandwidth figures, turned into the only two questions that matter: what fits in 16GB, and whether the second 16GB makes anything faster. Read on 21 December 2026.'
lede: 'The second 16GB of memory does not make a local model faster. It decides which models you can load at all, and every model it unlocks runs slower than the small one you were already running. The sizes below are the vendors'' own, and the arithmetic is printed so you can redo it with your machine.'
source_note: 'Ollama model tag pages and Apple''s MacBook Pro specifications, read on 21 December 2026'
summary: 'What 16GB and 32GB actually fit, from Ollama''s published model sizes and Apple''s bandwidth figures: 16GB stops at about a 14B model at 4-bit, 32GB reaches 32B, and the bigger model runs at a third of the speed.'
card_summary: 'Sixteen gigabytes fits a 14B model at 4-bit and little else. Thirty-two gigabytes fits a 32B model, at about a third of the tokens per second. The sizes are the vendors''; the arithmetic is here.'
section: 'Tech'
date: 2026-12-21T11:45
read_time: 8
image: 'assets/shots/ollama-qwen3-tags.webp'
image_alt: 'Ollama''s qwen3 tag list showing download sizes from 523MB for the 0.6b model to 142GB for the 235b model, with 9.3GB for 14b, 19GB for 30b and 20GB for 32b'
image_w: 1000
image_h: 971
---
<figure class="shot">
  <img src="../assets/shots/ollama-qwen3-tags.webp" alt="Ollama's qwen3 tag list showing download sizes from 523MB for the 0.6b model to 142GB for the 235b model, with 9.3GB for 14b, 19GB for 30b and 20GB for 32b" width="1000" height="971" loading="lazy" decoding="async">
  <figcaption>Ollama's qwen3 tags page at ollama.com/library/qwen3/tags, captured 21 December 2026. The size column is what the model occupies on disk, which is also roughly what it needs in memory. Screenshot from Ollama's site, not from an account.</figcaption>
</figure>

<h2 id="weighs">What a model weighs</h2>
<p>A local model is a file. Its size is set by two things: how many parameters it has, and how many bits each parameter is stored in. Ollama publishes both, and the download size on its tag pages is the number that matters, because it is roughly what the model needs in memory while it runs.</p>
<div class="table-wrap">
  <table>
    <caption>Published download sizes on Ollama's tag pages, read 21 December 2026</caption>
    <thead><tr><th>Model tag</th><th class="num">Size</th><th class="num">Context</th></tr></thead>
    <tbody>
      <tr><td>qwen3:4b</td><td class="num">2.5GB</td><td class="num">256K</td></tr>
      <tr><td>llama3.1:8b</td><td class="num">4.9GB</td><td class="num">128K</td></tr>
      <tr><td>qwen3:8b</td><td class="num">5.2GB</td><td class="num">40K</td></tr>
      <tr><td>gemma3:12b</td><td class="num">8.2GB</td><td class="num">128K</td></tr>
      <tr><td>qwen3:14b</td><td class="num">9.3GB</td><td class="num">40K</td></tr>
      <tr><td>gemma3:27b</td><td class="num">17GB</td><td class="num">128K</td></tr>
      <tr><td>qwen3:32b</td><td class="num">20GB</td><td class="num">40K</td></tr>
      <tr><td>deepseek-r1:32b</td><td class="num">20GB</td><td class="num">128K</td></tr>
      <tr><td>llama3.1:70b</td><td class="num">43GB</td><td class="num">128K</td></tr>
      <tr><td>qwen3:235b</td><td class="num">142GB</td><td class="num">256K</td></tr>
    </tbody>
  </table>
</div>
<p>Read down the middle column and the rule is visible: about 0.6GB per billion parameters at the default four-bit quantization. An 8B model lands near 5GB, a 14B near 9GB, a 32B near 20GB, a 70B near 43GB. Ollama also publishes lower-bit variants when a model needs to be squeezed: llama3.1:8b in q2_K is 3.2GB, against 4.9GB for the default tag. You pay for that in quality, which is a different article.</p>

<h2 id="fits">What actually fits</h2>
<p>The model does not get the whole machine. The operating system, the browser you are reading this in, and whatever else is running all take memory first. On a 16GB laptop I would plan on about 5GB gone before a model loads, and on a 32GB machine about 6GB, since a machine with more memory tends to have more open on it. Those two numbers are assumptions, printed so you can move them.</p>
<p>That leaves 11GB for models on the 16GB machine and 26GB on the 32GB one. Against the sizes above:</p>
<div class="table-wrap">
  <table>
    <caption>What fits, with 5GB reserved on a 16GB machine and 6GB on a 32GB machine</caption>
    <thead><tr><th>Machine</th><th class="num">Free</th><th>Largest that fits</th></tr></thead>
    <tbody>
      <tr><td>16GB</td><td class="num">11GB</td><td>14B, 4-bit, 9.3GB</td></tr>
      <tr><td>32GB</td><td class="num">26GB</td><td>32B, 4-bit, 20GB</td></tr>
    </tbody>
  </table>
</div>
<p>Below those ceilings the 16GB machine still runs 12B and 8B models comfortably, and it cannot touch a 27B at 17GB, a 32B at 20GB or a 70B at 43GB. The 32GB machine takes the 27B, the 30B and the 32B, and still cannot touch a 70B, let alone the 142GB 235B.</p>
<p>So the honest answer to what the second 16GB buys is one tier: it moves the ceiling from about a 14B model to about a 32B model at four bits. If the work you do runs fine on an 8B or a 14B, the extra memory buys you nothing you will notice.</p>

<h2 id="context">Context is the cost nobody budgets</h2>
<p>The size column is the weights. While a model runs it also holds the conversation, in a cache that grows with every token you send and receive. That cache is not in the download size, and it is the reason a model that "fits" can still fail to load at the context length you asked for.</p>
<p>The tag list makes the trap visible. qwen3:4b is a 2.5GB download that advertises a 256K context window. Filling 256K of context on a 4B model costs several times the weight file in cache memory. Ollama's defaults are more modest, 40K for most of the qwen3 tags and 128K for llama3.1 and gemma3, and even those are not free: if a long context adds 2GB, the 14B model still fits in 11GB; if it adds 6GB, it does not. I cannot give you the exact cache size from a vendor page, because none of these pages publish it, so treat the context cost as the variable that decides the edge cases and leave a couple of gigabytes spare.</p>

<h2 id="speed">Where the second 16GB stops buying speed</h2>
<p>Memory capacity does not set speed. Bandwidth does. Apple publishes both numbers on the same specification page, and the pairing is instructive: the M6 chip in the current 14-inch MacBook Pro has 153GB/s of memory bandwidth with 16GB of unified memory, and 170GB/s with 24GB or 32GB. So on the base chip, going from 16GB to 32GB also buys 11% more bandwidth.</p>
<p>The speed ceiling for a local model is bandwidth divided by the size of the model. That is arithmetic, not a benchmark: every token generated has to read the weights once. Print it for the sizes above:</p>
<div class="table-wrap">
  <table>
    <caption>Ceiling on tokens per second, memory bandwidth divided by model size. Real speeds sit below this line.</caption>
    <thead><tr><th>Model</th><th class="num">At 153GB/s</th><th class="num">At 170GB/s</th></tr></thead>
    <tbody>
      <tr><td>llama3.1:8b, 4.9GB</td><td class="num">31 tok/s</td><td class="num">35 tok/s</td></tr>
      <tr><td>qwen3:14b, 9.3GB</td><td class="num">16 tok/s</td><td class="num">18 tok/s</td></tr>
      <tr><td>gemma3:27b, 17GB</td><td class="num">does not fit</td><td class="num">10 tok/s</td></tr>
      <tr><td>qwen3:32b, 20GB</td><td class="num">does not fit</td><td class="num">8.5 tok/s</td></tr>
    </tbody>
  </table>
</div>
<p>That is the answer to the question in the title. The second 16GB takes you from a ceiling of about 16 tokens a second on a 14B model to about 8.5 on a 32B model. You did not buy speed. You bought a bigger model, and the bigger model is roughly half as fast, with 11% of bandwidth helping at the margin.</p>
<p>It gets worse at the top of the range. The 142GB qwen3:235b needs a machine with 128GB of unified memory, which on Apple's current line means an M5 Max with the 40-core GPU at 614GB/s. Even there the ceiling is about 4 tokens a second. A model that size is for batch work that runs overnight, not for a chat window.</p>

<h2 id="vram">On a Windows laptop, system memory is not the number</h2>
<p>Everything above assumes memory the graphics processor can address, which is what Apple's unified memory is. On a laptop with a discrete graphics card, system memory and video memory are separate, and the model has to sit in video memory or run very slowly across the bus. An 8GB graphics card cannot hold a 20GB model no matter how much system memory the laptop has. If you are buying a Windows machine for local models, the number to read is the VRAM in the GPU spec, not the GB next to the processor.</p>

<h2 id="cloud">The 24GB middle</h2>
<p>There is a third option that sits between the two laptops, and it is priced by the hour. Runpod's price list, read today, has an RTX 3090 with 24GB of VRAM at $0.50 an hour, billed by the second. That card holds the 20GB 32B model with 4GB left over for context, which is exactly the model the 16GB laptop cannot load and the 32GB laptop runs at 8.5 tokens a second at best.</p>
<p>A three-hour session is $1.50. Two hours a week for a year is about $52, which is a lot less than the step up from 16GB to 32GB on a laptop. What you give up is the thing people actually want from local models: the weights on your own disk, no network, no per-hour meter.</p>

<h2 id="buy">What I would do</h2>
<ul>
  <li>If your work runs on an 8B or a 14B model at four bits, 16GB is enough. Do not pay for memory you will not fill.</li>
  <li>Buy 32GB for one reason only: you need a 27B or 32B model at four bits. Not for speed, because you will not get any.</li>
  <li>Read the bandwidth figure on the spec sheet before the memory figure. On Apple's base chip the two move together; on other machines they do not, and bandwidth is what you feel every second.</li>
  <li>If it is a Windows laptop, check the VRAM. A generous amount of system memory with a small graphics card will not run the model you are planning for.</li>
  <li>Before spending the difference, rent the bigger card for an evening at $0.50 an hour and see whether the bigger model is actually better at your job. That is a cheaper test than a laptop.</li>
</ul>
<p>None of this is a benchmark, and I have not timed these models on these machines. The sizes are Ollama's published downloads, the bandwidth figures are Apple's published specifications, the rental price is Runpod's, all read on 21 December 2026. The 5GB and 6GB reserved for the system are my assumptions, the tokens-per-second column is arithmetic on the two published numbers, and real speeds land below it.</p>

<ol class="sources">
  <li>Ollama model tags and download sizes, qwen3, llama3.1, gemma3 and deepseek-r1: <a href="https://ollama.com/library/qwen3/tags" rel="nofollow noopener">ollama.com/library/qwen3/tags</a>, <a href="https://ollama.com/library/llama3.1/tags" rel="nofollow noopener">llama3.1/tags</a>, <a href="https://ollama.com/library/gemma3/tags" rel="nofollow noopener">gemma3/tags</a>, <a href="https://ollama.com/library/deepseek-r1/tags" rel="nofollow noopener">deepseek-r1/tags</a></li>
  <li>Apple MacBook Pro technical specifications, unified memory options and memory bandwidth: <a href="https://www.apple.com/macbook-pro/specs/" rel="nofollow noopener">apple.com/macbook-pro/specs</a></li>
  <li>Runpod GPU pricing, RTX 3090 24GB at $0.50 an hour: <a href="https://www.runpod.io/pricing" rel="nofollow noopener">runpod.io/pricing</a></li>
</ol>
<p class="sources">All pages read on 21 December 2026, in US dollars. Model sizes are the download sizes Ollama publishes for each tag, which approximate memory use rather than equal it. The 5GB reserved on a 16GB machine and 6GB on a 32GB machine are stated assumptions. Tokens per second are a ceiling computed as bandwidth divided by model size, not measurements. Prices change; check the page before you buy.</p>
