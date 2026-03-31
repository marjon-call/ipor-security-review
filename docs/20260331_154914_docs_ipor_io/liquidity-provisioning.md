---
source: https://docs.ipor.io/ipor-derivatives/automated-market-maker/liquidity-provisioning
crawled_at: 2026-03-31T15:49:14.129715
---

### [hashtag](https://docs.ipor.io/ipor-derivatives/automated-market-maker/liquidity-provisioning\#role-of-liquidity-providers)    Role of Liquidity Providers

Liquidity Providers (LPs) play a central role in providing capital used to underwrite derivatives. You can think of the liquidity pool as a passive market maker who is always available to be a counterpart in a trade. The IPOR protocol reserves capital from liquidity providers (maker) as counterparty collateral for a derivative on the opposite side of the trader (or taker). When the derivative is profitable for the trader, the funds from the liquidity pool are used to cover the payoff to the taker of the swap.

### [hashtag](https://docs.ipor.io/ipor-derivatives/automated-market-maker/liquidity-provisioning\#collateral-factor)    Collateral Factor

At its inception, the IPOR protocol will be fully collateralized. In other words, the Liquidity Pools will match the collateral from traders at least 1:1. The ratio between the aggregate collateral posted by the traders and the liquidity in the liquidity pool we call the collateral factor.

collateralFactor=∑inderivativeCollateral∑liquiditycollateralFactor = \\frac{\\sum\_{i}^{n} derivativeCollateral}{\\sum liquidity}collateralFactor=∑liquidity∑in​derivativeCollateral​

There are two thresholds when it comes to utilization:

- 80% - up to 80% collateralisation, the protocol will be issuing derivatives. Beyond 80%, no new derivatives can be issued.

- 100% - At 100% collateralisation, the protocol will not permit withdrawing of liquidity by LPs


When the collateral factor is between 80 and 100%, no new derivatives can be opened, and liquidity can be withdrawn. This way, the protocol can ensure that liquidity providers can withdraw all their funds, including those used to underwrite derivatives, without interrupting already opened contracts.

Many parts of the IPOR protocol are meant to be configurable by the future IPOR DAO, such as the risk parameters of the derivative instruments. As utilization represents a form of risk, the protocol will launch conservatively. In the future, DAO participants may choose to change the collateral requirements depending on the performance of the AMM over time.

Collateral Factor is used to set limits on how many derivatives the IPOR protocol can underwrite. Current limits can be found in the Parameters section of this documentation.

### [hashtag](https://docs.ipor.io/ipor-derivatives/automated-market-maker/liquidity-provisioning\#liquidity-tokens)    Liquidity Tokens

When an LP supplies funds to the pool, they receive a liquidity token in exchange for their stablecoin. Each currency has its own specific liquidity token such as:

- ipUSDC

- ipUSDT

- ipDAI

- ipXYZ (Future Tokens)


The number of liquidity tokens issued to the user depends on the exchange rate between stable and liquidity token. This exchange rate is calculated in the following way:

exchangeRate=liquidityPoolHoldingsqtyOfTokensIssuedexchangeRate = \\frac{liquidityPoolHoldings}{qtyOfTokensIssued}exchangeRate=qtyOfTokensIssuedliquidityPoolHoldings​

As the holdings of the liquidity pool change over time, the exchange rate dynamically adjusts. Holdings may change for several reasons, such as:

1\. Deposits by LPs

2\. Withdrawals by LPs

3\. [Revenue streams](https://docs.ipor.io/ipor-derivatives/automated-market-maker/liquidity-provisioning#revenue-streams) described in the section below

The rate is constantly changing based on the market activity to reflect the proportional value of the liquidity tokens held by an LP.

### [hashtag](https://docs.ipor.io/ipor-derivatives/automated-market-maker/liquidity-provisioning\#revenue-streams)    Revenue Streams

Liquidity pools have a few different ways in which revenue is generated and therefore affects the exchange rate of the ipTokens:

- Fees charged when opening derivatives

- Fees charged when withdrawing liquidity

- P&L from the trades (both realized and unrealized)

- Delegation of cash to the money markets through [Asset Management](https://docs.ipor.io/ipor-derivatives/automated-market-maker/asset-management#what-is-asset-management-in-ipor-protocol)


### [hashtag](https://docs.ipor.io/ipor-derivatives/automated-market-maker/liquidity-provisioning\#withdrawing-liquidity)    Withdrawing Liquidity

Liquidity tokens can be redeemed for the underlying stable at any point, given that the [utilization](https://docs.ipor.io/ipor-derivatives/automated-market-maker/liquidity-provisioning#utilization) allows that to happen. To prevent manipulation, a fee of 0.5% is charged on withdrawal. This fee is then redistributed to the remaining holders of ipTokens within the same pool.

### [hashtag](https://docs.ipor.io/ipor-derivatives/automated-market-maker/liquidity-provisioning\#risk)    Risk

As with any liquidity provision, supplying stables to IPOR is associated with certain degrees of risk. Outside of standard 3rd party risks related to potential exploits, there are also economic risks to consider.

Because the funds from liquidity providers are used to underwrite derivatives contracts, the net payout would be covered by the pool's funds if the traders make profitable trades. Spread and utilization thresholds are the measures implemented by the AMM to control the risk of LPs. The AMMs are not tuned for LPs to always be profitable; instead, they are designed to price for risk neutrality as much as possible. Refer to our [Spread](https://docs.ipor.io/ipor-derivatives/automated-market-maker/spread) calculation for more information.

[PreviousThe Automated Market Makerchevron-left](https://docs.ipor.io/ipor-derivatives/automated-market-maker/the-automated-market-maker) [NextIPOR Swapschevron-right](https://docs.ipor.io/ipor-derivatives/automated-market-maker/ipor-swaps)

Last updated 4 months ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject