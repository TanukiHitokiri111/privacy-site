# browser

_paranoiaprivacy.wiki — browser_

you are followed two ways at once. by **trackers** loaded into the pages you visit (scripts, pixels, third-party cookies), and by your browser's own **fingerprint**, the near-unique combination of user agent, screen, fonts, hardware and settings that identifies you with no cookie at all. a good setup fights the first hard, and is careful not to make the second worse. these two goals sometimes pull in opposite directions, which is the whole subtlety of this page.

## the browser choice is a tradeoff, stated plainly

first, the objection any honest guide has to concede is that there is no browser that simply wins, only trades between three axes. **content blocking**, killing trackers and ads before they load. **security architecture**, surviving a malicious page that attacks the browser itself. **fingerprint resistance**, not standing out from the crowd. every browser leads on one axis by giving ground on another, so the pick follows your threat model, not a leaderboard.

on the content-blocking axis, one technical fact does settle things. full ublock origin depends on the blocking `webRequest` api that chrome's manifest v3 removed. it stopped working on stable chrome with chrome 138 (july 2025), and the web store purges the remaining manifest v2 extensions through 2026, while firefox has committed to keeping manifest v2. chrome's replacement api caps filter rules and forbids the dynamic blocking that makes a content blocker effective against fast-rotating tracking infrastructure.

- **firefox**, or the hardened fork **librewolf** (privacy defaults baked in, telemetry stripped, no first-run phone-home). full ublock origin and the deepest anti-tracking toolbox, the default pick when profiling and ads are the enemy. the honest trade is that chromium's sandboxing and exploit mitigations are stronger, a point security-focused projects like grapheneos make loudly. if your model is targeted exploitation more than tracking, weigh that axis heavier.
- **brave**, the chromium answer, with ad-blocking built into the engine itself, sidestepping the extension api entirely, on top of chromium's hardened sandbox. the trade is that you ride the chromium monoculture that google steers, and you will want ten minutes in settings to switch off the crypto and sponsored clutter.
- **trivalent**, the all-in pick on the security axis, secureblue's hardened chromium for desktop linux, built from vanadium's patches (grapheneos's browser) on fedora's chromium base, with hardened_malloc underneath. the project states its priorities without blinking. security first, and anything that trades security for privacy is out of scope, which is why it keeps manifest v3 and relies on chromium's built-in content filter rather than full ublock origin. the trades are linux only, and the strongest exploit resistance on this list paired with the weakest ad-blocking, by design.
- **mullvad browser**, tor browser's fingerprint-resistance engineering without the tor network, built by the tor project together with mullvad. out of the box, the strongest "look like everyone else" story at normal browsing speed, designed to pair with a trusted vpn. the trade is the point itself. its protection comes from uniformity, so piling on extensions or per-site tinkering defeats it, and some sites break against its strictness.
- **not** chrome, edge or opera for content blocking. all chromium, all following the same api removal, all leaving you on the crippled "lite" blocker.

## extensions that actually help

every extension is code you trust with everything you read and type, and every extension adds bits to your fingerprint. the goal is the shortest list that does the job, not the longest. these earn their place:

ublock origin essential content blocker

the one that matters, and close to the only one most people need. a wide-spectrum blocker that stops ads, third-party trackers and known-malicious domains before they load, on very low memory and cpu. default settings are already strong. the advanced "dynamic filtering" mode lets you allow or block per-site, per-request, which is powerful and worth learning. cisa has recommended content blockers as a defense against malvertising and drive-by malware, so this is a security control, not just a comfort. install it from the official source and enable a couple of extra filter lists (annoyances, privacy) and you are done.

a password manager essential bitwarden / keepassxc

unique strong passwords everywhere so a single breach never cascades, generated and stored for you. the phishing benefit is underrated. a manager fills your bank password only on the exact domain it was saved for, so a convincing lookalike gets nothing, because the url does not match. bitwarden if you want sync (hosted, or self-hosted with vaultwarden). keepassxc if you want a purely local encrypted file you control end to end. pair it with a hardware key or an authenticator app for two-factor. arguably the single highest-impact tool on this entire site.

firefox containers recommended multi-account containers

the built-in way to keep sites in separate cookie jars, so a login in one context cannot follow you into another. with the multi-account containers add-on (plus temporary containers for one-off isolation), facebook lives in its own sealed box, your work google and personal google never see each other, and a pseudonymous session cannot leak into your real identity. this is compartmentalization built into the browser, and the cleanest defense against cross-site tracking without breaking logins.

the smaller wins optional clearurls, cookie cleanup

clearurls strips tracking parameters from links, the `utm_*` and click-id tails that follow you between sites. if you do not run strict tracking protection, cookie autodelete wipes a site's cookies when you close its tab. and then stop. two old favourites, decentraleyes and standalone referrer-control add-ons, are largely redundant now that firefox handles those cases natively, and every extra extension is more attack surface and more fingerprint for a shrinking return. more extensions is not more privacy.

## settings that matter, in five minutes

in firefox: enhanced tracking protection on **strict**, telemetry and studies off, https-only mode on, and change the default search engine if you would rather not route every query through google. that is most of the benefit for almost none of the effort. resist the urge to hand-edit fifty `about:config` flags from a forum thread, for the reason in the next section.

## search

your search history is one of the most intimate datasets that exists about you, and google ties it to your account, your ip and its ad machine. leaving it costs one minute in settings, so this section has no google in it. the honest landscape, from turnkey to sovereign.

- **duckduckgo**, the easy default. no search profiling, no account, results sourced mostly from bing with its own crawling on top. us jurisdiction, and by far the smoothest switch for a non-technical household.
- **brave search**, the polished independent. brave built its own index instead of proxying someone else's, answers without a profile, and works fine outside the brave browser. results hold up for daily use.
- **mojeek**, the purist. a fully independent crawler and index since 2004, uk-based, no tracking by policy. the index is smaller, so niche queries can feel thin, and that is the honest price of true independence.
- **startpage**, google's results without google's profiling. it fetches from google as an anonymizing middleman, so quality survives. two trades worth knowing. it depends entirely on google's cooperation, and it has been owned since 2019 by system1, a us ad-tech company, under a privacy policy that has held so far.
- **4get**, the scrappy proxy. a fast metasearch in the searxng family that scrapes google, brave, duckduckgo, mojeek and others, returns clean results with no profile, works without javascript, and ships real search filters, which searxng mostly lacks. the author runs the flagship at 4get.ca and keeps a live instance browser there, worth bookmarking because upstream engines rate-limit scrapers and mirrors rotate. community mirrors currently include 4get.zzls.xyz, 4get.hbubli.cc and 4.nboeck.de. the trade is the usual proxy trade, you move trust from the engine to whoever operates the instance, and only 4get.ca is run by the developer himself, so treat the rest like any public searxng box, or run your own.
- **searxng**, the sovereign option, in this site's spirit. a self-hosted metasearch engine that queries many sources and returns results with no profile and no logs you don't control, on your own box. one container on the server you already run.

and then there is the niche shelf, small independent indexes that are not trying to replace the engines above. they are discovery tools for the web that commercial ranking buried, and they collect nothing worth speaking of, because nobody is monetizing them.

- **marginalia**, a one-person engine with its own crawler and index that deliberately ranks text-heavy, non-commercial pages first, the personal sites and hand-written html that google stopped surfacing years ago. open source, grant-funded, and unreasonably good at "show me something real about this". it now lives at marginalia-search.com. the trade is that it is a serendipity engine, precise or commercial queries will come back thin, and that is the point.
- **wiby**, a hand-curated index of the classic web, hobbyist pages in plain html, some untouched since the era they were written in, fed by user submissions and reviewed by a human. the "surprise me" button is the whole product, one click onto a random personal page, and the best argument that the old web never died, it just stopped ranking. the trade is a tiny index that answers curiosity, not questions, a rabbit hole rather than a reference desk.

a sober note on this shelf: stract, the most promising of the recent one-person engines, no longer answers searches, and its old domain now sells pr software. small indexes run on one person's evenings. enjoy them, donate if you can, and keep a daily driver from the list above.

## the fingerprint paradox

the more you customize, the more unique you look. a heavily tweaked firefox can be *more* identifiable than a stock one, because almost nobody else has your exact set of changes. you have traded cookie-tracking for fingerprint-tracking. eff's cover your tracks tool lets you measure how identifiable your browser actually is. if you want deep hardening, do not improvise it. use a curated, community-reviewed config like **arkenfox user.js**, or simply run librewolf, which ships those defaults. understand that you are trading convenience and blending-in for a stricter policy, and decide whether your threat model is worth it.

the same logic applies to the spoofing extensions people keep asking about, chameleon and user-agent switcher and manager. they randomize or rewrite what your browser claims to be, per site or per session, which sounds like camouflage. the catch is that a claim can be checked. advanced scripts compare the user-agent string against dozens of signals it cannot fake (rendering quirks, fonts, javascript behavior, the network stack), and an inconsistent identity is itself a strong fingerprint. arkenfox and the tor project both advise against extension-level spoofing for exactly this reason, and engine-level protection (firefox's resistfingerprinting, librewolf, mullvad browser) does the same job coherently instead. if you enjoy per-site identity control and accept being detectable as a spoofer, chameleon is the better built of the two. know the trade before you install.

## when you need to actually disappear

**tor browser**, unmodified, is the tool for real anonymity: don't resize the window, don't install extensions, don't log into accounts that know you, don't maximize. its entire design is that every user presents an identical fingerprint, and every change you make chips at that. where tor is blocked, bridges (including obfs4 and snowflake) get you onto the network. **mullvad browser**, covered above, is that same engineering at everyday speed, without the tor network.
 the myth worth killingprivate or incognito mode only clears local traces on your own machine, cookies and history. the sites you visit, your dns resolver, your isp and your employer's proxy see exactly the same traffic as a normal window. it hides your browsing from someone who later uses your computer, and from no one else.
## sources

- [1] ublock origin, unofficial site
- [2] ublock origin, source and documentation
- [3] mullvad browser (tor project + mullvad)
- [4] tor project, download and bridges
- [5] librewolf, hardened firefox fork
- [6] arkenfox user.js (firefox hardening, curated)
- [7] arkenfox wiki, extensions (why not to spoof the user agent)
- [8] grapheneos, web browsing recommendations (the security-axis case)
- [9] trivalent, secureblue's hardened chromium for desktop linux
- [10] eff, cover your tracks (measure your fingerprint)
- [11] privacy guides, desktop browsers
- [12] privacy guides, search engines
- [13] mojeek, about (independent index)
- [14] searxng, documentation
- [15] 4get, source and documentation
- [16] 4get, official instance browser (live status)
- [17] marginalia search, independent index for the non-commercial web
- [18] wiby, search engine for the classic web

[ home ]

.:: eof ::.
