---
title: 'What quantization actually does to a model'
description: 'Quantization stores the weights in fewer bits, which is arithmetic you can check. The speed gain is real but it is one kind of speed, the compression ratio depends on which baseline you quote, and the quality number is missing from the table.'
lede: 'Quantization gets sold as a free lunch: the same model, a quarter of the size, faster on your machine. The first part is arithmetic and the documentation prints it. The speed is real, but it is one specific speed. The "same model" part is the claim with no number beside it.'
source_note: 'llama.cpp quantization and server documentation, the Hugging Face Transformers quantization and KV-cache docs, and the vLLM quantization docs, all read on 27 December 2026'
summary: 'An 8B model at 4.9 bits a weight is about 4.9GB, and that much you can check before downloading. The speed gain is decode speed, the compression ratio depends on the baseline, and the quality number is missing.'
card_summary: 'The bits-per-weight arithmetic, the two baselines on one page that give 3x or 7x, why decode gets faster and prefill does not, and the number the tables leave out.'
section: 'Explainers'
date: 2026-12-27T11:45
read_time: 7
image: 'assets/shots/llamacpp-memory-table-card-2026-12-27.webp'
image_alt: 'The Memory/Disk Requirements table from llama.cpp''s quantize documentation: Llama 3.1 8B at 32.1 GB original and 4.9 GB at Q4_K_M, 70B at 280.9 and 43.1, 405B at 1,625.1 and 249.1'
image_w: 1000
image_h: 569
---
<figure class="shot" style="margin-bottom:1.2rem">
  <img src="../assets/shots/llamacpp-memory-table-2026-12-27.webp" alt="The Memory/Disk Requirements table from llama.cpp's quantize documentation: Llama 3.1 8B at 32.1 GB original and 4.9 GB at Q4_K_M, 70B at 280.9 GB and 43.1 GB, 405B at 1,625.1 GB and 249.1 GB" width="1400" height="517" loading="lazy" decoding="async">
  <figcaption>The Memory/Disk Requirements table in llama.cpp's quantize documentation, captured 27 December 2026 at github.com/ggml-org/llama.cpp. The original column is the 32-bit source file, which works out to 4 bytes per weight for an 8-billion-parameter model. The same page's second table gives 14.96 GiB for that model at 16-bit, so the multiplier depends entirely on which "before" you pick. Screenshot of the public README, not from an account.</figcaption>
</figure>

<p>A model is a pile of numbers, and quantization changes how many bits each number gets. That is the whole idea, and it is worth holding on to because most of the argument around quantization is about the three things that follow from it: the file gets smaller, the model gets faster, and the output gets worse. Only the first of those is a calculation you can do in your head before you download anything.</p>

<h2 id="arithmetic">The size claim is arithmetic you can check</h2>
<p>Bits per weight times parameters, divided by eight, is the size of the weights in bytes. An 8-billion-parameter model at 16 bits a weight comes to about 16 GB; at 4.9 bits a weight it comes to 4.9 GB. The llama.cpp documentation prints a table with a bits/weight column for 24 formats, and the size column follows from it: Q8_0 is 8.5008 bits a weight and 7.95 GiB, Q6_K is 6.5633 and 6.14 GiB, Q5_K_M is 5.7036 and 5.33 GiB, Q4_K_M is 4.8944 and 4.58 GiB. The lowest format on the page is a ternary one at 1.6875 bits a weight, the highest is F16 at 16.0005.</p>
<p>Hugging Face's documentation says the same thing in a sentence: models are usually loaded in bf16, which takes 2 bytes per parameter, so an 8B model needs about 16GB for its weights, about 8GB at 8 bits and about 4-5GB at 4 bits. Two independent docs, same arithmetic. If you know the parameter count and the bits per weight, you know the download size, and nobody can surprise you with it.</p>

<h2 id="baseline">The compression ratio depends on the baseline</h2>
<p>Now the part that catches people. The same llama.cpp page carries two tables, and they give two different answers to "how much smaller is a 4-bit model". The Memory/Disk Requirements table says Llama 3.1 8B goes from 32.1 GB to 4.9 GB at Q4_K_M, which is 6.6 times smaller. The quantization table on the same page says the same model at F16 is 14.96 GiB and at Q4_K_M is 4.58 GiB, which is 3.3 times smaller.</p>
<p>Both are correct. The first compares against the 32-bit source file, which is 4 bytes per weight, and the second against the 16-bit file, which is 2. One is quoted in gigabytes and the other in gibibytes, and a gibibyte is 1.074 gigabytes, so even the units move the number a little. When a page says "4x smaller" or "7x smaller", the useful question is not whether it is true but what it is smaller than. Against the 32-bit source, a 4-bit file is a sixth of the size. Against the 16-bit file you would actually download from a model hub, it is a third. Both are honest, and they are not the same claim.</p>

<h2 id="speed">The speed gain is real, and it is one kind of speed</h2>
<p>The second table on that page carries two speed columns, prompt processing and text generation, for the same Llama 3.1 8B. Prompt processing is the part where the model reads your input; text generation is the part where it writes the answer, one token at a time. They behave completely differently as the file shrinks.</p>
<div class="table-wrap">
  <table class="stack">
    <caption>Llama 3.1 8B across nine formats, from the quantization table in llama.cpp's quantize documentation, read 27 December 2026. Speeds are as published, with the docs' own error ranges omitted from the table but discussed below.</caption>
    <thead><tr><th>Format</th><th>Bits per weight</th><th>Size</th><th>Generation tokens/s</th></tr></thead>
    <tbody>
      <tr><td data-label="Format">F16</td><td data-label="Bits per weight">16.0005</td><td data-label="Size">14.96 GiB</td><td data-label="Generation tokens/s">29.17</td></tr>
      <tr><td data-label="Format">Q8_0</td><td data-label="Bits per weight">8.5008</td><td data-label="Size">7.95 GiB</td><td data-label="Generation tokens/s">50.93</td></tr>
      <tr><td data-label="Format">Q6_K</td><td data-label="Bits per weight">6.5633</td><td data-label="Size">6.14 GiB</td><td data-label="Generation tokens/s">58.67</td></tr>
      <tr><td data-label="Format">Q5_K_M</td><td data-label="Bits per weight">5.7036</td><td data-label="Size">5.33 GiB</td><td data-label="Generation tokens/s">67.23</td></tr>
      <tr><td data-label="Format">Q4_K_M</td><td data-label="Bits per weight">4.8944</td><td data-label="Size">4.58 GiB</td><td data-label="Generation tokens/s">71.93</td></tr>
      <tr><td data-label="Format">Q4_K_S</td><td data-label="Bits per weight">4.6672</td><td data-label="Size">4.36 GiB</td><td data-label="Generation tokens/s">76.71</td></tr>
      <tr><td data-label="Format">Q3_K_M</td><td data-label="Bits per weight">3.9960</td><td data-label="Size">3.74 GiB</td><td data-label="Generation tokens/s">71.68</td></tr>
      <tr><td data-label="Format">Q2_K</td><td data-label="Bits per weight">3.1593</td><td data-label="Size">2.95 GiB</td><td data-label="Generation tokens/s">79.85</td></tr>
      <tr><td data-label="Format">Q2_K_S</td><td data-label="Bits per weight">2.9697</td><td data-label="Size">2.78 GiB</td><td data-label="Generation tokens/s">90.01</td></tr>
    </tbody>
  </table>
</div>
<p>Read the last column downwards. Generation goes from 29 tokens a second at 16 bits to about 72 at Q4_K_M and 90 at Q2_K_S, a threefold spread. Prompt processing over the same nine formats moves between 758 and 923 tokens a second, a much narrower spread that does not track the file size: the 16-bit file is the fastest of the lot at 923.49, and the smallest file is still 87% as fast.</p>
<p>That pattern is what you would expect if you think about where the time goes. Generating a token means reading every weight in the model once, so the ceiling is how many bytes a second your memory or your GPU's memory can deliver. Make the weights a third of the size and you can read them three times as often, which is roughly what the table shows. Processing a prompt does arithmetic on a whole batch of tokens at once, so it is limited by compute rather than by bytes, and making the weights smaller buys almost nothing.</p>
<p>Two cautions on those numbers. The table does not say what hardware produced them, and the examples elsewhere in the same docs use 8 CPU threads, so treat the columns as a comparison between formats on one machine rather than a prediction for yours. And the small differences are inside the noise: the docs print error ranges, and Q4_K_M at 71.93 has a range of about 1.5 tokens a second while Q4_K_S at 76.71 has a range of 0.2. Q3_K_M is smaller than both at 71.68 and no faster. The big steps are real, the fine ordering is not worth planning around.</p>

<h2 id="quality">The number the table does not print</h2>
<p>The table has no quality column. The docs say what quality loss is measured with: perplexity and Kullback-Leibler divergence, and that it "can be minimized by using a suitable imatrix file", which is a calibration file built from text you feed in. They do not print a quality figure per format for that model, and neither does any other page I read today. So the widely repeated claim that 4-bit is fine is not a vendor claim. It is folklore that happens to be right often enough to survive.</p>
<p>What the docs do warn about is how you get to a given format. Requantizing a file that has already been quantized "can severely reduce quality compared to quantizing from 16bit or 32bit", so a Q4 built from a Q8 file is not the same artifact as a Q4 built from F16 even at identical bits per weight. If you are comparing two downloads, that is one thing worth checking before you blame the format.</p>
<p>The other thing the names hide is that a format is not one number. Q4_K_M and Q4_K_S are both "4-bit" and they are 4.8944 and 4.6672 bits a weight, because the mixture formats quantize different tensors at different levels, keeping more precision where it hurts least to lose accuracy. The letter after the number is part of the format, not decoration, and two files with the same leading digit can differ by several hundred megabytes and by a measurable amount of quality.</p>

<h2 id="cache">What quantization does not shrink</h2>
<p>Quantization shrinks the weights. It does not shrink the KV cache, which is the memory the model uses to remember the conversation so far. Hugging Face's cache documentation says the cache "can occupy a significant portion of memory and become a bottleneck for long-context generation", and it treats quantizing the cache as a separate feature with its own tradeoff: doing it "can harm latency if the context length is short and there is enough GPU memory available".</p>
<p>In llama.cpp the cache type is its own setting, defaulting to 16-bit, with 8-bit and 4-bit options available for both keys and values. vLLM gives the quantized KV cache its own page, separate from weight quantization. So a 4-bit model running a long context still pays for a full-size cache unless you change a second setting, and that second setting has a cost of its own. The memory you save by quantizing is the weights, not the whole footprint, and at long context the cache can be the larger half.</p>

<h2 id="checks">Four checks before you believe a quantization claim</h2>
<ul>
  <li>Which baseline. Against the 32-bit source or the 16-bit file, and in GB or GiB. A ratio without a baseline is not a fact yet.</li>
  <li>Which format, exactly. Q4_K_M and Q4_K_S are different files at different sizes. So are Q2_K and Q2_K_S.</li>
  <li>Which speed. Generation and prompt processing move in opposite directions, or rather one moves and the other does not, so "faster" needs a column name and a machine.</li>
  <li>Quality on your task. The docs give you the instruments, perplexity and KLD, but no page can tell you whether your own work still holds up at Q3. That one you measure.</li>
</ul>
<p>The practical version: pick the largest file your machine holds with room for the cache, run your own prompts through it, and compare the output against a 16-bit run on the same prompts rather than against a stranger's benchmark. The arithmetic in the first section tells you the download size before you start, which is the one thing you never have to guess.</p>
<p>Two pieces on this site do the money side of the same question: <a href="16gb-vs-32gb-laptop-memory-local-models.html">16GB or 32GB of laptop memory for local models</a> prices the hardware that decides which formats you can run, and <a href="what-a-context-window-actually-limits.html">what a context window actually limits</a> covers the other half of the memory bill. Quantization is the lever that makes a model fit; it is not the lever that makes a long conversation cheap.</p>

<ol class="sources">
  <li>llama.cpp quantization documentation, including the bits/weight and speed table for Llama 3.1 8B, the Memory/Disk Requirements table and the requantization warning: <a href="https://github.com/ggml-org/llama.cpp/blob/master/tools/quantize/README.md" rel="nofollow noopener">github.com/ggml-org/llama.cpp</a></li>
  <li>llama.cpp server documentation, for the KV cache type flags and their 16-bit default: <a href="https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md" rel="nofollow noopener">github.com/ggml-org/llama.cpp, server</a></li>
  <li>Hugging Face Transformers quantization overview, for the 2 bytes per parameter baseline and the count of supported methods: <a href="https://huggingface.co/docs/transformers/main/en/quantization/overview" rel="nofollow noopener">huggingface.co/docs/transformers</a></li>
  <li>Hugging Face Transformers KV cache documentation, for the cache as a long-context bottleneck and the latency warning on quantizing it: <a href="https://huggingface.co/docs/transformers/main/en/kv_cache" rel="nofollow noopener">huggingface.co/docs/transformers, kv_cache</a></li>
  <li>vLLM quantization documentation, for the supported formats and the separate quantized KV cache page: <a href="https://docs.vllm.ai/en/latest/features/quantization/index.html" rel="nofollow noopener">docs.vllm.ai</a></li>
</ol>
<p class="sources">All pages read on 27 December 2026. The bits per weight and speed figures are the numbers printed in the llama.cpp table for meta-llama/Llama-3.1-8B, not measurements of my own; the arithmetic that converts bits per weight into a file size is mine and is shown above so you can check it. The hardware behind the speed columns is not stated on the page, so treat those numbers as relative, not as a benchmark of your machine.</p>
