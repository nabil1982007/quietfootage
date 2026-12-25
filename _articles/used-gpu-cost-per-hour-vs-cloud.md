---
title: 'A used RTX 3090 at home against the same card rented by the hour'
description: 'Runpod rents an RTX 3090 for $0.50 an hour. A used one costs about $700, plus electricity. Here is the break-even, in hours of generation per day, and the two inputs that flip it.'
lede: 'Runpod rents an RTX 3090 by the second for $0.50 an hour. A used one costs about $700 and draws real power. Same silicon on both sides, so for once the hourly comparison is honest: no "the cloud is faster" fudge, no benchmark I did not run. The question is only how many hours a day you use it.'
source_note: 'Rental rates and electricity prices read on 15 December 2026'
summary: 'Same silicon on both sides, so the hourly rate can be compared directly: $0.50 an hour rented against about $0.16 to $0.70 owned, depending on how many hours a day it actually runs.'
card_summary: 'Runpod rents the same card for $0.50 an hour. A used one plus electricity works out cheaper above about an hour and a half of generation a day, and dearer below it. The arithmetic, with every assumption printed.'
section: 'Tech'
date: 2026-12-15T00:00
read_time: 6
image: 'assets/shots/runpod-rtx3090-price.webp'
image_alt: 'Runpod''s GPU price list showing an RTX 3090 with 24 GB of VRAM, 125 GB of RAM and 16 vCPUs at $0.50 per hour, an RTX 4090 at $0.89 and an RTX A5000 at $0.27'
image_w: 1232
image_h: 432
---
<figure class="shot">
  <img src="../assets/shots/runpod-rtx3090-price.webp" alt="Runpod's GPU price list showing an RTX 3090 with 24 GB of VRAM, 125 GB of RAM and 16 vCPUs at $0.50 per hour, an RTX 4090 at $0.89 and an RTX A5000 at $0.27" width="1232" height="432" loading="lazy" decoding="async">
  <figcaption>Runpod's GPU pricing page at runpod.io/pricing, captured 15 December 2026. Screenshot from Runpod's site, not from an account. Prices can change after that date.</figcaption>
</figure>

<h2>The only comparison that holds</h2>
<p>Comparing dollars per GPU hour across different cards is close to meaningless. An H100 rents for nine times what an RTX 3090 does, and an hour on it does several times the work, so the hourly rate on its own tells you nothing about which is cheaper per image, per token or per minute of video.</p>
<p>The 3090 against the 3090 is different. It is the same chip, the same 24 GB of memory, the same instruction set, and the same software stack. If a job takes an hour on your desk, it takes about an hour in the cloud, so the hourly rate can be compared directly. That is the comparison this piece makes, and it is the only one I would trust without running a benchmark.</p>

<h2>What the rental costs</h2>
<p>Runpod's price list, read on 15 December 2026, has an RTX 3090 with 24 GB of VRAM, 125 GB of system memory and 16 vCPUs at $0.50 an hour. Billing is per second, so a twenty-minute generation job costs about 17 cents, and an idle machine that is stopped costs nothing.</p>
<p>The rest of the same list, for context: an RTX A5000 at $0.27 an hour, an L4 at $0.69, an RTX 4090 at $0.89, an H100 PCIe at $2.89 and an H100 SXM at $4.39. Lambda's on-demand list, read the same day, has an A100 with 40 GB at $1.99 an hour, an A100 with 80 GB at $3.19, an H100 at $4.59 and a B200 at $7.69.</p>
<p>For $0.50 an hour you also get a machine around the card: 16 vCPUs, 125 GB of RAM, a fast network and somebody else's electricity bill. Those matter for video work, where decoding and encoding can bottleneck a home machine before the GPU does.</p>

<h2>What owning costs</h2>
<p>Three numbers decide it, and only one of them is published by a vendor.</p>
<ul>
  <li>The card. A used RTX 3090 is the input I am least happy with. Sold listings move daily and I could not fetch a stable page to cite today, so I am pricing it at $700 as a stated assumption, and the table below shows what happens at $500 and $900. Treat the $700 as a scenario, not a quote.</li>
  <li>Electricity. The U.S. average residential price was 18.17 cents per kilowatthour in September 2026, according to the Energy Information Administration's Electric Power Monthly, table 5.6.A. A machine with a 3090 under generation load draws roughly 450 watts at the wall, which is an assumption, not a measurement: 0.45 kW at 18.17 cents is about 8.2 cents an hour.</li>
  <li>Depreciation. I assume the card is worth $250 after two years, so $450 of value is consumed over the period. Spread over the hours you actually use it, that is the number that decides everything.</li>
</ul>
<p>Two years is 730 days. If you generate for H hours a day, the card costs 450 divided by 730H per hour, and then you add the electricity.</p>

<h2>The break-even, in hours a day</h2>
<div class="table-wrap">
  <table>
    <caption>Owned cost per hour of generation against Runpod's $0.50 an hour, card at $700, resale at $250 after two years, 450 W at 18.17 cents per kWh.</caption>
    <thead><tr><th>Hours a day</th><th>Owned</th><th>Rented</th></tr></thead>
    <tbody>
      <tr><td>1 hour</td><td>$0.70</td><td>$0.50</td></tr>
      <tr><td>2 hours</td><td>$0.39</td><td>$0.50</td></tr>
      <tr><td>3 hours</td><td>$0.29</td><td>$0.50</td></tr>
      <tr><td>4 hours</td><td>$0.24</td><td>$0.50</td></tr>
      <tr><td>8 hours</td><td>$0.16</td><td>$0.50</td></tr>
    </tbody>
  </table>
</div>
<p>Owned wins from two hours a day upward; at one hour the rental is cheaper. The break-even lands at about an hour and a half of generation a day, roughly 45 hours a month. Below that, renting the same card is cheaper, and it is cheaper by more than the table suggests, because renting also means no money tied up in a card that is losing value while it sits idle.</p>

<h2>The two inputs that flip it</h2>
<p>If the card goes into a machine you already own, the break-even is the 1.5 hours above. If you have to build the machine around it, add about $400 for a case, power supply, board, memory and processor, and the break-even moves to roughly three hours a day: the same $0.50 an hour is reached at 2.8 hours of daily use.</p>
<p>The card price moves it too, and more than people expect. At two hours a day, a $500 card that resells for $200 works out to $0.29 an hour, and a $900 card that resells for $300 works out to $0.49, which is the rental price to the cent. The difference between "half the price" and "no saving at all" is $400 of purchase price.</p>
<p>Electricity turns out to be the smaller lever, which surprises people. At 350 W at the wall the break-even is about 1.4 hours a day, and at 550 W it is about 1.5. A 200 W difference moves the line by about eight minutes, because 8 cents an hour of power is small next to 62 cents an hour of card at one hour a day.</p>
<p>The horizon matters more. Keep the card one year instead of two, and at $400 resale the break-even moves out to about two hours a day. Keep it four years, and at $100 resale it comes in to about an hour. A card you keep gets cheaper every month it works; a card you sell after a year has to earn its whole price in twelve.</p>
<p>That is the shape of the decision. The hourly rate is the vendor's, and it is fair. The hourly cost of owning is mostly a guess about how long you keep the hardware and how much of the day it runs, and both of those are yours to know better than I do.</p>

<h2>What the hourly rate hides</h2>
<p>The rental side has costs the table does not show. Your files leave your machine, which rules it out for anything under a confidentiality agreement. A long job can be interrupted by a host going down, and while the per-second billing is fair, an interrupted job is still an interrupted job. And you are renting a container, not a desktop: no second monitor, no local models you keep loaded between jobs.</p>
<p>The owned side hides costs too. A card in a desktop is idle most of the day, and idle hardware still depreciates. Electricity is not the main expense at 8 cents an hour; the capital is. A used card bought at the top of a shortage can lose half its value in a year, which is a risk no rental contract carries.</p>

<h2>What I would do</h2>
<ul>
  <li>Under an hour and a half of generation a day: rent the 3090. No capital, no depreciation, and you can pick a bigger card for the one job that needs it.</li>
  <li>Over three hours a day, consistently, in a machine you already own: buy the card. The saving is real and it grows with use.</li>
  <li>Between the two: rent, and revisit when you find yourself renting every day for a month.</li>
  <li>Either way: rent once before buying. Two hours of the same card is a dollar, and it tells you how your actual workload behaves on it.</li>
</ul>
<p>I did not benchmark anything for this piece, and I have not run a 3090 against a rented 3090 side by side. The prices are published prices read today, the electricity price is the EIA's, and the card price, the power draw and the resale value are assumptions I have printed so you can replace them with yours.</p>

<h2>Sources</h2>
<ol class="sources">
  <li>Runpod GPU pricing, RTX 3090 at $0.50 an hour: <a href="https://www.runpod.io/pricing" rel="nofollow noopener">https://www.runpod.io/pricing</a></li>
  <li>Lambda on-demand GPU pricing: <a href="https://lambda.ai/pricing" rel="nofollow noopener">https://lambda.ai/pricing</a></li>
  <li>U.S. Energy Information Administration, Electric Power Monthly, table 5.6.A, average price by end-use sector, September 2026: <a href="https://www.eia.gov/electricity/monthly/epm_table_grapher.php?t=epmt_5_6_a" rel="nofollow noopener">eia.gov Electric Power Monthly</a></li>
</ol>
<p class="sources">Read on 15 December 2026, in US dollars. Card price of $700, resale of $250 after two years, and 450 W at the wall are stated assumptions, not vendor quotes or measurements. Electricity at 18.17 cents per kWh is the U.S. residential average for September 2026. Your own tariff and your own card price will move the break-even; the arithmetic is printed so you can redo it. Taxes excluded.</p>
