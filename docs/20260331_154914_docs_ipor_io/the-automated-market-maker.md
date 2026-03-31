---
source: https://docs.ipor.io/ipor-derivatives/automated-market-maker/the-automated-market-maker
crawled_at: 2026-03-31T15:49:14.129365
---

The AMM (Milton) is a dynamic pricing mechanism that offers quotes to users of the protocol for pay fixed rates (receive floating) or receive fixed rates (pay floating). The AMM takes the current IPOR rate at the time of quote and adds a spread taking into account a trailing moving average, the size of the trade, the risk exposure of the pool, current volatility, and reversion to the mean.

**How is the Spread Calculated?**

The IPOR Protocol is tuned to replicate the industry-standard methods to price interest rate swaps and apply them to the blockchain environment. The following criteria are computed to come up with the fair market price for the swap:

1. Volatility

2. Recent trend

3. Demand

4. Maturity

5. Direction (long or short)


* * *

[PreviousIndicative Term Sheetchevron-left](https://docs.ipor.io/ipor-derivatives/interest-rate-derivatives/indicative-term-sheet) [NextLiquidity Provisioningchevron-right](https://docs.ipor.io/ipor-derivatives/automated-market-maker/liquidity-provisioning)

Last updated 4 months ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject