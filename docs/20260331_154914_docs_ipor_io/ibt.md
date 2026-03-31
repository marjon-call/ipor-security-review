---
source: https://docs.ipor.io/ipor-derivatives/interest-rate-derivatives/ibt
crawled_at: 2026-03-31T15:49:14.128927
---

IBT in IPOR is not an ERC20 token. Instead, it's a measure of interest rate over time saved in the token. This allows us to track the floating interest rate between 2 points in time.

IBT is used by the swap AMM to price the floating leg and can be used by anybody who would like to know what the "average" floating rate has been between two blocks.

### [hashtag](https://docs.ipor.io/ipor-derivatives/interest-rate-derivatives/ibt\#how-is-ibt-calculated)    How is IBT calculated?

At inception, the value of the IBT price is set to 1. At every IPOR publication, the IBT price is updated to reflect the accumulating rate. Rate is added without compounding using the following formula:

IBTnew=IBTold⋅eIPOR⋅ΔTTYearIBT\_{new} = IBT\_{old} \\cdot e ^{\\frac{IPOR \\cdot \\Delta T}{T\_{Year}}} IBTnew​=IBTold​⋅eTYear​IPOR⋅ΔT​

Where IBT is the price at the rebalancing - _n_ is the current rebalancing, _n-1_ is the moment of the last rebalancing. Delta T is the time that has passed between 2 rebalancings.

IBT is a valuable measurement of the closely approximated, on-chain value of the Inter-Protocol Offered Rate (floating) over time.

### [hashtag](https://docs.ipor.io/ipor-derivatives/interest-rate-derivatives/ibt\#continuous-compounding)    Continuous compounding

Above formula is of course a formula for continuously compounding interest rate. This is the standard accross IPOR Protocol. It's worth noting that AAVE currently uses compounding every second and Compound "compounds" interest every day. Because of the different rate of compounding there is a difference how APR converts to APY however markets already price those difference in since the main number that is refered to is actually APY.

[PreviousIPOR Publicationchevron-left](https://docs.ipor.io/ipor-derivatives/interest-rate-derivatives/ipor-publication) [NextIndicative Term Sheetchevron-right](https://docs.ipor.io/ipor-derivatives/interest-rate-derivatives/indicative-term-sheet)

Last updated 4 months ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject