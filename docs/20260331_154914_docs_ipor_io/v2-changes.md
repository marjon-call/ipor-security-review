---
source: https://docs.ipor.io/ipor-derivatives/developers-docs/v2-changes
crawled_at: 2026-03-31T15:49:14.132799
---

## [hashtag](https://docs.ipor.io/ipor-derivatives/developers-docs/v2-changes\#abi-v1-to-v2-update-change-log)    ABI V1 to V2 update change log

The below file contains a detailed log of the ABI changes that took place when upgrading from V1 to V2 [https://docs.google.com/spreadsheets/d/1ptFFkhtyYYs7KMueqUbQ3AJ8gRT8smFqumDvmRxzkPE/edit?usp=sharingarrow-up-right](https://docs.google.com/spreadsheets/d/1ptFFkhtyYYs7KMueqUbQ3AJ8gRT8smFqumDvmRxzkPE/edit?usp=sharing)

## [hashtag](https://docs.ipor.io/ipor-derivatives/developers-docs/v2-changes\#introduction-of-the-router)    Introduction of the router

One of the most fundamental changes in V2 compared to V1 is the introduction of a new smart contract architecture - Diamond Proxy. This structure changes the way communication is done between smart contracts, both internally and externally. In V1, each component was a somewhat independent agent with its interface and administration.

![](https://docs.ipor.io/~gitbook/image?url=https%3A%2F%2Fcontent.gitbook.com%2Fcontent%2FOtovJE7zoKEcRr7kInUn%2Fblobs%2FN8ri1wSDszDXLiydYAM8%2FWookash%2520Sketchpad%2520-%2520V1.jpg&width=768&dpr=3&quality=100&sign=72f116bb&sv=2)

V2 introduces a router: a contract that acts as an abstraction layer between IPOR smart contracts and 3rd party, either a front-end application or another smart contract.

![](https://docs.ipor.io/~gitbook/image?url=https%3A%2F%2Fcontent.gitbook.com%2Fcontent%2FOtovJE7zoKEcRr7kInUn%2Fblobs%2FIonh8Vesds4Jyym5pdkK%2FWookash%2520Sketchpad%2520-%2520V2.jpg&width=768&dpr=3&quality=100&sign=42bdaf41&sv=2)

Each external method within the IPOR protocol must be called on the router to be delegated via a delegateCall to the corresponding smart contract. This helps remove complexity from the interface, save gas, and enable functionalities such as gas-efficient batching. The state that the router keeps is limited to the administration:

- ownership

- pausing method -> see more information under the [V2 changes](https://docs.ipor.io/ipor-derivatives/developers-docs/v2-changes#risk-management-additional-information-necessary)


### [hashtag](https://docs.ipor.io/ipor-derivatives/developers-docs/v2-changes\#fever-approvals)    Fever Approvals

V2, thanks to overhauled architecture, requires approval only on the router level. Whereas before, each proxy contract required its approval, now only one approval suffices.

### [hashtag](https://docs.ipor.io/ipor-derivatives/developers-docs/v2-changes\#batch-executor)    Batch executor

- Method to chain the functions of the IPOR protocol.


### [hashtag](https://docs.ipor.io/ipor-derivatives/developers-docs/v2-changes\#executing-on-behalf-of-the-beneficiary)    Executing on behalf of the "beneficiary"

V2 introduces a way to execute many functions on behalf of another address. The following methods can be executed with `beneficiary` param:

- Opening swap: ex. `openSwapPayFixed28daysUsdt`. The beneficiary will be an owner of the swap

- Closing swap: ex. `closeSwapUsdc`. The beneficiary will receive the liquidation deposit.

- Provide liquidity: ex. `provideLiquidityUsdt`. Liquidity will be deposited with the beneficiary as an owner.

- Staking ipTokens: ex: `stakeLpTokensToLiquidityMining`. Each user can stake their own tokens to an account of the beneficiary. The beneficiary becomes the owner of staked tokens.

- Stake IPOR token: `stakeGovernanceTokenToPowerToken`.The beneficiary will become the owner of pwIPOR staked.

- Delegating pwIPOR to a pool can only be done on behalf of another user when combined with staking in one method: `stakeGovernanceTokenToPowerTokenAndDelegate`.


## [hashtag](https://docs.ipor.io/ipor-derivatives/developers-docs/v2-changes\#introduction-of-services-and-lenses)    Introduction of Services and Lenses

#### [hashtag](https://docs.ipor.io/ipor-derivatives/developers-docs/v2-changes\#services)    Services

Services are the contracts that change the state.

#### [hashtag](https://docs.ipor.io/ipor-derivatives/developers-docs/v2-changes\#lenses)    Lenses

In the chart depicting the V2 overview, the above lenses are marked in green serve. They are similar to views in MVC.

## [hashtag](https://docs.ipor.io/ipor-derivatives/developers-docs/v2-changes\#milton-greater-than-amm)    Milton -> AMM

AMM contract, formerly known as "Milton," has been divided into more manageable parts:

- Treasury (state; pause, unpause, admin) that holds balances of ERC20

- services with business logic


## [hashtag](https://docs.ipor.io/ipor-derivatives/developers-docs/v2-changes\#multiple-tenors)    Multiple tenors

V2 introduces multiple tenors of swaps that can be opened. Each tenor has its own individual function to open, i.e.:

Copy

```
openSwapPayFixed28daysUsdt
openSwapPayFixed60daysUsdt
openSwapPayFixed90daysUsdt
```

Tenor is the maximum time for which the derivative can stay open.

The reason for splitting methods this way is to be able to pause them individually. Refer to [V2 changes](https://docs.ipor.io/ipor-derivatives/developers-docs/v2-changes#risk-management)

## [hashtag](https://docs.ipor.io/ipor-derivatives/developers-docs/v2-changes\#unwinding)    Unwinding

V2 changes the logic for closing swaps. Instead of allowing exit at any moment, V2 requires the user to open a swap on the opposite leg for a matching duration. That action is completed via the internal logic of the smart contract.

Unless the swap is within 6 hours of maturity or its PLN is close to +/- 100%, the user can unwind. Otherwise, the swap can be closed as in V1.

Unwinding PNL is calculated until the swap's maturity and immediately settled.

![](https://docs.ipor.io/~gitbook/image?url=https%3A%2F%2Fcontent.gitbook.com%2Fcontent%2FOtovJE7zoKEcRr7kInUn%2Fblobs%2FqrpZpxB6iVeBIJVzipPT%2FUnwinding%2520desicion%2520tree.jpg&width=768&dpr=3&quality=100&sign=8d37f537&sv=2)

Read more: [https://blog.ipor.io/unwinding-swaps-540abbe974aarrow-up-right](https://blog.ipor.io/unwinding-swaps-540abbe974a)

## [hashtag](https://docs.ipor.io/ipor-derivatives/developers-docs/v2-changes\#removed-income-fee)    Removed income fee

V1 had a functionality to charge fees on profits of closed swaps. This has been removed in V2.

## [hashtag](https://docs.ipor.io/ipor-derivatives/developers-docs/v2-changes\#liquidity-mining)    Liquidity mining

#### [hashtag](https://docs.ipor.io/ipor-derivatives/developers-docs/v2-changes\#claiming-rewards-from-all-pools-at-the-same-time)    Claiming rewards from all pools at the same time

V2 Introduces a function to claim from all the pools simultaneously. Thanks to the router-based architecture of diamond proxy, the claiming can be easily combined with re-delegation

## [hashtag](https://docs.ipor.io/ipor-derivatives/developers-docs/v2-changes\#risk-oracle-new)    Risk oracle - new

A new addition to the IPOR smart contracts is the risk oracle. It's dedicated to keeping track of parameters necessary to offer a fair rate when opening swaps. Service monitoring activity on the blockchain has a right to print to this oracle.

- maxNotionalPayFixed - the maximum amount of notional that AMM should be willing to underwrite on the pay-fixed leg. This param is stored per asset. Used in calculating maximum leverage

- maxNotionalReceiveFixed - the maximum amount of notional that AMM should be willing to underwrite on the receive-fixed leg. This param is stored per asset. Used in calculating maximum leverage

- maxCollateralRatioPayFixed - the maximum ratio between collateral put against pay-fixed swaps and the liquidity pool depth

- maxCollateralRatioReceiveFixed - the maximum ratio between collateral put against receive-fixed swaps and the liquidity pool depth

- maxCollateralRatio - max collateral on both legs combined

- demandSpreadFactor - parameter used to regulate the level of risk when calculating demand spread


## [hashtag](https://docs.ipor.io/ipor-derivatives/developers-docs/v2-changes\#ipor-oracle-simplified)    IPOR Oracle - simplified

The following changes have been made to the IPOR oracle along with the V2 release of the IPOR protocol.

1. Removed EMA

2. Removed EMVar

3. Removed auto-update

4. **Introduction of continuously compounded interest**


## [hashtag](https://docs.ipor.io/ipor-derivatives/developers-docs/v2-changes\#new-spread-model)    New spread model

V2 introduces a new method to calculate the spread using multiple components:

1. Base spread - the component of the spread that is calculated using risk analysis

2. Demand spread AMM will price the notional as it moves away from the balance (a situation in which PayFixed and RexeiveFixed takers are in equilibrium across multiple tenors).


Spread-related contracts share the same diamond proxy architecture as the rest of the protocol.

One notable change in V2 is that the spread contract keeps the state related to the notional underwritten across multiple tenors.

## [hashtag](https://docs.ipor.io/ipor-derivatives/developers-docs/v2-changes\#the-frontend-data-provider-is-removed)    The Frontend data provider is removed.

The frontend data provider was the middle layer contract, making it easier for the frontend to query main contracts. Since V2 is more straightforward to query data, no additional smart contracts are unnecessary.

## [hashtag](https://docs.ipor.io/ipor-derivatives/developers-docs/v2-changes\#risk-management-pausing)    Risk Management - pausing.

Pausing contracts, as a last line of defense, was reworked in V2. Instead of pausing separate contracts, V2 introduces "method pausing" via the router. In the new approach, Each pausable method can be paused individually or together with other methods by passing its signature to the pause function.

Guardian address can execute the pause function without the need for the timelock, effectively restricting a pre-defined collection of functions.

Unpausing requires the function to be called by the timelock controller.

Pausing contracts with the list of method signatures

## [hashtag](https://docs.ipor.io/ipor-derivatives/developers-docs/v2-changes\#abdkmathquad)    ABDKMathQuad

V2 uses ABDKMathQuad in the following places:

- Calculating continuously compounding interest rate

- user power-up in liquidity mining (logarithmic function)


[![Logo](https://docs.ipor.io/~gitbook/image?url=https%3A%2F%2Fgithub.com%2Ffluidicon.png&width=20&dpr=3&quality=100&sign=dabeabc8&sv=2)abdk-libraries-solidity/ABDKMathQuad.sol at master · abdk-consulting/abdk-libraries-solidityGitHubchevron-right](https://github.com/abdk-consulting/abdk-libraries-solidity/blob/master/ABDKMathQuad.sol)

## [hashtag](https://docs.ipor.io/ipor-derivatives/developers-docs/v2-changes\#errors)    ERRORS

Errors in V2 are revised. For the latest version

of error codes, refer to the github repositories:

[https://github.com/IPOR-Labs/ipor-protocol/contracts/libraries/errors/AmmErrors.solgithub.comchevron-right](https://github.com/IPOR-Labs/ipor-protocol/contracts/libraries/errors/AmmErrors.sol)

Error Codes In IPOR Core Protocol

[https://github.com/IPOR-Labs/ipor-power-tokens/contracts/libraries/errorsgithub.comchevron-right](https://github.com/IPOR-Labs/ipor-power-tokens/contracts/libraries/errors)

Error Codes In Power IPOR

[PreviousABIchevron-left](https://docs.ipor.io/ipor-derivatives/developers-docs/abi) [NextIPOR Oraclechevron-right](https://docs.ipor.io/ipor-derivatives/developers-docs/ipor-oracle)

Last updated 4 months ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject