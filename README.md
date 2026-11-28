# .:: paranoiaprivacy.wiki ::.

hand-written privacy guides. black, bold, round. plain html and css, no
build step, no javascript, no analytics, no external requests. the whole
site is a folder of pages and one stylesheet, typeset in the same
self-hosted nunito as its sibling site, 0807.st.

live at https://paranoiaprivacy.wiki. the editorial line: every tool wins
one axis by paying on another, and the page has to name the price.
CONTRIBUTING.md spells out the house voice.

(the repo is not called paranoiaprivacy.wiki: forgejo reserves `*.wiki`
names for its built-in wikis.)

## what's in the box

    index.html          the guide list
    threat-model.html   opsec.html messengers.html browser.html vpn.html
    dns.html email.html phone.html payments.html metadata.html no-kyc.html
    style.css           the whole design
    favicon.ico         tab icon
    button.svg          our 88x31 webring button (hotlink /button.svg, it's fine)
    button-0807.svg     sibling-site button
    g.sh                the deploy script, server side
    gifs/               the mascots
    fonts/              nunito-var.woff2 and its OFL.txt
    CONTRIBUTING.md     the house voice, spelled out
    LICENSE.md          MIT, two exceptions

## how a change ships

this repo is the source of truth. merge here, then on the server:

    ./g.sh

fast-forward pull, copy the site into the web root, stamp a fresh `?v=`
onto the stylesheet link of every page (cloudflare caches `.css` but not
`.html`). `fonts/` is seeded when missing and never overwritten. nothing
restarts because nothing runs. `PULL=0 ./g.sh` publishes the checkout
as-is.

## adding a guide

1. copy an existing page (`messengers.html` is a good template) to
   `<slug>.html`.
2. edit title, description, heading, date and content. available pieces:
   headings, lists, `table`, `blockquote`, `code`, `pre`, callouts
   (`div.note` and `div.warn`), tool rows (`div.tool` with an inline svg
   icon and a `span.badge`), inline svg icons (`svg.bico`).
3. add the page to the list in `index.html`.

every page ends with numbered sources. no sources, no merge.

## hosting it yourself, from zero

dns: an A (and AAAA) record pointing at the box. then:

    git clone https://codeberg.org/Sauul/paranoiaprivacy.git /opt/paranoiaprivacy
    cd /opt/paranoiaprivacy && ./g.sh

the same two lines rebuild everything after a wipe. nginx vhost (certbot
for tls, cloudflare in front here, both optional):

    server {
      listen 80;
      listen [::]:80;
      server_name paranoiaprivacy.wiki;

      root /var/www/paranoiaprivacy;
      index index.html;
      charset utf-8;

      add_header X-Content-Type-Options nosniff always;
      add_header Referrer-Policy no-referrer always;
      add_header Content-Security-Policy "default-src 'none'; style-src 'self'; img-src 'self'; font-src 'self'; base-uri 'none'; form-action 'none'; frame-ancestors 'none'" always;

      access_log off;

      location / { try_files $uri $uri/ $uri.html =404; }
    }

then `nginx -t && systemctl reload nginx`, then
`certbot --nginx -d paranoiaprivacy.wiki`.

the csp has no `script-src`: the browser refuses any script, even one
added by mistake later. `access_log off` is the footer promise, enforced.

## clean urls

internal links are extensionless (`/threat-model`). `try_files` maps them
to the `.html` files; the old `.html` urls keep working.

## rotating mascots

every page shows `<img src="/mascot.gif">`; nginx picks a random gif per
request, no javascript.

`/etc/nginx/conf.d/paranoia-mascot.conf` (http context):

    split_clients "${request_id}" $paranoia_mascot {
        9.09%   /gifs/mascot1.gif;
        9.09%   /gifs/mascot2.gif;
        9.09%   /gifs/mascot3.gif;
        9.09%   /gifs/mascot4.gif;
        9.09%   /gifs/mascot5.gif;
        9.09%   /gifs/mascot6.gif;
        9.09%   /gifs/mascot7.gif;
        9.09%   /gifs/mascot8.gif;
        9.09%   /gifs/mascot9.gif;
        9.09%   /gifs/mascot10.gif;
        *       /gifs/mascot11.gif;
    }

in the vhost server block:

    location = /mascot.gif {
        expires -1;
        try_files $paranoia_mascot =404;
    }

`expires -1` sends `cache-control: no-cache` so cloudflare cannot freeze
one mascot for everyone. reload nginx after editing.

## license

MIT, except `fonts/` (the OFL travels with nunito) and `gifs/`. see
LICENSE.md.

.:: eof ::.
