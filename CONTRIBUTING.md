# contributing

paranoiaprivacy.wiki is hand-written static pages about practical privacy.
one maintainer, strong opinions. the bar is accuracy, not volume.

## what helps

* dead links, dead instances, dead tools. this space rots fast (a mirror
  died the same week i recommended it), so reports and fixes are gold.
* factual corrections, with a source.
* a new tool or technique on an existing page, in the house voice, sourced.
* for a new page or a big rewrite, open an issue first so nobody wastes an
  evening.

## IMPORTANT

* everything lowercase, headings and brand names included.
* no em dashes, no en dashes(NO AI SLOP). commas, colons, periods and parentheses cover
  everything. hyphens in compound words are fine.
* if you cannot source it, do not write it.

## technical rules

* plain html plus the one shared `style.css`. no javascript: the csp has no
  script-src, the browser will refuse your script anyway.
* no external requests. fonts self-hosted, icons inline svg (simple-icons
  paths for brands, stroke icons with class "bico" for the rest).
* new pages: copy an existing one, keep the header and footer pattern, add
  it to `index.html`.
* preview locally: python3 -m http.server 8080

## how changes ship

i review and merge, then run `./g.sh` on the server: pull, copy to the
webroot, cache-bust the css link.

## license of contributions

by contributing you agree your work is MIT, matching LICENSE.md.
