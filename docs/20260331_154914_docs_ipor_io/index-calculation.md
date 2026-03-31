---
source: https://docs.ipor.io/ipor-derivatives/interest-rate-derivatives/index-calculation
crawled_at: 2026-03-31T15:49:14.128793
---

### [hashtag](https://docs.ipor.io/ipor-derivatives/interest-rate-derivatives/index-calculation\#index-components)    Index Components

The cornerstone of the IPOR Protocol is the index rates which is sourced from established and robust DeFi credit markets. Conditions for selection of the money markets for the index are outlined in the Manifesto, but in a nutshell, the rates used to compile the index come from credit markets that:

- are decentralized - work as on-chain smart contracts

- are established - they have aggregated users and liquidity over time

- have proven security track record


The IPOR Oracle service sources the interest rates for every block for any given currency from appointed markets and compiles the IPOR Index rate.

### [hashtag](https://docs.ipor.io/ipor-derivatives/interest-rate-derivatives/index-calculation\#index-formula)    Index Formula

The IPOR Index rate is essentially the market cost of money defined by a weighted average of rates sources at all money markets included in IPOR:

IPOR(Borrow)=∑i∈Iwib⋅riWborrowIPOR(Supply)=∑i∈Iwis⋅riWsupplyIPOR(Borrow) = \\frac{\\sum\_{i \\in I} w^b\_i \\cdot r\_i}{W\_{borrow}}\\\

IPOR(Supply) = \\frac{\\sum\_{i \\in I} w^s\_i \\cdot r\_i}{W\_{supply}}IPOR(Borrow)=Wborrow​∑i∈I​wib​⋅ri​​IPOR(Supply)=Wsupply​∑i∈I​wis​⋅ri​​

IPOR=IPOR(Borrow)+IPOR(Supply)2IPOR = \\frac{IPOR(Borrow) + IPOR(Supply)}{2}
IPOR=2IPOR(Borrow)+IPOR(Supply)​

IPOR Borrow is the weighted average of the rate to borrow.

IPOR Supply is the weighted average of the rate to lend.

Weight is the total amount borrowed or supplied on a given market.

Finally, IPOR is the simple average between those two.

### [hashtag](https://docs.ipor.io/ipor-derivatives/interest-rate-derivatives/index-calculation\#standarizing-the-rate)    **Standarizing the rate**

It is important to note, that the rate that money markets such as AAVE and Compound quote is not always the actual rate, but rather an APY that accocunts for compounding. In order to be able to compare apples for apples the rate is "deflated" to the actuall rate and then compounding is done via the [IBT](https://docs.ipor.io/ipor-derivatives/interest-rate-derivatives/ibt#continuous-compounding)

### [hashtag](https://docs.ipor.io/ipor-derivatives/interest-rate-derivatives/index-calculation\#updating-the-index)    Updating the Index

The IPOR is meant to evolve to become the representation of the fair market cost of money. Given the speed of innovation in DeFi and the free flow nature of capital across protocols and chains, it is expected that new platforms will be added, and some platforms will be removed over time. The index methodology may need to be changed or updated, and decisions must be made about how to transition from one construction to another. The IPOR DAO will govern decisions like these.

#### [hashtag](https://docs.ipor.io/ipor-derivatives/interest-rate-derivatives/index-calculation\#listing)    Listing

When adding a new market to the index, the new rate mustn't cause a sudden jump in the rate. To smooth the process of onboarding new platforms, IPOR oracle will be increasing their weight block over block in a span of the DAO-appointed phase-in period linearly from 0% to 100% of its standard weight as determined by the liquidity in a given protocol.

#### [hashtag](https://docs.ipor.io/ipor-derivatives/interest-rate-derivatives/index-calculation\#delisting)    Delisting

Delisting of the protocol can happen in 2 ways:

- Standard delisting - the process is generally the reverse of listing a new protocol. Weight is reduced from 100% to 0% over the appointed phase-out time.

- Emergency delisting - should there be a justified reason to remove the protocol listed as a part of IPOR in an emergency mode (ex. due to hack, fraud, etc.) admin of the oracle may invoke an emergency delisting with immediate consequences.


[PreviousInterest Rate Derivativechevron-left](https://docs.ipor.io/ipor-derivatives/interest-rate-derivatives/interest-rate-derivative) [NextIPOR Publicationchevron-right](https://docs.ipor.io/ipor-derivatives/interest-rate-derivatives/ipor-publication)

Last updated 4 months ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject