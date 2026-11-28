# payments

_paranoiaprivacy.wiki — payments_

every card transaction is a named, timestamped, geolocated record, kept for years and shared further than you think: processors, banks, "data partners", and eventually breach dumps. this guide is about not narrating your life to that pipeline. it is not legal advice, and it is not about hiding from a court order. it is about which of the many people who currently see your spending actually need to.
 privateknow the tradenot private
## cash

the original privacy instrument. no account, no ledger, no profile, no counterparty keeping a record of who bought what. still legal, still unbeatable for in-person purchases, and worth using while it exists. notice every push to retire it for what it also is, the removal of the last unmonitored way to pay.

## prepaid cards and vouchers

bought with cash, spent online where accepted. useful for one-off purchases at merchants you would rather keep out of your banking history. read the activation terms first. some issuers demand identity to activate, which quietly defeats the entire purpose. treat them as single-use and don't reload them from a bank account, which would relink them to you.

## virtual cards

one-time or per-merchant card numbers, offered by revolut, privacy.com in the us, and a growing list of banks. be precise about what they protect and what they don't. the merchant never learns your real card number, so a breach of that merchant burns one disposable number instead of your account. subscriptions cannot silently renew forever because you can freeze a single card, and a merchant cannot join your purchase to your identity via the card. but your bank still sees every transaction. this is compartmentalization against merchants and data brokers, not privacy from your bank or the card network.

## why bitcoin is not private

the single most expensive misconception in this space. bitcoin is a **public, permanent ledger**. every amount, every address, and every link between them is visible to anyone, forever. addresses are pseudonymous, not anonymous, and the entire business of chain analysis (chainalysis, elliptic and peers, selling to exchanges and governments) exists to attach names to them by clustering addresses and following flows. paying with bitcoin from an exchange account that holds your id is arguably worse than a card. a card record may age out of some systems, but the blockchain entry never does, and it can be re-analyzed years later with better tools.
 opt-in privacy marks youbitcoin privacy tools, coinjoin and mixers, are add-ons, imperfect, and legally exposed. the operators of samourai wallet's whirlpool coinjoin were arrested in 2024, and tornado cash developer roman storm was convicted in august 2025 of running an unlicensed money-transmitting business. the tornado cash sanctions themselves tell a more interesting story. ofac sanctioned the mixer's smart contracts in 2022, the fifth circuit ruled in november 2024 (van loon v. treasury) that immutable code is not sanctionable "property", and treasury delisted tornado cash in march 2025. code won that round, its authors did not. and the practical problem survives every court ruling. on a transparent chain, *using* a mixer visibly flags your coins as "mixed", which some exchanges treat as suspicious and freeze. opt-in anonymity singles you out as one of the few who bothered. default anonymity hides you in the whole crowd. that difference is the entire argument for what follows.
## monero (xmr), private by default

monero is the one built so that privacy is mandatory and automatic for everyone, which also means the anonymity set is large and uniform rather than a suspicious minority who opted in. it hides all three things a transaction otherwise leaks, using a separate, purpose-built mechanism for each. the mechanisms are the whole reason "just use monero" is real advice and not hype, so here they are plainly.

### stealth addresses (hides the receiver)

every payment goes to a fresh **one-time address** derived from the recipient's public address. two payments to the same person land on completely different on-chain addresses, so an observer cannot link them, cannot total someone's income, and cannot tie any payment back to a published address. the recipient scans the chain with a private **view key** to find the outputs that belong to them.

### ring signatures (hides the sender)

your real input is signed together with decoy outputs pulled from the chain, and the signature proves that one member of the group authorized the spend without revealing which. the current ring size is 16, so every spend has sixteen equally plausible origins. this is the piece the coming upgrade replaces, see below.

### ringct (hides the amount)

ring confidential transactions conceal how much moved, using pedersen commitments plus range proofs (bulletproofs+) that let the network verify the sums balance and that no coins were created from nothing, all without exposing a single figure.

### dandelion++ (hides the origin ip)

before a transaction is broadcast widely, it is relayed quietly along a random "stem" of nodes, so the ip that first announces it to the world cannot be pinned to where it actually originated. content privacy on the chain, network privacy at propagation.

### fcmp++, the anonymity set becomes the whole chain

the one weakness left in the ring model is the ring's size. sixteen decoys is still sixteen, and sophisticated statistical analysis can occasionally lean on decoy-selection patterns. **full-chain membership proofs (fcmp++)** replace the ring with a zero-knowledge proof that your spend belongs to the *entire set of unspent outputs on the chain*, millions of them, without revealing which one. crucially, as of mid-2026 this is **not yet live**. the integration has been through independent review (veridise, and a trail of bits audit of the 1a/1b integration in may 2026) and is moving toward a consensus hard fork. the low-quality "it activated in january" posts are wrong. when it does land, monero's anonymity set stops being a small ring and becomes, effectively, everyone. track it. do not claim it as done.

## acquiring it without kyc

the on-ramp is where privacy is usually won or lost, because buying xmr with your name attached and only then "going private" leaves that identity record at the door. after regulated exchanges delisted monero under mica and travel-rule pressure, and after localmonero shut down in 2024, acquisition moved to methods that never ask for id in the first place. four families, in rough order of privacy:

- **decentralized p2p exchanges.** haveno is the monero-native dex, a desktop app running entirely over tor with no central operator to shut down or subpoena and no account, the closest successor to localmonero's role. for bitcoin, bisq (and bisq 2, which adds atomic swaps) and robosats (lightning, over tor) play the same part. you trade directly with a counterparty under escrow.
- **atomic swaps.** swap btc to xmr directly between wallets with no intermediary holding funds, using the comit protocol via desktop tools such as eigenwallet (formerly unstoppableswap). the most trustless route. slower and more technical.
- **privacy aggregators.** trocador scours many no-kyc instant exchangers over tor to find a rate and route, shielding your ip and metadata from the underlying providers.
- **cash.** a bitcoin atm for small amounts (id-free under a per-operator threshold, then swap to xmr), or a p2p cash-by-mail trade. the least digital footprint, the most old-fashioned friction.
 no account is not no logs"no kyc" and "anonymous" are different claims. an instant swapper with no account can still record your ip and the addresses involved, a custodial one can freeze your funds, and small unknown services carry exit-scam risk. two habits close the common leaks: reach these services over tor, and point your wallet (feather, monerujo, cake) at a trusted node, since a hostile "spy node" can log the ip that broadcasts your transaction.

to choose among all of it, the community-run directory kycnot.me catalogues and grades no-kyc services, and this wiki has a full no-kyc guide covering the same idea well beyond crypto.

## the honest limits

monero is not magic, and treating it as such is how people get caught.

- **the on-ramp is the exposure.** buying with your name attached and then moving to private methods still leaves that first record. id-free routes are covered in acquiring it without kyc, above.
- **your device is the weakest link.** perfect on-chain privacy is worthless if malware reads your wallet, your clipboard, or your screen. endpoint security and opsec come first.
- **view keys are optional transparency, not a backdoor.** you can hand an auditor or accountant a view key to prove a payment without giving up spending control. selective, and entirely on your terms.

## the diary you sell for crumbs

loyalty cards are a straight trade, your complete purchase history in exchange for a discount. maybe worth it, maybe not, but make that call consciously, not at the till with a queue behind you.

## sources

- [1] monero, what is monero
- [2] monero, moneropedia (stealth addresses, ring signatures, ringct)
- [3] monero, full-chain membership proofs
- [4] zero to monero (the cryptography, in depth)
- [5] haveno, decentralized xmr exchange
- [6] bisq, decentralized btc exchange
- [7] trocador, privacy swap aggregator
- [8] kycnot.me, no-kyc services directory
- [9] steptoe, treasury delists tornado cash after the fifth circuit ruling (van loon)
- [10] privacy guides, cryptocurrency

[ home ]

.:: eof ::.
