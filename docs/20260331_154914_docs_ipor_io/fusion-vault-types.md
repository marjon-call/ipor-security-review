---
source: https://docs.ipor.io/fusion-for-liquidity-providers/fusion-vault-types
crawled_at: 2026-03-31T15:49:14.126104
---

The Fusion infrastructure supports a broad range of automated, semi-automated, and manual strategies.

chevron-rightAutomated Lending Optimizer [hashtag](https://docs.ipor.io/fusion-for-liquidity-providers/fusion-vault-types#automated-lending-optimizer)

This type of fusion vault monitors market conditions and executes precise rebalances to distribute vault-deposited funds among connected markets.

### [hashtag](https://docs.ipor.io/fusion-for-liquidity-providers/fusion-vault-types\#who-is-it-for)    Who is it for?

DeFi participants seeking to maximize yields without the hassle of manually shifting funds between protocols can benefit from automated lending optimizers.

A good example of this type of strategy is the IPOR USDC Prime vault. This Lending Optimizer integrates with multiple lending markets, including several Morpho pools, as well as Fluid, Euler, Compound, and Gearbox. It continuously tracks APYs across these platforms and simulates potential yield improvements by reallocating capital across configurations. Deployed on the Ethereum mainnet, the vault also accounts for fund transfer costs, such as gas fees, to ensure truly net-positive optimization.

![](https://docs.ipor.io/~gitbook/image?url=https%3A%2F%2F3230227844-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252FtCmHUPokv1qQ5OTCbUd2%252Fuploads%252FH94l3O8aBr9uoQbeigT5%252Fimage.png%3Falt%3Dmedia%26token%3Debbb7ef1-ddda-4469-8f1e-cf4b11f15cc9&width=768&dpr=3&quality=100&sign=54bb6512&sv=2)

chevron-rightAutomated Leveraged Looping [hashtag](https://docs.ipor.io/fusion-for-liquidity-providers/fusion-vault-types#automated-leveraged-looping)

Vault-deposited liquidity is automatically leveraged up or down based on market conditions, aiming to optimize yield and manage risk.

### [hashtag](https://docs.ipor.io/fusion-for-liquidity-providers/fusion-vault-types\#who-is-it-for-1)    Who is it for?

Yield or token farmers who want to automate their looping strategies. Manual leveraged looping is highly time-consuming and risky.

Reservoir's srUSD Looping vault is a good example here. A TVL of $9m is automatically leveraged to $100m, boosting 7D APY to 13.65%.

![](https://docs.ipor.io/~gitbook/image?url=https%3A%2F%2F3230227844-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252FtCmHUPokv1qQ5OTCbUd2%252Fuploads%252FIsyCcYzRGd0yfX2m8TBh%252Fimage.png%3Falt%3Dmedia%26token%3Dda0b6f6c-661d-4d7c-b051-f415b68b9119&width=768&dpr=3&quality=100&sign=e4bb9fc8&sv=2)

chevron-rightAutomated Yield Optimizer [hashtag](https://docs.ipor.io/fusion-for-liquidity-providers/fusion-vault-types#automated-yield-optimizer)

This strategy optimizes asset allocation across connected markets within a single ecosystem.

### [hashtag](https://docs.ipor.io/fusion-for-liquidity-providers/fusion-vault-types\#who-is-it-for-2)    Who is it for?

The Yield Optimization strategy is similar to the Lending Optimization one. It serves DeFi participants who want to remain within a specific yield ecosystem but don’t want to manually chase the best opportunities.

A good example here are Harvest Finance's Autopilots. The [WETH Autopilot on Basearrow-up-right](https://app.ipor.io/fusion/base/0x7872893e528fe2c0829e405960db5b742112aa97) is connected to 16 Harvest markets and automatically distributes Fusion-deposited funds to maximize yield.

![](https://docs.ipor.io/~gitbook/image?url=https%3A%2F%2F3230227844-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252FtCmHUPokv1qQ5OTCbUd2%252Fuploads%252FyGKdjC0B3xTjzMGhomX4%252Fimage.png%3Falt%3Dmedia%26token%3D6bddd2c2-22e5-4acb-8a68-dab93df92b3e&width=768&dpr=3&quality=100&sign=6d3c6979&sv=2)

The vault can rebalance multiple times daily to optimize yield, in the example vault more than 70 times/day.

![](https://docs.ipor.io/~gitbook/image?url=https%3A%2F%2F3230227844-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252FtCmHUPokv1qQ5OTCbUd2%252Fuploads%252F4d7MQLIJ7k6VHUwYtkYa%252Fimage.png%3Falt%3Dmedia%26token%3D457ae5da-e8f2-47fa-b30c-0672d16c0b7c&width=768&dpr=3&quality=100&sign=d338282a&sv=2)

chevron-rightBond ETF [hashtag](https://docs.ipor.io/fusion-for-liquidity-providers/fusion-vault-types#bond-etf)

The strategy provides diversified exposure to Principal Tokens (PTs) across multiple stablecoins and maturities within the Pendle ecosystem.

### [hashtag](https://docs.ipor.io/fusion-for-liquidity-providers/fusion-vault-types\#who-is-it-for-3)    Who is it for?

Anyone looking for fixed-rate APRs without the hassle of rolling maturities. TAU Labs' [TAU Yield Bond ETFarrow-up-right](https://app.ipor.io/fusion/ethereum/0x43a32d4f6c582f281c52393f8f9e5ace1d4a1e68) is a good example here. It automatically distributes Fusion-vault-deposited funds across multiple PT tokens and USDC to maximize yield. The strategy rolls over PT token maturities without requiring user intervention.

![](https://docs.ipor.io/~gitbook/image?url=https%3A%2F%2F3230227844-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252FtCmHUPokv1qQ5OTCbUd2%252Fuploads%252FNtJZkUgW7fZYGyCIbQlr%252Fimage.png%3Falt%3Dmedia%26token%3Db4ccb7b0-9e67-4367-9084-a3a57dfe7d36&width=768&dpr=3&quality=100&sign=a28c85ce&sv=2)

chevron-rightDEX LP [hashtag](https://docs.ipor.io/fusion-for-liquidity-providers/fusion-vault-types#dex-lp)

The strategy provides diversified exposure to Principal Tokens across multiple stablecoins and maturities within the Pendle ecosystem.

### [hashtag](https://docs.ipor.io/fusion-for-liquidity-providers/fusion-vault-types\#who-is-it-for-4)    Who is it for?

Liquidity providers seeking DEX-generated yield without frequent transfers of concentrated liquidity.

An example of the DEX LP strategy is [Clearstar's Singularity Vaultarrow-up-right](https://app.ipor.io/fusion/arbitrum/0xcafc0a559a9bf2fc77a7ecfaf04bd929a7d9c5cf). It optimizes capital deployment in Ramses liquidity pools, focusing on fee-based APR and $RAM rewards by tightly pegged liquidity.

![](https://docs.ipor.io/~gitbook/image?url=https%3A%2F%2F3230227844-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252FtCmHUPokv1qQ5OTCbUd2%252Fuploads%252FZmN3Dzd4weYef5E7gIBe%252Fimage.png%3Falt%3Dmedia%26token%3D685fd163-42a8-4e8e-8850-ba0e017b79cc&width=768&dpr=3&quality=100&sign=d1641f19&sv=2)

[PreviousAdvantageschevron-left](https://docs.ipor.io/fusion-for-liquidity-providers/advantages) [NextSecurity Featureschevron-right](https://docs.ipor.io/fusion-for-liquidity-providers/security-features)

Last updated 3 months ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject