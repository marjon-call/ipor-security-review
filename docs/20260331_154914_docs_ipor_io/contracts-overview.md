---
source: https://docs.ipor.io/ipor-derivatives/developers-docs/deployed-contracts/contracts-overview
crawled_at: 2026-03-31T15:49:14.131712
---

The list below does not cover all the implementation contracts. If you want to see the full list of deployed contracts, check the [IPOR Addresses File on GitHubarrow-up-right](https://github.com/IPOR-Labs/ipor-abi/blob/main/mainnet/mainnet-ethereum/addresses.json).

In the list below, contracts marked as " **upgradeable**" can be updated by the IPOR Protocol team. That means the logic of those contracts can be modified as they are running. The reason for upgradability is adding new functionality and, if necessary, bug fixing.

Each modification is done via a timelock contract and multi-sig contract. For the detailed list of governing accounts and multisigs, refer to the Governing Multisig Wallets. If the contract is not marked as "upgradable," it indicates that this contract is immutable and can not be changed.

### [hashtag](https://docs.ipor.io/ipor-derivatives/developers-docs/deployed-contracts/contracts-overview\#ipor-protocol-router)    IPOR Protocol Router

Name

Address

Links

Upgradable

IPOR Protocol Router

0x16d104009964e694761C0bf09d7Be49B7E3C26fd

[Etherscanarrow-up-right](https://etherscan.io/address/0x16d104009964e694761C0bf09d7Be49B7E3C26fd) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/router/IporProtocolRouter.sol)

check

### [hashtag](https://docs.ipor.io/ipor-derivatives/developers-docs/deployed-contracts/contracts-overview\#ipor-oracle)    IPOR Oracle

Name

Address

Links

Upgradable

IPOR Oracle

0x421C69EAa54646294Db30026aeE80D01988a6876

[Etherscanarrow-up-right](https://etherscan.io/address/0x421C69EAa54646294Db30026aeE80D01988a6876) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/oracles/IporOracle.sol)

check

Oracle

Publisher

0xA735b8993778A10dE2382F57A8282738497dD508

[Etherscanarrow-up-right](https://etherscan.io/address/0xA735b8993778A10dE2382F57A8282738497dD508) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/oracles/OraclePublisher.sol)

check

IPOR Algorithm

0x9D4BD8CB9DA419A9cA1343A5340eD4Ce07E85140

[Etherscanarrow-up-right](https://etherscan.io/address/0x9D4BD8CB9DA419A9cA1343A5340eD4Ce07E85140) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-algorithm-facade/blob/main/contracts/algorithm/IporWeighted.sol)

check

### [hashtag](https://docs.ipor.io/ipor-derivatives/developers-docs/deployed-contracts/contracts-overview\#amm)    AMM

Name

Address

Links

Upgradable

AMM Swaps Lens

0x41e34756a7772A4ca1115AFbE2e2aFbd1B0172CF

[Etherscanarrow-up-right](https://etherscan.io/address/0x41e34756a7772A4ca1115AFbE2e2aFbd1B0172CF) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/amm/AmmSwapsLens.sol)

AMM Open Swap Service

0x78034b17f80c6209400B26AB7B217C31F87AE119

[Etherscanarrow-up-right](https://etherscan.io/address/0x78034b17f80c6209400B26AB7B217C31F87AE119) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/amm/AmmOpenSwapService.sol)

AMM Close Swap Service

0x6650DE6837839DFCb05D188C50b927b008825ee3

[Etherscanarrow-up-right](https://etherscan.io/address/0x6650DE6837839DFCb05D188C50b927b008825ee3) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/amm/AmmCloseSwapService.sol)

AMM Pools Lens

0xb653ED2bBd28DF9dde734FBe85f9312151940D01

[Etherscanarrow-up-right](https://etherscan.io/address/0xb653ED2bBd28DF9dde734FBe85f9312151940D01) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/amm/AmmPoolsLens.sol)

AMM Pools Lens ETH

0x8bEa65298C3E1A6CBB961a44b720D0216028bE1e

[Etherscanarrow-up-right](https://etherscan.io/address/0x8bEa65298C3E1A6CBB961a44b720D0216028bE1e) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/amm-eth/AmmPoolsLensEth.sol)

AMM Pools Lens WeEth

0xB0d64c0375201911E09B0f8c4D38c5A286E165a6

[Etherscanarrow-up-right](https://etherscan.io/address/0xB0d64c0375201911E09B0f8c4D38c5A286E165a6) \| [Github arrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/amm-weEth/AmmPoolsLensWeEth.sol)

AMM Pools Service

0x9bcde34F504A1a9BC3496Ba9f1AEA4c5FC400517

[Etherscanarrow-up-right](https://etherscan.io/address/0x9bcde34F504A1a9BC3496Ba9f1AEA4c5FC400517) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/amm/AmmPoolsService.sol)

AMM Pools ServiceWeEth

0x7b071c5A3b43B2D6624df1A649Fe78EAD2E475AC

[Etherscan \| arrow-up-right](https://etherscan.io/address/0x7b071c5A3b43B2D6624df1A649Fe78EAD2E475AC) [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/amm-weEth/AmmPoolsServiceWeEth.sol)

AMM Pools Service ETH

0xA30845738443Aa2dd6bd0783A47B0AF8C01A9BED

[Etherscanarrow-up-right](https://etherscan.io/address/0xA30845738443Aa2dd6bd0783A47B0AF8C01A9BED) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/amm-eth/AmmPoolsServiceEth.sol)

AMM Storage DAI

0xb99f2a02c0851efdD417bd6935d2eFcd23c56e61

[Etherscanarrow-up-right](https://etherscan.io/address/0xb99f2a02c0851efdD417bd6935d2eFcd23c56e61) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/amm/AmmStorage.sol)

check

AMM Storage USDC

0xB3d1c1aB4D30800162da40eb18B3024154924ba5

[Etherscanarrow-up-right](https://etherscan.io/address/0xB3d1c1aB4D30800162da40eb18B3024154924ba5) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/amm/AmmStorage.sol)

check

AMM Storage USDT

0x364f116352EB95033D73822bA81257B8c1f5B1CE

[Etherscanarrow-up-right](https://etherscan.io/address/0x364f116352EB95033D73822bA81257B8c1f5B1CE) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/amm/AmmStorage.sol)

check

AMM Storage ETH

0x08a8Ec037DF2e54194B397cd7c761631440197c6

[Etherscanarrow-up-right](https://etherscan.io/address/0x08a8Ec037DF2e54194B397cd7c761631440197c6) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/amm/AmmStorage.sol)

check

AMM Storage WeEth

0x77Fe3a8E8d1d73Df54Ca07674Bf1bD6C5841e3b5

[Etherscanarrow-up-right](https://etherscan.io/address/0x77Fe3a8E8d1d73Df54Ca07674Bf1bD6C5841e3b5) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/amm/AmmStorage.sol)

check

AMM Treasury DAI

0xEd7d74AA7eB1f12F83dA36DFaC1de2257b4e7523

[Etherscanarrow-up-right](https://etherscan.io/address/0xEd7d74AA7eB1f12F83dA36DFaC1de2257b4e7523) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/amm/AmmTreasury.sol)

check

AMM Treasury ETH

0x63395EDAF74a80aa1155dB7Cd9BBA976a88DeE4E

[Etherscanarrow-up-right](https://etherscan.io/address/0x63395EDAF74a80aa1155dB7Cd9BBA976a88DeE4E) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/amm-eth/AmmTreasuryEth.sol)

check

AMM Treasury USDC

0x137000352B4ed784e8fa8815d225c713AB2e7Dc9

[Etherscanarrow-up-right](https://etherscan.io/address/0x137000352B4ed784e8fa8815d225c713AB2e7Dc9) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/amm/AmmTreasury.sol)

check

AMM Treasury USDT

0x28BC58e600eF718B9E97d294098abecb8c96b687

[Etherscanarrow-up-right](https://etherscan.io/address/0x28BC58e600eF718B9E97d294098abecb8c96b687) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/amm/AmmTreasury.sol)

check

AMM Treasury WeETH

0xcC2fF2D38666723ea56c122097F6215B90d74196

[Etherscanarrow-up-right](https://etherscan.io/address/0xcC2fF2D38666723ea56c122097F6215B90d74196) \| [ubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/amm/AmmTreasury.sol)

check

AMM Governance Service

0x8Ec9AEF0241A19Ffb278b3963d0EaaE7De52158d

[Etherscanarrow-up-right](https://etherscan.io/address/0x8Ec9AEF0241A19Ffb278b3963d0EaaE7De52158d) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/amm/AmmGovernanceService.sol)

### [hashtag](https://docs.ipor.io/ipor-derivatives/developers-docs/deployed-contracts/contracts-overview\#spread)    Spread

Name

Address

Links

Upgradable

Spread Router

0xAc1C86CEacf03d5AFC8b08A22fc38Ec7c72338ed

[Etherscanarrow-up-right](https://etherscan.io/address/0xAc1C86CEacf03d5AFC8b08A22fc38Ec7c72338ed) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/amm/spread/SpreadRouter.sol)

check

Spread
28 Days

0xb8d531ea16CAF1CF7B7cBC333E8963dB59E8dAD5

[Etherscanarrow-up-right](https://etherscan.io/address/0xb8d531ea16CAF1CF7B7cBC333E8963dB59E8dAD5) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/amm/spread/Spread28Days.sol)

Spread
60 Days

0x36618cE1615305f3b99eeB9dF8d4272E729A81aB

[Etherscanarrow-up-right](https://etherscan.io/address/0x36618cE1615305f3b99eeB9dF8d4272E729A81aB) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/amm/spread/Spread60Days.sol)

Spread
90 Days

0x22C1CF8FCDE74A373791863953B8C9aB417795D5

[Etherscanarrow-up-right](https://etherscan.io/address/0x22C1CF8FCDE74A373791863953B8C9aB417795D5) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/amm/spread/Spread90Days.sol)

Spread Close Swap Service

0x948548414A364C7D6f379ED73aeDDb3C795Dcacd

[Etherscanarrow-up-right](https://etherscan.io/address/0x948548414A364C7D6f379ED73aeDDb3C795Dcacd) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/amm/spread/SpreadCloseSwapService.sol)

Spread Storage Lens

0xB50c618d63806Ec1594547ECDB3E97737d6C12C6

[Etherscanarrow-up-right](https://etherscan.io/address/0xB50c618d63806Ec1594547ECDB3E97737d6C12C6) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/amm/spread/SpreadStorageLens.sol)

### [hashtag](https://docs.ipor.io/ipor-derivatives/developers-docs/deployed-contracts/contracts-overview\#liquidity-mining)    Liquidity mining

Name

Address

Links

Upgradable

Liquidity Mining

0xCC3Fc4C9Ba7f8b8aA433Bc586D390A70560FF366

[Etherscanarrow-up-right](https://etherscan.io/address/0xCC3Fc4C9Ba7f8b8aA433Bc586D390A70560FF366) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-power-tokens/blob/main/contracts/mining/LiquidityMining.sol)

check

Liquidity Mining Lens

0x769d54D25DD9da2159Fa690e67B27484eeB39e98

[Etherscanarrow-up-right](https://etherscan.io/address/0x769d54D25DD9da2159Fa690e67B27484eeB39e98) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-power-tokens/blob/main/contracts/lens/LiquidityMiningLens.sol)

Power Token

0xD72915B95c37ae1B16B926f85ad61ccA6395409F

[Etherscanarrow-up-right](https://etherscan.io/address/0xD72915B95c37ae1B16B926f85ad61ccA6395409F) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-power-tokens/blob/main/contracts/tokens/PowerToken.sol)

check

Power Token Lens

0x5a4fc8F98CA356B7E957d18c155bc62E32D21EC3

[Etherscanarrow-up-right](https://etherscan.io/address/0x5a4fc8F98CA356B7E957d18c155bc62E32D21EC3) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-power-tokens/blob/main/contracts/lens/PowerTokenLens.sol)

Stake Service

0xf8302787582Fb769FD30107E4d877695f0DEaFEa

[Etherscanarrow-up-right](https://etherscan.io/address/0xf8302787582Fb769FD30107E4d877695f0DEaFEa) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-power-tokens/blob/main/contracts/services/StakeService.sol)

check

FlowsService

0xD3486D81D52B52125B9fb1AE9d674645ECe665Ac

[Etherscanarrow-up-right](https://etherscan.io/address/0xD3486D81D52B52125B9fb1AE9d674645ECe665Ac) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-power-tokens/blob/main/contracts/services/FlowsService.sol)

### [hashtag](https://docs.ipor.io/ipor-derivatives/developers-docs/deployed-contracts/contracts-overview\#asset-management)    Asset management

Name

Address

Links

Upgradable

Asset Management Lens

0xB8dbDecBaF552e765619B2677f724a8415192389

[Etherscanarrow-up-right](https://etherscan.io/address/0xB8dbDecBaF552e765619B2677f724a8415192389) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/amm/AssetManagementLens.sol)

Asset Management DAI

0xA6aC8B6AF789319A1Db994E25760Eb86F796e2B0

[Etherscanarrow-up-right](https://etherscan.io/address/0xA6aC8B6AF789319A1Db994E25760Eb86F796e2B0) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/vault/AssetManagementDai.sol)

check

Asset Management USDC

0x7aa7b0B738C2570C2f9F892cB7cA5bB89b9BF260

[Etherscanarrow-up-right](https://etherscan.io/address/0x7aa7b0B738C2570C2f9F892cB7cA5bB89b9BF260) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/vault/AssetManagementUsdc.sol)

check

Asset Management USDT

0x8e679C1d67Af0CD4b314896856f09ece9E64D6B5

[Etherscanarrow-up-right](https://etherscan.io/address/0x8e679C1d67Af0CD4b314896856f09ece9E64D6B5) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/vault/AssetManagementUsdt.sol)

check

Strategy AAVE DAI

0x526d0047725D48BBc6e24C7B82A3e47C1AF1f62f

[Etherscanarrow-up-right](https://etherscan.io/address/0x526d0047725D48BBc6e24C7B82A3e47C1AF1f62f) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/vault/strategies/StrategyAave.sol)

check

Strategy AAVE USDC

0x77fCaE921e3df22810c5a1aC1D33f2586BbA028f

[Etherscanarrow-up-right](https://etherscan.io/address/0x77fCaE921e3df22810c5a1aC1D33f2586BbA028f) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/vault/strategies/StrategyAave.sol)

check

Strategy AAVE USDT

0x58703DA5295794ed4E82323fcce7371272c5127D

[Etherscanarrow-up-right](https://etherscan.io/address/0x58703DA5295794ed4E82323fcce7371272c5127D) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/vault/strategies/StrategyAave.sol)

check

Strategy Compound DAI

0x87CEF19aCa214d12082E201e6130432Df39fc774

[Etherscanarrow-up-right](https://etherscan.io/address/0x87CEF19aCa214d12082E201e6130432Df39fc774) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/vault/strategies/StrategyCompound.sol)

check

Strategy Compound USDC

0xe5257cf3Bd0eFD397227981fe7bbd55c7582f526

[Etherscanarrow-up-right](https://etherscan.io/address/0xe5257cf3Bd0eFD397227981fe7bbd55c7582f526) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/vault/strategies/StrategyCompound.sol)

check

Strategy Compound USDT

0xE4cD9AA68Be5b5276573E24FA7A0007da29aB5B1

[Etherscanarrow-up-right](https://etherscan.io/address/0xE4cD9AA68Be5b5276573E24FA7A0007da29aB5B1) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/vault/strategies/StrategyCompound.sol)

check

Strategy DSR DAI

0xc26be51E50a358eC6d366147d78Ab94E9597239C

[Etherscanarrow-up-right](https://etherscan.io/address/0xc26be51E50a358eC6d366147d78Ab94E9597239C) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/vault/strategies/StrategyDsrDai.sol)

check

### [hashtag](https://docs.ipor.io/ipor-derivatives/developers-docs/deployed-contracts/contracts-overview\#tokens)    Tokens

Name

Address

Links

Upgradable

IPOR Token

0x1e4746dC744503b53b4A082cB3607B169a289090

[Etherscanarrow-up-right](https://etherscan.io/address/0x1e4746dC744503b53b4A082cB3607B169a289090) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/tokens/IporToken.sol)

ipDAI

0x8537b194BFf354c4738E9F3C81d67E3371DaDAf8

[Etherscanarrow-up-right](https://etherscan.io/address/0x8537b194BFf354c4738E9F3C81d67E3371DaDAf8) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/tokens/IpToken.sol)

ipUSDC

0x7c0e72f431FD69560D951e4C04A4de3657621a88

[Etherscanarrow-up-right](https://etherscan.io/address/0x7c0e72f431FD69560D951e4C04A4de3657621a88) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/tokens/IpToken.sol)

ipUSDT

0x9Bd2177027edEE300DC9F1fb88F24DB6e5e1edC6

[Etherscanarrow-up-right](https://etherscan.io/address/0x9Bd2177027edEE300DC9F1fb88F24DB6e5e1edC6) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/tokens/IpToken.sol)

ipstETH

0xc40431b6C510AeB45Fbb5e21E40D49F12b0c1F0c

[Etherscanarrow-up-right](https://etherscan.io/address/0xc40431b6C510AeB45Fbb5e21E40D49F12b0c1F0c) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/tokens/IpToken.sol)

ipweETH

0xaC5B04988BC71bEE96f8D93040777Db3ef166125

[Etherscanarrow-up-right](https://etherscan.io/address/0xaC5B04988BC71bEE96f8D93040777Db3ef166125) \| [Githubarrow-up-right](https://github.com/IPOR-Labs/ipor-protocol/blob/main/contracts/tokens/IpToken.sol)

### [hashtag](https://docs.ipor.io/ipor-derivatives/developers-docs/deployed-contracts/contracts-overview\#undefined)

[PreviousDeployed Contractschevron-left](https://docs.ipor.io/ipor-derivatives/developers-docs/deployed-contracts) [NextArbitrumchevron-right](https://docs.ipor.io/ipor-derivatives/developers-docs/deployed-contracts/arbitrum)

Last updated 4 months ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject