# opsec

_paranoiaprivacy.wiki — opsec_

operational security is the habit, not the app. every other guide on this site hands you a tool. this one is about not defeating that tool with your own behavior. the strongest encryption on earth is undone by logging in from your home connection, reusing a username, or bragging once. tools are cheap and mostly solved. discipline is the whole game, and the part nobody can install for you.

## the mosaic problem

no single fact needs to identify you. modern surveillance works by aggregation: a timezone here, a username there, a phone model in some metadata, a turn of phrase, a login time, a reused profile photo. each is harmless alone. assembled, they converge on one person. this is why "i have nothing to hide" misses the point, and why the goal is not to bury one secret but to stop the pieces from linking. you defend the seams between facts, not the facts themselves.

## compartmentalization

the core technique is to keep separate purposes in separate, non-touching compartments, so a breach of one does not collapse the rest. the rule that makes it work is blunt. **never cross the streams**. a single overlap can undo months of care.
  compartmentkeep separate identityreal name and each pseudonym never share a single account, ever emaila different address or alias per identity, never reused across them loginunique passwords, so one breach dump cannot unlock the others networkthe pseudonym never touches your home ip: tor, or a dedicated path browserseparate profiles or containers, no shared cookies or logins devicefor high stakes, a separate device or vm for the separate identity paymenta pseudonym pays with cash or monero, never your card timeif it matters, do not run both identities on the same daily schedule  the one-slip rulecompartments are all-or-nothing. logging into your pseudonymous account once from your real phone, or paying for the "anonymous" server with your own card, or reusing the handle you have had since 2012, permanently welds the two identities. correlation does not expire, and it cannot be undone. one mistake, and it was never separate.
## how identities actually get linked

the practical attacks are mundane, which is exactly what makes them effective.

- **reuse.** the same username, email, avatar, or bio across two accounts is a free link. search engines and breach-aggregation sites do that matching for anyone. choose identifiers that share nothing.
- **timing and pattern of life.** two "unconnected" accounts only ever active 9pm to midnight in the same timezone, both quiet on the same holidays, are one person's schedule. your rhythm is a fingerprint.
- **network position.** the same ip, the same rare browser fingerprint, the same dns resolver behind both accounts links them regardless of names. this is why the pseudonym needs its own network path.
- **stylometry.** writing style is identifying, and software does this automatically. the same idioms, misspellings, punctuation and emoji, the same jokes can match a pseudonym to a real byline. for high stakes, write deliberately differently, and never copy-paste text between identities.
- **metadata.** a photo or document carries the device model, the timestamp, sometimes gps, and the author field. strip it before it leaves, every time. see metadata.

## the pseudonym lifecycle

a separate identity is not a name, it is a discipline with three phases. **create it clean:** new email, new username sharing nothing with you, established over tor from the start, never once touched by your real ip, number, or payment method. an identity is only as anonymous as its dirtiest moment, and the first login sets the ceiling. **keep it clean:** access it only through its own compartment, never cross-post, never mention it from your real identity, and keep its schedule and voice distinct. **retire it clean:** if it is ever compromised, or even might be, **burn it, do not repair it**. abandon the identity entirely rather than trying to patch a leak, because you rarely know how much has already linked. a burned pseudonym is a cost. a repaired-but-linked one is a trap.

## tools for the high end

when the threat model is serious, the operating system itself becomes a compartment. **tails** is an amnesic live system on a usb stick. it routes everything through tor and forgets everything on shutdown, leaving no trace on the machine, ideal for a session that must not persist. **whonix** forces all traffic through tor at the network layer and isolates the workstation from the gateway, so even malware cannot discover your real ip. **qubes os** compartmentalizes your whole computer into isolated virtual machines, so a compromise in one stays in one. these are not for everyone, and they add real friction. reach for them only when your threat model earns them.

## need-to-know

the cheapest control there is. information you never share cannot leak, and a secret shared is a secret you no longer control. do not publish your setup, do not announce your tools, do not tell people which measures you take. every detail you volunteer narrows an adversary's search. the quietest profile is the hardest to attack, and the person who explains their opsec in public has already spent some of it.

## you are the weakest link

attackers rarely break the cryptography. they break the human. a convincing phishing email, a moment of laziness, an offhand boast, reusing one password because it was easier tonight. the failure is almost never the tool. build routines you can actually keep, because the measure you sustain for years beats the elaborate one you abandon in a month, and consistency is itself a defense. the account careful nine times and sloppy once is identified by the tenth.
 match effort to the threatopsec has a cost, and burning out is a real failure mode. the point of a threat model is to spend that effort where it matters and nowhere else. full compartmentalization for a nosy advertiser is exhausting and pointless. skipping it when a real adversary is involved is reckless. calibrate first, then hold the line you have drawn.
## a working checklist

- one identity per purpose, and they never share an account, email, password, or device.
- the pseudonym never touches your home network or your real payment method.
- strip metadata from everything before you send it.
- turn off lock-screen message previews.
- assume anything you post can be screenshotted and kept forever.
- if an identity is compromised, burn it, do not repair it.
- write your rules down once, then follow them even when it is inconvenient.

## sources

- [1] eff surveillance self-defense, your security plan
- [2] eff surveillance self-defense, attending a protest
- [3] privacy guides, common threats
- [4] privacy guides, account creation and pseudonyms
- [5] tails, the amnesic incognito live system
- [6] whonix, anonymous operating system
- [7] qubes os, security through compartmentalization
- [8] data detox kit (tactical tech)

[ home ]

.:: eof ::.
