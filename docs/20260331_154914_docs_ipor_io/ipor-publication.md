---
source: https://docs.ipor.io/ipor-derivatives/interest-rate-derivatives/ipor-publication
crawled_at: 2026-03-31T15:49:14.128669
---

Because gas cost is a serious issue on the Ethereum blockchain, the protocol can not afford the luxury of publishing the IPOR rate to the blockchain every block. Instead, we need to be pragmatic about the IPOR publication so that it is sustainable and useful.

### [hashtag](https://docs.ipor.io/ipor-derivatives/interest-rate-derivatives/ipor-publication\#heartbeat-time-and-volatility)    Heartbeat, time, and volatility

Should no trades occur on the IPOR Protocol, the oracle will keep the "pulse" by publishing IPOR. This publication will occur depending on volatility and time since the last publication. This way, if the volatility is significant but only for a short while, the oracle will not be overwhelmed by a large number of publications. At the same time, if the rate is not changing much, the publication will still take place, just less often.

"Pulse" is controlled by function:

requiredIndexDiff=tresholdNumeratorg(ΔT/60)requiredIndexDiff = \\frac{ tresholdNumerator\_{g} }{ (\\Delta T/60) } requiredIndexDiff=(ΔT/60)tresholdNumeratorg​​

thresholdNumerator is gas dependent. The higher the current gas price the higher the enumerator.

If the product of the multiplication of IPOR changes since the last publication and the number of minutes since the publication took place equals 5, then the publication is triggered.

**For example:** if we expect publication after 5 minutes since the last update, we expect the IPOR to jump by 1% in that time. However, if we look at a longer period, a much smaller move is sufficient to trigger a publication. One basis point change in IPOR requires 8 hours and 20 minutes of time to trigger an update.

### [hashtag](https://docs.ipor.io/ipor-derivatives/interest-rate-derivatives/ipor-publication\#undefined)

[PreviousIndex Calculationchevron-left](https://docs.ipor.io/ipor-derivatives/interest-rate-derivatives/index-calculation) [NextIBTchevron-right](https://docs.ipor.io/ipor-derivatives/interest-rate-derivatives/ibt)

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject