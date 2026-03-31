---
source: https://docs.ipor.io/ipor-derivatives/automated-market-maker/risk-oracle
crawled_at: 2026-03-31T15:49:14.131279
---

To remain gas and capital-efficient, IPOR Protocol relies on several externally modeled constants:

- leverage cap

- collateral factor

- a dynamic offered rate cap

- base spread params


Those params are not saved to the chain, instead, they are compiled by the off-chain oracle service, signed, and provided via an S3 API. This solution allows to have the params always ready compiled regardless of the computational effort required to prepare them.

The most recent risk params can be found under this URL:

\-\-\----------------------

They are valid for 5 minutes from the moment they are published, and publication is done every 60 seconds.

Methods that require risk params to be passed are:

- opening swap

- unwinding swap

- getting offered rate


[PreviousMath behind the demand spreadchevron-left](https://docs.ipor.io/ipor-derivatives/automated-market-maker/spread/math-behind-the-demand-spread) [NextSOAPchevron-right](https://docs.ipor.io/ipor-derivatives/automated-market-maker/soap)

Last updated 4 months ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject