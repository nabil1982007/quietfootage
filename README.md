# Quiet Footage - static site

Plain HTML, one CSS file, no JavaScript, no build step, no framework. Upload the folder as it is.

## Editing a page yourself, from the browser

1. Open the repo page at github.com/nabil1982007/quietfootage and click the file you want to change, for example `index.html`.
2. Click the pencil icon at the top right of the file.
3. Make your edit, then click **Commit changes** at the bottom (keep the branch on `main`).
4. Wait about a minute. https://quietfootage.com updates on its own.

Nothing to install. If a change goes wrong, open the file's **History** and revert it the same way.

## What is in here

```
index.html                  home
start-here.html             how the price tables are built
articles/index.html         article list
articles/kling-ai-free-pricing-credits.html
articles/ai-video-cost-per-second.html
tools.html                  tools covered, linked to their own pricing pages
about.html                  author page
contact.html                one email address, no form
privacy.html                includes Google's required advertising-cookie wording
affiliate-disclosure.html   states plainly that there are no affiliate links yet
404.html                    not-found page
robots.txt                  allow all, points at the sitemap
sitemap.xml                 10 URLs
assets/style.css            the only stylesheet, mobile first, light and dark
check-placeholders.sh       lists every unfilled placeholder
```

## Fill the placeholders before publishing

Three placeholders are used across the site:

| Placeholder | Where it goes | Appears |
|---|---|---|
| `Alex` | byline, footer, about page | every page |
| `contact@quietfootage.com` | contact address, mailto links | contact, about, privacy, start-here, affiliate disclosure, 404 |
| `https://quietfootage.com` | canonical links, sitemap, robots.txt | every page plus sitemap.xml and robots.txt |

Check what is left:

```sh
./check-placeholders.sh
```

It prints every occurrence as `file line placeholder`, groups them by count, and exits 1 while anything remains. Replace them in one pass:

```sh
grep -rl 'Written by Alex' . | xargs sed -i 's|Written by Alex|Written by Your Name|g'
grep -rl '<span>By Alex</span>' . | xargs sed -i 's|<span>By Alex</span>|<span>By Your Name</span>|g'
grep -rl 'contact@quietfootage.com'       . | xargs sed -i 's|contact@quietfootage.com|you@example.com|g'
grep -rl 'https://quietfootage.com'    . | xargs sed -i 's|https://quietfootage.com|https://example.com|g'
```

`https://quietfootage.com` must have no trailing slash. Use the final address, including the subfolder if you host the site as a project page (`https://user.github.io/repo`), because the canonical tags and sitemap are absolute.

## Preview locally

```sh
python3 -m http.server 8000
# open http://localhost:8000
```

Opening `index.html` straight from the file system also works, because every internal link is relative.

## Publishing on GitHub Pages

- **Root domain or user site** (`username.github.io`): push the contents of this folder to the repo root. Nothing else to change.
- **Project page** (`username.github.io/repo`): push the same contents to the repo root as well. All internal links and the stylesheet path are relative, so the site works under the subfolder without edits.
- Enable Pages in the repo settings, branch `main`, folder `/`.
- Custom domain later: add the domain in Pages settings and put the final address in `https://quietfootage.com`.

Two known limits of static hosting to be aware of:

1. **404 page.** GitHub Pages serves `404.html` for a missing path. Relative links inside it resolve against the missing URL, so a missing page two folders deep can load the 404 without its stylesheet. A missing page at the top level (the usual case) is fine.
2. **Trailing slash.** `articles/index.html` is linked as `articles/`. GitHub Pages resolves that to the index file; most static hosts do the same.

## Keeping the prices honest

Each article prints the date its numbers were read. When a vendor changes a price, edit the figure, change the "Last updated" date in the byline and in the sources note, and add the new date to `sitemap.xml` `lastmod`. Do not update a number without updating the date.

## Traffic stats

Every page ends with a small Cloudflare Web Analytics beacon (free, cookie-free, no banner). It is the only script on the site. To see visits, open the Cloudflare dashboard, then Analytics > Web analytics > quietfootage.com. Removing that script stops the stats.

## Ads

`privacy.html` already contains Google's required wording for advertising cookies, taken from the AdSense help page "Required content" (`https://support.google.com/adsense/answer/1348695`): the three bullets on third-party vendors, Google's advertising cookies, and opting out through Ads Settings or aboutads.info. The section on other ad networks is written to be filled in if a second network is ever added. No ad code is in the pages yet.
