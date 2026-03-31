---
source: https://docs.ipor.io/build-on-fusion/developer-guide/configuring-pre-hooks
crawled_at: 2026-03-31T15:49:14.137082
---

Pre-hooks are very powerful feature of the Fusion Vaults. They allow an execution of an additional functions before invoking a primary action.

Because the pre-hooks are very powerful functionality their management should **always be done by user with a long timelock.** IPOR web app will be alerting liquidity providers about the use of unverified pre-hooks.

## [hashtag](https://docs.ipor.io/build-on-fusion/developer-guide/configuring-pre-hooks\#what-is-a-pre-hook)    What is a pre-hook

Fusion vault allows for an execution of a code when invoking restricted methods on the core vault. Pre-hooks are not available to methods on managers.

Pre-hooks are smart contracts with an access to the memory of the contract and authority to execute functions. They can be used for various applications such as:

- updating balance cache on markets

- raising exceptions (effectively pausing functions)

- triggering auto-withdrawals from complex strategies

- etc.


> Due to that power and flexibility it is important that the user allowed to modify the prehooks has timelock configured

To add pre-hook to the vault use `setPreHookImplementaions`

Copy

```
PlasmaVaultGovernance(PLASMA_VAULT)
    .setPreHookImplementations(selectors, preHooks, substrates);
```

where `selectors` are the signatures of restricted methods on the vault, pre-hooks are addresses of implementations and substrates are the params required by the pre-hooks.

Example implementation can be found in below test case: [https://github.com/IPOR-Labs/ipor-fusion/blob/main/test/pre\_hooks/UpdateBalancesIgnoreDustPreHookTest.t.solarrow-up-right](https://github.com/IPOR-Labs/ipor-fusion/blob/main/test/pre_hooks/UpdateBalancesIgnoreDustPreHookTest.t.sol) . It demonstrates the use of the pre-hook that rebalances the cache of the vault before deposit and withdrawal while ignoring balances with dust.

List of the deployed prehooks: [https://github.com/IPOR-Labs/ipor-abi?tab=readme-ov-file#prehooks-listarrow-up-right](https://github.com/IPOR-Labs/ipor-abi?tab=readme-ov-file#prehooks-list)

### [hashtag](https://docs.ipor.io/build-on-fusion/developer-guide/configuring-pre-hooks\#bundled-pre-hooks)    Bundled Pre-hooks

IPOR Fusion web-app comes with some bunled prehooks that bring some valuable functionalities to the vaults. This list may not be exhaustive as there are new components being developed but below you can find some pre-hooks available at the time of writing this documentation and use cases for them.

#### [hashtag](https://docs.ipor.io/build-on-fusion/developer-guide/configuring-pre-hooks\#function-pausing-pre-hook)    Function Pausing Pre-hook

Under the prehooks section of the administrative panel `/edit` you can find `Pause Functions` . You can use this interface to pause individual functions of the fusion vaults. Underneeth a special pre-hook is used that simply raises an exception. By attaching it before a restricted method you essentially render it unable to execute.

![](https://docs.ipor.io/~gitbook/image?url=https%3A%2F%2F1011095567-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252FoaErR6oxxmjeJRJYOuXH%252Fuploads%252FRvuiEQoFAMN5AsO2MSq8%252Ffunction%2520pausing.png%3Falt%3Dmedia%26token%3D84f7a4b3-b8fc-4224-9c6e-2b38df919608&width=768&dpr=3&quality=100&sign=6e369ccb&sv=2)

#### [hashtag](https://docs.ipor.io/build-on-fusion/developer-guide/configuring-pre-hooks\#auto-rebalance-pre-hook)    Auto Rebalance Pre-hook

Another prehook provided via the app.ipor.io interface is the auto rebalance prehook. Because rebalancing of the vault before deposit and withdrawals would cost additional gas, vaults for gas optimisation rely on cached balances that are refreshed each time the vault interacts with connected markets. You can force rebalancing before every deposit/withdraw action by using this pre-hook.

![](https://docs.ipor.io/~gitbook/image?url=https%3A%2F%2F1011095567-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252FoaErR6oxxmjeJRJYOuXH%252Fuploads%252FrlmUGgvOQIInnZaAIxlu%252Fauto-rebalance1.png%3Falt%3Dmedia%26token%3D3666c793-346e-4231-83ca-f53d6952b64e&width=768&dpr=3&quality=100&sign=d7e8d3d7&sv=2)

![](https://docs.ipor.io/~gitbook/image?url=https%3A%2F%2F1011095567-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252FoaErR6oxxmjeJRJYOuXH%252Fuploads%252F7bXw26EQf9gGtwKU7Pr1%252Fauto-rebalance2.png%3Falt%3Dmedia%26token%3D5a0c2dd3-c9dc-48be-8efd-fa399c9a7b2d&width=768&dpr=3&quality=100&sign=f454bd64&sv=2)

#### [hashtag](https://docs.ipor.io/build-on-fusion/developer-guide/configuring-pre-hooks\#exchange-rate-validator)    Exchange rate validator

Another example of what pre-hooks can be used for is validating of the changes in the exchange rate since the last rebalance. When this is enabled then pre-hook will keep track of the exchange rates and will block selected functions is the jump of the share exchange rate exeeds the defined threshold. This is useful in case you want to restrict access in the situaltions where vault is misconfigured or price oracles are experiencing issues.

![](https://docs.ipor.io/~gitbook/image?url=https%3A%2F%2F1011095567-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252FoaErR6oxxmjeJRJYOuXH%252Fuploads%252F4sM0fVGO07Hh2cmYfFDl%252Fexchange%2520rate%2520validator%25202.png%3Falt%3Dmedia%26token%3De91167a0-3762-4a89-84e0-54714d04134f&width=768&dpr=3&quality=100&sign=67c2e6e6&sv=2)

![](https://docs.ipor.io/~gitbook/image?url=https%3A%2F%2F1011095567-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252FoaErR6oxxmjeJRJYOuXH%252Fuploads%252FuIIikgj8mdvJvMUsVOLJ%252Fhttps---files.gitbook.com-v0-b-gitbook-x-prod.appspot.com-o-spaces%25252Fr8w71un6csI2mPkvQqk9%25252Fuploads%25252F1ppBek7q4xMGKMoJAKRy%25252Fexchange%252520rate%252520validator%2525201.png%253Falt%253Dmedia%2526token%253D2053d134-3df3-412c-9274-dc0e7e001bc0.avif%3Falt%3Dmedia%26token%3Dc195ce73-dc02-4008-a6cb-82fad779eb88&width=768&dpr=3&quality=100&sign=688f264e&sv=2)

[PreviousPrice Oracle Middlewarechevron-left](https://docs.ipor.io/build-on-fusion/developer-guide/price-oracle-middleware) [NextSecurity and Auditschevron-right](https://docs.ipor.io/build-on-fusion/developer-guide/security-and-audits)

Last updated 1 month ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject