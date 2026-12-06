# ETP Ekubo extension

The Ekubo extension of the [ETP](https://etpay.fun) launchpad on Starknet. Coins that graduate from the bonding curve move into an Ekubo pool whose key names the launchpad as its extension.

Launchpad (mainnet): `0x04bf1296a4bb7a5ba713d71b31a9f91d0dbbdd9985c3fbf0f9b3b063d7843fd2`
Class hash: `0x07e4aae6555031cc4cff83fcdd88fa05a3f2d254dd11fa724648dca12cbb7319`

`src/extension.cairo` is the extension code from the launchpad contract, verbatim. The rest of the contract (bonding curve, graduation, fee harvesting) is not part of this repository.

## Call points

Only `before_initialize_pool` is enabled, and it always reverts. Ekubo Core does not call it when the extension itself initializes a pool, so only the launchpad's `graduate` can open a pool with this extension. There are no swap, position or fee-collection hooks: once open, the pool is a standard Ekubo pool, and anyone can swap in it or add liquidity.

## Pool key

| Field | Value |
| --- | --- |
| `token0`, `token1` | The coin and its quote token (STRK, USDC, ETH, WBTC or EKUBO), ordered by address |
| `fee` | The coin's market fee, 1%, 2% or 3%, as a 0.128 fixed-point fraction |
| `tick_spacing` | 200 |
| `extension` | The launchpad |

## Liquidity

At graduation the launchpad deposits the raise and the remaining supply as a single position from the coin's start price upward, and keeps the position NFT. The contract has no code that withdraws it. Its fees are collected through the launchpad's public `harvest`, outside the swap path.

## License

AGPL-3.0-only. See [LICENSE](LICENSE).
