---
source: https://docs.ipor.io/ipor-derivatives/automated-market-maker/ipor-swaps/hedging-example-with-morpho-protocol
crawled_at: 2026-03-31T15:49:14.130349
---

[Morphoarrow-up-right](https://www.morpho.xyz/) is a lending protocol that allows borrowers and lenders to optimize their rates on AAVE and Compound. In other words, when matched, borrowers and lenders can meet halfway between the borrow and lend rates on the base protocol and match at a de-facto mid-market rate. Therefore IPOR Interest Rate Swaps, will tend to be a close hedge when using Morpho to deposit or borrow money from either AAVE or Compound.

For this example we will use a borrow on Morpho, and a Pay Fixed swap on IPOR. The effective result will be a borrow rate which is fixed (or stable). In the case that the rate rises on Morpho, and therefore the cost, the derivative will be profitable and the winnings from the derivative would be able to pay the extra cost of credit. In the case the rate falls, the debt cost would be less but the derivative would be losing. In the end by using this strategy a user would be able to maintain an approximation of a fixed rate borrow with minimal basis risk.

In order to borrow stablecoins from AAVE or Compound via Morpho and hedge the interest rate with IPOR effectively fixing the rate, you would need to:

### [hashtag](https://docs.ipor.io/ipor-derivatives/automated-market-maker/ipor-swaps/hedging-example-with-morpho-protocol\#on-morpho)    On Morpho

1. Go to Morpho's app and select the platform from which you want to borrow



1. Morpho-compound [https://compound.morpho.xyz/?network=mainnetarrow-up-right](https://compound.morpho.xyz/?network=mainnet)

2. Morpho-aave [https://aave.morpho.xyz/?network=mainnetarrow-up-right](https://aave.morpho.xyz/?network=mainnet)


2. Provide collateral (you will be able to borrow against it)



1. select supported collateral

2. make a transfer via Morpho


![](https://docs.ipor.io/~gitbook/image?url=https%3A%2F%2Fcontent.gitbook.com%2Fcontent%2FOtovJE7zoKEcRr7kInUn%2Fblobs%2FqZCSrCGw3L0Vp9MpSNic%2FMorpho-provide%2520Liquidity.png&width=768&dpr=3&quality=100&sign=63f59a2f&sv=2)

3. Head to "Borrow market" and borrow one of the supported IPOR stablecoins: USDT, USDC, or DAI. The amount you have borrowed should match " **notional**" amount on IPOR.


![](https://docs.ipor.io/~gitbook/image?url=https%3A%2F%2Fcontent.gitbook.com%2Fcontent%2FOtovJE7zoKEcRr7kInUn%2Fblobs%2FnmttQZrPdzZ590rhemrD%2FMorpho-borrow.png&width=768&dpr=3&quality=100&sign=a118414&sv=2)

### [hashtag](https://docs.ipor.io/ipor-derivatives/automated-market-maker/ipor-swaps/hedging-example-with-morpho-protocol\#on-ipor)    On IPOR

1. Head to IPOR swaps and select the same stable coin you have borrowed on Morpho

2. Click on "Open swap" for currency you have borrowed

3. Choose Pay Fixed - Receive Floating (this type of swap is used to hedge borrow positions)

4. Set your preferred leverage

5. Set **notional** to be the same as the amount you have borrowed

6. Open swap. Remember that the Maturity of a swap is 28 days. Your hedge is good for this long. If you close your borrow position before the 28 days maturity of your swap, you can also close the swap on the IPOR Protocol.


![](https://docs.ipor.io/~gitbook/image?url=https%3A%2F%2Fcontent.gitbook.com%2Fcontent%2FOtovJE7zoKEcRr7kInUn%2Fblobs%2F4jgNrmLAMl57SF41wdN2%2FIPOR-OPEN%2520SWAP.png&width=768&dpr=3&quality=100&sign=3653c421&sv=2)

[PreviousIPOR Swapschevron-left](https://docs.ipor.io/ipor-derivatives/automated-market-maker/ipor-swaps) [NextSpreadchevron-right](https://docs.ipor.io/ipor-derivatives/automated-market-maker/spread)

Last updated 4 months ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject