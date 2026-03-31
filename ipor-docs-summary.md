# IPOR Protocol: Comprehensive Security Audit Reference

## 1. Protocol Architecture & Core Components

The IPOR Protocol is a decentralized DeFi protocol providing benchmark interest rate indices and interest rate derivatives on Ethereum and Arbitrum blockchains. The protocol combines three core pieces of infrastructure:

- **IPOR Index**: A mid-market interest rate sourced block-over-block from established DeFi credit markets
- **IPOR AMM (Milton)**: A dynamic pricing mechanism for interest rate swaps
- **Liquidity Pools & Asset Management (Stanley)**: Capital deployment infrastructure with yield generation

The architecture underwent a major upgrade to v2 in October 2023, introducing a Diamond Proxy Router pattern that serves as an abstraction layer between IPOR smart contracts and external parties. This Router consolidates all external methods, eliminates complexity, saves gas through delegatecall, and enables efficient batching of operations.

Key contracts form the backbone:
- **IPOR Protocol Router** (0x16d104009964e694761C0bf09d7Be49B7E3C26fd on Ethereum)
- **IPOR Oracle** (0x421C69EAa54646294Db30026aeE80D01988a6876)
- **IPOR Algorithm Facade** (0x9D4BD8CB9DA419A9cA1343A5340eD4Ce07E85140) - stateless rate calculation
- **AMM Components**: Swaps Lens, Open/Close Services, Pools Services & Lens, Treasuries, Storage contracts
- **Spread Components**: SpreadRouter, Spread28Days, Spread60Days, Spread90Days, SpreadCloseSwapService

---

## 2. IPOR Index & Oracle Mechanism

### Index Calculation

The IPOR Index is a weighted average of borrow and supply rates from selected DeFi money markets:

```
IPOR(Borrow) = Sum(w^b_i * r_i) / W_borrow
IPOR(Supply) = Sum(w^s_i * r_i) / W_supply
IPOR = (IPOR(Borrow) + IPOR(Supply)) / 2
```

Where w represents weights (liquidity provided/borrowed) and r represents rates. The final IPOR rate is the simple average of both legs.

### Data Sources

Sources include established protocols with decentralized smart contracts, proven security track records, and significant user liquidity. Currently: AAVE, Compound, and others selected by governance.

### Update Mechanism

- Oracle consists of 3 components: rate calculation contract, oracle state contract, and off-chain publication service
- Permissionless update possible via `updateIndex()` function (caller covers gas)
- Whitelisted addresses (determined by owner) can publish rates
- **Phase-in/Phase-out**: New markets added with linearly increasing weight over DAO-appointed phase-in period (0% to 100%). Delisting can be standard (linear reduction) or emergency (immediate).
- **Rate Standardization**: Money market rates (APY with compounding) converted to actual rates, then compounding applied via IBT mechanism for apples-to-apples comparison

### Interest Bearing Token (IBT)

Not an ERC-20 but a measure of floating interest rate compounded continuously:

```
IBT_new = IBT_old * e^(IPOR * deltaT / T_Year)
```

Starts at value of 1, updated at each IPOR publication, tracking floating rate between blocks without explicit minting/burning.

---

## 3. AMM & Interest Rate Swaps

### Swap Mechanics

Two directions offered:
- **Pay Fixed, Receive Floating**: Trader locks in a fixed rate, receives floating IPOR rate
- **Receive Fixed, Pay Floating**: Trader receives fixed rate, pays floating IPOR rate

### Payoff Calculation

```
Fixed leg:    alpha_fix      = N * e^(R_fix * deltaT / T_year)
Floating leg: alpha_floating = (N / IBT_{n-1}) * IBT_n

Pay Fixed:     alpha_net = alpha_floating - alpha_fix
Receive Fixed: alpha_net = alpha_fix - alpha_floating
```

### Collateral & Leverage

- Trader pays notional-sized collateral (margin) plus opening fee and liquidation deposit
- Liquidity pool reserves equal collateral to cover obligations
- Leverage ranges from **10x to 1000x** (configurable via risk oracle)
- Maximum swap collateral: **100,000 stablecoin** equivalent (2000 stETH)
- Maximum notional per address: **10,000,000 stablecoin**

### Tenor Options

- **28 days** (4 weeks)
- **60 days**
- **90 days**

Each tenor has individual pause-able functions for risk management.

### Closing Mechanism (V2 Enhancement)

- **Before 6 hours to maturity**: Trader unwinds by opening offsetting swap in opposite direction. Virtual swap immediately closed, payoff calculated upfront. Cost depends on opposite-leg spread.
- **Within 6 hours to maturity or +/-100% P&L**: Swap closes without offsetting position
- **Community liquidation**: Available 1 hour before maturity until full maturity, or if 99% profit/loss threshold reached
- **Payoff Capping**: Winnings/losses capped at 2x or 0 to prevent margin top-up enforcement issues

---

## 4. Spread & Demand Pricing Model

### Spread Components

1. **Base Spread**: Calculated via risk analysis, incorporates volatility and reversion-to-mean
2. **Demand Spread**: Dynamic component based on notional imbalance between legs

### Demand Spread Calculation (Multi-step)

1. LP Depth: `lpDepth = LPCollateral - |Collateral_payFix - Collateral_recFix|`

2. Notional Depth: `notionalDepth = lpDepth * MaxLeverage * MaxLPCollateralFactorPerLeg`

3. Time-Weighted Notional (TWN) per tenor/leg accumulates swap notional and decays to 0 at maturity

4. Overweight calculation determines which leg has excess exposure

5. Ratio of overweight to notional depth determines spread via piecewise linear function:
   - Ratio < 0.1: spread = 0.005 * ratio
   - Ratio < 0.2: spread = 0.01 * ratio + 0.005
   - Ratio < 0.3: spread = 0.015 * ratio + 0.005
   - (continues linearly to ratio < 1.0)

6. Final spread calculated as average of current and prospective overweight states

The spread model incentivizes market balance while minimizing LP risk and maintaining trader utility.

---

## 5. SOAP (Sum of All Payoffs)

SOAP represents unrealized P&L snapshot of all open positions and indicates pool liability if all swaps closed immediately.

### Calculation Approach

Virtual swap aggregation per leg tracks:
- **Fixed Rate**: Weighted average of interest rates:
  ```
  I_n = (I_{n-1} * N_{n-1} + I_s * N_s) / (N_{n-1} + N_s)
  ```

- **Floating Rate via IBT**: Notional denominated in IBT units:
  ```
  N_IBT = N / IBT
  ```
  Tracks growth with floating rate automatically.

### SOAP Formulas

```
SOAP_payFixed_n     = SOAP_{n-1} + N_IBT * IBT_price - N_{n-1} * e^(R * deltaT / T_year)
SOAP_receiveFixed_n = SOAP_{n-1} + N * e^(R * deltaT / T_year) - N_IBT * IBT_price
SOAP_total          = SOAP_payFixed + SOAP_receiveFixed
```

Rebalanced at each swap open/close event, with accrued interest cached between rebalancings.

### Uses

- Calculating ipToken worth (affects LP returns)
- Assessing liquidity pool risk exposure

---

## 6. Liquidations & Position Management

### Liquidation Deposit

- Charged at swap inception (refundable)
- Amount: **20 stablecoin** equivalent or **0.01 stETH**
- Purpose: Incentivizes prompt liquidation to prevent bad debt

### Community Liquidation Triggers

Position becomes available when:
1. Reaches maturity within 1 hour window (6 hours before to full maturity)
2. Generates **99% profit or loss**

### Liquidation Process

- Community members call liquidation function; liquidator receives deposit
- Timelock and multi-sig govern transition to last-resort liquidators
- Owner can always close position and collect deposit
- Allows multiple simultaneous liquidations for gas efficiency

### Payoff Caps

- Maximum profit: **2x collateral**
- Maximum loss: **0** (prevents excess liability)

---

## 7. Liquidity Provisioning & ipTokens

### Role of LPs

Provide capital to underwrite derivatives. Protocol reserves collateral 1:1 from pool to match trader collateral.

### Collateral Factor

```
collateralFactor = Sum(derivative collateral) / Sum(liquidity)
```

Utilization thresholds:
- **80%**: Maximum threshold for issuing new derivatives
- **100%**: Prevents LP withdrawals

Between 80-100%, no new derivatives can be opened but LPs can withdraw.

### ipTokens (Liquidity Provider Tokens)

- Exchange for underlying stablecoin at dynamic rate
- Accrue value from SOAP (swap P&L) and revenue streams
- Current tokens: ipUSDC, ipUSDT, ipDAI, ipstETH, ipweETH

### Exchange Rate

```
exchangeRate = liquidityPoolHoldings / qtyOfTokensIssued
```

Adjusts dynamically as pool composition changes.

### Revenue Streams

1. Opening fees: `Notional * feeRate * (TimeToMaturityInDays / 365)`
2. Withdrawal fees: **0.5%**
3. Net P&L from swaps (both realized and unrealized via SOAP)
4. Interest from asset management (idle funds delegated to Aave/Compound/other markets)

### Opening Fee Distribution

- **50%** to protocol treasury
- **50%** distributed to LP pool

---

## 8. Asset Management (Stanley)

### Purpose

Idle liquidity in custody earns yield through deployment to money markets while maintaining required reserves.

### Strategy

- Deposits go to highest APR market
- Withdrawals taken from lowest APR market
- Manual fund transfers between markets via multi-sig (transitioning to DAO control)

### ivTokens

Accounting tokens representing LP's share in Stanley holdings. Milton receives ivTokens when depositing; burns them on withdrawal.

### Reserve Levels

- USDT, DAI, USDC: **5%** held in pool, remainder delegated
- stETH: N/A (no delegation currently)

### Rebalancing

Public "rebalance" function adjusts reserves to configured level by depositing/withdrawing from markets; maintains solvency for derivative payoffs and withdrawals.

---

## 9. Fusion Vaults & Advanced Asset Management

### Architecture

Fusion is a modular asset management infrastructure where:
- **Alpha** (backend): Sophisticated data collection, processing, strategy execution
- **Atomist** (curator): Configures and manages vault strategy
- **Depositors**: Enjoy transparent front-end, select which markets vault connects to

### Vault Types

| Type | Description | Example |
|------|-------------|---------|
| Automated Lending Optimizer | Rebalances across lending protocols | IPOR USDC Prime |
| Automated Leveraged Looping | Auto-adjusts leverage based on conditions | Reservoir's srUSD Looping |
| Automated Yield Optimizer | Optimizes within single ecosystem | Harvest Finance Autopilots |
| Bond ETF | Diversified PT exposure via Pendle | TAU Yield Bond ETF |
| DEX LP | Concentrated liquidity optimization | Clearstar Singularity Vault |

### Fuses

Stateless, non-upgradable contracts providing standard ABI interface to protocols:
- **Functional Fuses**: Bidirectional (provide/withdraw, borrow/repay, open/close)
- **Balance Fuses**: Protocol-specific balance calculation for share price (mandatory)
- **Rewards Fuses**: Claim incentives from integrated protocols
- **Swap Fuses**: Non-reversible asset swapping
- **Custom Fuses**: Extended functionality (requires testing/audit)

### Share Price Mechanics

`Share price = NAV per share = Total Assets / Total Shares`

**Factors affecting share price:**
- **Positive**: Yield generation, reward compounding, positive slippage
- **Negative**: Gas fees, borrow costs, swap costs, impermanent loss, smart contract exploits, vault fees
- **Timing effects**: Continuous borrow cost accrual vs. daily asset price updates can cause temporary share price stagnation
- **On/offboarding contributions**: Adjust share minting/burning during deposits/withdrawals to protect existing users from rebalancing costs

### Asset Calculation (Core Architecture)

```
Total Assets = Direct vault balance
             + Market-specific assets (via Balance Fuses)
             + Optional reward claims
```

All valuations standardized to 18-decimal USD via hierarchical oracle:
1. Custom price feeds (PriceOracleMiddlewareManager)
2. Chainlink Feed Registry fallback (PriceOracleMiddleware)

### Access Control & Governance

- Timelock delays enforced on vault setting changes (Atomist-configurable minimum)
- Vaults themselves non-upgradable
- Independent risk ratings via Xerberus (credit-style scale: AAA, AA, A, BBB, etc.)

---

## 10. Deployed Contracts

### Ethereum Mainnet

**Core:**
| Contract | Address | Upgradeable |
|----------|---------|-------------|
| Router | 0x16d104009964e694761C0bf09d7Be49B7E3C26fd | Yes |
| IPOR Oracle | 0x421C69EAa54646294Db30026aeE80D01988a6876 | Yes |
| Algorithm Facade | 0x9D4BD8CB9DA419A9cA1343A5340eD4Ce07E85140 | Yes |

**AMM:**
| Contract | Address |
|----------|---------|
| Swaps Lens | 0x41e34756a7772A4ca1115AFbE2e2aFbd1B0172CF |
| Open Swap Service | 0x78034b17f80c6209400B26AB7B217C31F87AE119 |
| Close Swap Service | 0x6650DE6837839DFCb05D188C50b927b008825ee3 |
| Pools Lens | 0xb653ED2bBd28DF9dde734FBe85f9312151940D01 |
| Pools Service | 0x9bcde34F504A1a9BC3496Ba9f1AEA4c5FC400517 |
| Governance Service | 0x8Ec9AEF0241A19Ffb278b3963d0EaaE7De52158d |

**Spread:**
| Contract | Address |
|----------|---------|
| 28 Days | 0xb8d531ea16CAF1CF7B7cBC333E8963dB59E8dAD5 |
| 60 Days | 0x36618cE1615305f3b99eeB9dF8d4272E729A81aB |
| 90 Days | 0x22C1CF8FCDE74A373791863953B8C9aB417795D5 |

**Treasuries:**
| Contract | Address |
|----------|---------|
| AmmTreasury USDC | 0x137000352B4ed784e8fa8815d225c713AB2e7Dc9 |
| AmmTreasury USDT | 0x28BC58e600eF718B9E97d294098abecb8c96b687 |
| AmmTreasury ETH | 0x63395EDAF74a80aa1155dB7Cd9BBA976a88DeE4E |
| AmmTreasury weETH | 0xcC2fF2D38666723ea56c122097F6215B90d74196 |

**Storage:**
| Contract | Address |
|----------|---------|
| AmmStorage USDC | 0xB3d1c1aB4D30800162da40eb18B3024154924ba5 |
| AmmStorage USDT | 0x364f116352EB95033D73822bA81257B8c1f5B1CE |
| AmmStorage weETH | 0x77Fe3a8E8d1d73Df54Ca07674Bf1bD6C5841e3b5 |

**Tokens:**
| Token | Address |
|-------|---------|
| IPOR Token | 0x1e4746dC744503b53b4A082cB3607B169a289090 |
| ipDAI | 0x8537b194BFf354c4738E9F3C81d67E3371DaDAf8 |
| ipUSDC | 0x7c0e72f431FD69560D951e4C04A4de3657621a88 |
| ipUSDT | 0x9Bd2177027edEE300DC9F1fb88F24DB6e5e1edC6 |
| ipstETH | 0xc40431b6C510AeB45Fbb5e21E40D49F12b0c1F0c |
| ipweETH | 0xaC5B04988BC71bEE96f8D93040777Db3ef166125 |

### Arbitrum

| Contract | Address |
|----------|---------|
| Router | 0x760Fa0aB719c4067D3A8d4727Cf07E8f3Bf118db |
| Oracle | 0x70DdDE503edf4816B5991Ca5E2f9DE79e295F2D0 |
| Liquidity Mining | 0xdE645aB0560E5A413820234d9DDED5f4a55Ff6dd |
| Power Token | 0x21f1209692eD441664183413F2fdd675adb3223b |
| ipUSDC | 0x485cAC13E6492CcF4d47764b0E4e07b5272B0167 |
| ipwstETH | 0xbDa4b3e17a9B0ecb811E68c6f08907156CBa503C |
| ipUSDM | 0x4A319901c17748A637C2E0C4902f071Fa1Fd79bc |

---

## 11. Configuration Parameters

### AMM Parameters

| Parameter | Value |
|-----------|-------|
| Max swap collateral | 100,000 stablecoin (2000 stETH) |
| Min leverage | 10x |
| Max leverage | 1000x |
| Max utilization for new derivatives | 80% |
| Max utilization per leg | up to 48% |
| Max utilization for withdrawals | 100% |
| Max LP per address | 10,000,000 stablecoin |

### Liquidation Parameters

| Parameter | Value |
|-----------|-------|
| Community liquidation window | 1 hour before maturity to full maturity |
| Owner closeout window | 6 hours before maturity |
| Availability thresholds | 99% profit/loss |
| Liquidation deposit | 20 stablecoin or 0.01 stETH |

### Fee Parameters

| Parameter | Value |
|-----------|-------|
| Opening fee rate | 0.0005 (0.05%) |
| Withdrawal fee | 0.5% |
| IPOR publication fee | 10 stablecoin or 0.005 stETH |
| DAO portion of opening fee | 50% |

### Asset Management

| Parameter | Value |
|-----------|-------|
| Reserve level (stablecoins) | 5% |
| Reserve level (stETH) | N/A |

---

## 12. Governance & Token Structure

### IPOR Token (Legacy)

- ERC-20 token on L1 Ethereum
- Total supply: **100,000,000** (fixed, minting function removed)
- Bridges: Arbitrum (0x34229B3f16fBCDfA8d8d9d17C0852F9496f4C7BB), Base

### Power Tokens & Staking

- Power Token (pwIPOR): Staked IPOR governance tokens
- Liquidity Mining: Rewards for LP token staking
- Flows Service: Manages delegation of pwIPOR to liquidity pools for additional rewards

### Transition to Fusion DAO

- Current phase: Transition from IPOR DAO to Fusion DAO
- Future governance: Via $FUSN token (not yet launched)

---

## 13. Security & Audits

### Audit History

| Date | Auditor | Scope |
|------|---------|-------|
| Aug 2023 | Ackee Blockchain | Asset Management DAI, EDSR Strategy |
| 2022-2023 | Ackee Blockchain, Zokyo | IPOR Token, Power Token, Liquidity Mining, Asset Management, Oracle, Liquidity Pools, AMM, Spread Model |

### Security Features

1. **Multi-sig & Timelock Governance**: All contract modifications via timelock and multi-sig
2. **Pausable Methods**: V2 introduces method-level pausing via Router. Individual or grouped function signatures can be paused by Guardian without timelock. Only timelock can unpause.
3. **Modular Architecture**: Isolated risk (Fusion vaults), reusable components (Fuses), non-upgradable Fuses
4. **Balance Fuses for Self-Accounting**: Vaults track own balances independently via protocol-specific Balance Fuses
5. **Active Risk Monitoring**: Guardian roles enable specialized security firms to monitor and pause strategies
6. **Price Oracle Validation**: Hierarchical fallback (custom feeds -> Chainlink -> validation), staleness checks
7. **Asset Distribution Protection**: Limits on balance update deltas prevent extreme changes
8. **Public Code & Bug Bounty**: All code public, ongoing Immunefi bug bounty (up to $20,000)

---

## 14. Risk Factors

### For Liquidity Providers

1. **Smart Contract Risk**: Bugs in IPOR Protocol or reserve tokens. Mitigated by audits, bug bounties.
2. **Oracle Risk**: Compromise of data providers. Mitigated by decentralized oracle design.
3. **Strategy Risk**: DeFi vault strategy failures. Mitigated by public visibility, community scrutiny.
4. **Network Risk**: Blockchain congestion, censorship, vulnerabilities.

### Protocol-Specific Risks

1. **Collateral Factor Constraint**: At 100% utilization, LPs cannot withdraw
2. **SOAP Volatility**: Unrealized P&L swings affect ipToken exchange rate; traders' profits = LPs' losses
3. **Leverage Liquidation**: Up to 1000x leverage means small price movements cause liquidations
4. **Market Concentration**: IPOR Index limited to established protocols; dominant source exploit compromises index
5. **Interest Rate Volatility**: Sharp rate changes cause large floating-leg payoffs potentially exceeding reserves
6. **Asset Management Counterparty Risk**: Idle liquidity delegated to Aave/Compound; their insolvency impacts reserves
7. **Spread Model Gaps**: Incorrect parameters may mis-price risk, exposing LPs to uncompensated exposure
8. **Unwinding Complexity**: V2 unwinding requires offsetting swap; if opposite-leg spread widens post-opening, exit cost increases

---

## 15. Key Formulas Reference

```
IPOR Rate:
  IPOR = (IPOR_Borrow + IPOR_Supply) / 2
  IPOR_Borrow = Sum(w^b_i * r_i) / W_borrow

IBT (Continuous Compounding):
  IBT_new = IBT_old * e^(IPOR * deltaT / T_Year)

Swap Payoff (Pay Fixed):
  alpha_fix = N * e^(R_fix * deltaT / T_year)
  alpha_floating = (N / IBT_{n-1}) * IBT_n
  alpha_net = alpha_floating - alpha_fix

Opening Fee:
  Fee = Notional * feeRate * (TimeToMaturityInDays / 365)

ipToken Exchange Rate:
  exchangeRate = liquidityPoolHoldings / qtyOfTokensIssued

Collateral Factor:
  collateralFactor = Sum(derivative_collateral) / Sum(liquidity)

Demand Spread:
  ratio = overweight_leg / notionalDepth
  demandSpread = f(ratio) via piecewise linear (8 ranges)

SOAP (Pay Fixed):
  SOAP_n = SOAP_{n-1} + N_IBT * IBT_price - N_{n-1} * e^(R * deltaT / T_year)
```
