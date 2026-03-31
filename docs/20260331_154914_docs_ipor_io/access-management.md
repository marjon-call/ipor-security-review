---
source: https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/access-management
crawled_at: 2026-03-31T15:49:14.134862
---

## [hashtag](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/access-management\#admin-role)    Overview

IPOR Fusion utilizes OpenZeppelin's AccessManager to restrict function access through a role-based system. The roles below are ordered from highest to lowest authority. (Developer note: The list of roles is available in the GitHub repository: [https://github.com/IPOR-Labs/ipor-fusion/blob/main/contracts/libraries/Roles.solarrow-up-right](https://github.com/IPOR-Labs/ipor-fusion/blob/main/contracts/libraries/Roles.sol))

![](https://docs.ipor.io/~gitbook/image?url=https%3A%2F%2F1011095567-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252FoaErR6oxxmjeJRJYOuXH%252Fuploads%252FUMwinExGvMW4DCmKcHZv%252FScreenshot%25202025-06-05%2520at%25202.37.40%25E2%2580%25AFPM.png%3Falt%3Dmedia%26token%3D361cbab0-7eee-4eb9-8c88-fa30172180a0&width=768&dpr=3&quality=100&sign=d494dd57&sv=2)

![](https://docs.ipor.io/~gitbook/image?url=https%3A%2F%2Fimages.gitbook.com%2F__img%2Fdpr%3D2%2Cwidth%3D760%2Conerror%3Dredirect%2Cformat%3Dauto%2Csignature%3D384369813%2Fhttps%253A%252F%252Fcontent.gitbook.com%252Fcontent%252Fr8w71un6csI2mPkvQqk9%252Fblobs%252FvAhGf3hhxzzbAnrGnR6J%252FChart-1.jpg&width=768&dpr=3&quality=100&sign=7a11bc8d&sv=2)

## [hashtag](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/access-management\#admin-role-1)    Admin Role

An account with this role has the rights to manage the IporFusionAccessManager in general. The highest role, which could manage all roles including ADMIN\_ROLE and OWNER\_ROLE. This is a technical role used during bootstraping and should not be used when operating a vault.

## [hashtag](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/access-management\#owner-role)    Owner Role

The highest administrative role, defined during the vault's bootstrapping process and immutable thereafter. The account with this role has rights to manage Owners, Guardians, Atomists.

- Immutable

- Set at creation

- Single user (recommended use of multisig for this role)


#### [hashtag](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/access-management\#best-practices)    Best practices

Use a highly secure multisig wallet for management.

## [hashtag](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/access-management\#atomist-role)    Atomist Role

This role serves as the primary managing accounts for the vault, overseeing most day-to-day settings, such as configuring Fuse Managers, Alphas, fees, and other parameters.

- Configurable by the Owner

- Allows multiple users


#### [hashtag](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/access-management\#best-practices-1)    Best practices

- Use multiple Atomists to ensure redundancy.

- Apply timelocks to selected Atomist actions whenever feasible.


## [hashtag](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/access-management\#alpha-role)    Alpha

The account with this role has rights to execute the strategy on the vault using execute method, typically as an automated strategy manager.

- Configurable by the Atomist

- Allows multiple users


Depending on the level of automation, the following roles can be assigned to the same wallet managed by Alpha in the IPOR Fusion system:

### [hashtag](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/access-management\#config_instant_withdrawal_fuses_role-900)    CONFIG\_INSTANT\_WITHDRAWAL\_FUSES\_ROLE (900)

This role configures fuses, such as credit market deposit fuses, to enable instant withdrawals, allowing liquidity providers (LPs) to withdraw assets from the vault immediately. The role holder defines the order of configured markets to ensure asset availability for LPs. A key requirement is that the market (a collection of fuses linked to an external platform) must be fully liquid from the vault’s perspective. If liquidity is used as collateral for borrowing, instant withdrawals could trigger liquidation, so such markets should not be used. For complex vault strategies involving adding or removing credit positions, assign this role to Alpha for efficiency. Alternatively, a dedicated address or Atomist can manage it.

#### [hashtag](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/access-management\#best-practices-2)    Best Practices

- Ensure markets selected for instant withdrawals are highly liquid to avoid liquidation risks.

- Use timelocks for changes to fuse configurations to allow review by Guardians or LPs.


### [hashtag](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/access-management\#withdraw_manager_request_fee_role-901)    WITHDRAW\_MANAGER\_REQUEST\_FEE\_ROLE (901)

This role sets the request fee, charged when an LP submits a withdrawal request from a scheduled withdrawal vault. The fee is applied at the time of the request, not redemption. For strategies with algorithmically adjusting fees, assign this role to Alpha. Alternatively, Atomists can manage it based on the vault’s strategy.

#### [hashtag](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/access-management\#best-practices-3)    Best Practices

- Use a multisig wallet for managing this role to enhance security.

- Monitor fee adjustments to align with the vault’s strategy and LP expectations.


### [hashtag](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/access-management\#withdraw_manager_withdraw_fee_role-902)    WITHDRAW\_MANAGER\_WITHDRAW\_FEE\_ROLE (902)

This role sets the withdrawal fee, analogous to the request fee but charged during instant withdrawals.

#### [hashtag](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/access-management\#best-practices-4)    Best Practices

- Align withdrawal fees with the vault’s operational strategy.

- Use a multisig wallet for secure management.


### [hashtag](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/access-management\#update_markets_balances_role-1000)    UPDATE\_MARKETS\_BALANCES\_ROLE (1000)

This role manually updates cached market balances for deposits or withdrawals if automation (e.g., via pre-hooks) is not enabled. This is necessary for less active vaults to ensure accurate balance reporting. For efficiency, assign this role to an automated service.

#### [hashtag](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/access-management\#best-practices-5)    Best Practices

- Automate balance updates with pre-hooks when possible to reduce manual intervention.

- Grant this role to a secure, automated service to ensure timely updates.


### [hashtag](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/access-management\#update_rewards_balance_role-1100)    UPDATE\_REWARDS\_BALANCE\_ROLE (1100)

Similar to the previous role, this role updates the balances of incentives claimable by the vault through the rewards manager. For automated workflows, assign this role to Alpha.

#### [hashtag](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/access-management\#best-practices-6)    Best Practices

- Integrate with automated reward tracking systems to streamline updates.

- Use a secure wallet or service for this role to prevent unauthorized access.


### [hashtag](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/access-management\#claim_rewards_role-600)    CLAIM\_REWARDS\_ROLE (600)

This role allows claiming rewards on behalf of the vault. For practical reasons, assign this role to Alpha to automate reward collection.

#### [hashtag](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/access-management\#best-practices-7)    Best Practices

- Use a secure, automated system like Alpha to ensure timely reward claims.

- Monitor reward claims to verify correct distribution.


### [hashtag](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/access-management\#transfer_rewards_role-700)    TRANSFER\_REWARDS\_ROLE (700)

This role enables the transfer of claimed rewards to the rewards claim manager. In the IPOR Fusion Plasma Vault, reward management (e.g., selling, staking, or transferring) can be handled by a dedicated module. If no such module exists, Alpha can manage rewards manually. Assigning this role to Alpha allows it to transfer rewards to itself for processing.

#### [hashtag](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/access-management\#best-practices-8)    Best Practices

- Use a dedicated rewards management module when available to streamline operations.


## [hashtag](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/access-management\#guardian-role)    Guardian Role

This role has the authority to reject time-locked actions and to pause or unpause the vault in case of emergency.

- Configurable by the Owner

- Allows for multiple users


#### [hashtag](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/access-management\#best-practices-9)    Best Practices

- Use a secure multisig wallet for management to enhance security.

- If using automated risk monitoring, consider granting the Guardian role to an emergency mechanism to enable vault pausing.

- When using automation, monitor time-locked actions and send alerts to Guardian role holders, particularly for pre-hook events.


## [hashtag](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/access-management\#fuse-manager-role)    Fuse Manager Role

The account with this role has rights to manage the FuseManager contract, add or remove fuses, balance fuses and reward fuses.

- Configurable by the Atomist

- Allows for multiple users


#### [hashtag](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/access-management\#best-practices-10)    Best Practices

- For a more decentralized setup, use a dedicated, time-locked account to manage fuses, as they impact the strategy.


## [hashtag](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/access-management\#claim-rewards-role)    Claim Rewards Role

Account with this role has rights to claim rewards from the PlasmaVault using and interacting with the RewardsClaimManager contract.If PlasmaVault has a dedicated smart contract to handle the harvested rewards, the role should be granted to that contract.

- Configurable by the Atomist

- Allows for multiple users


## [hashtag](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/access-management\#transfer-rewards-role)    Transfer Rewards Role

An account with this role has rights to transfer rewards from the PlasmaVault to the RewardsClaimManager.If PlasmaVault has a dedicated smart contract to handle the harvested rewards, the role could be granted to that contract.

- Configurable by the Atomist

- Allows for multiple users


## [hashtag](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/access-management\#rewards-claim-manager-role)    Rewards Claim Manager Role

Technical role for the RewardsClaimManager contract. Account with this role has rights to claim rewards from the PlasmaVault. For practical reasons, it can be granted to the same entity holding either an Alpha or Atomist role.Configurable by the AtomistAllows for multiple usersPerformance Fee Manager RoleThe account with this role has rights to manage the performance fee, define the performance fee rate, and manage the performance fee recipient.Self managedAllows for multiple usersManagement Fee Manager RoleThe account with this role has rights to manage the management fee, define the management fee rate, and manage the management fee recipient.Self-managedAllows for multiple usersWhitelist RoleThe account with this role has rights to deposit/mint and withdraw/redeem assets from the Plasma Vault.Configurable by the AtomistAllows for multiple usersConfig Instant Withdrawal Fuses RoleAn account with this role has rights to configure instant withdrawal fuses order.

## [hashtag](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/access-management\#prehooksmanager-role)    **PreHooksManager** Role

As outlined in the [pre-hook configuration](https://docs.ipor.io/build-on-fusion/developer-guide/configuring-pre-hooks), all changes made by the PreHooksManager must be subject to a timelock. This delay allows liquidity providers (LPs) and other administrators to respond if pre-hooks are set incorrectly.

#### [hashtag](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/access-management\#best-practices-11)    Best practices

- Implement a sufficiently long timelock for PreHooksManager actions.

- Use a multisig wallet to administer pre-hooks for enhanced security.


## [hashtag](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/access-management\#whitelist-open-vault)    **Whitelist / Open Vault**

By default, each new vault in the IPOR Fusion system is initialized with a whitelist, restricting minting and redeeming of shares to whitelisted addresses only. Atomists can add addresses to the whitelist or disable it entirely, making the vault open to all users. Once the whitelist is disabled, it cannot be re-enabled.

#### [hashtag](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/access-management\#best-practices-12)    Best Practices

- Retain the whitelist during the testing period, even if you plan to open the vault to all users.

- Use a secure multisig wallet for Atomists managing the whitelist to enhance security.


[PreviousVault configuration step-by-stepchevron-left](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step) [NextAragon Integrationchevron-right](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/aragon-integration)

Last updated 3 months ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject