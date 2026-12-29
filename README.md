# Maja Token (MAJA)

A simple ERC-20 token written in Solidity and built with Foundry. This is a learning project.

## Contract

| Detail | Value |
|---|---|
| Network | Sepolia testnet |
| Address | [`0x3c112B0046Cb443F9961ABB9537Ea60F7EBf3C61`](https://sepolia.etherscan.io/address/0x3c112B0046Cb443F9961ABB9537Ea60F7EBf3C61) |
| Name / Symbol | Maja / MAJA |
| Decimals | 8 |
| Total supply | 1,000,000 MAJA |

## Features

- `transfer`: send your tokens
- `approve`: allow another address to spend your tokens
- `transferFrom`: spend tokens you were allowed to spend
- `allowance`: check how much is still allowed
- `balanceOf` and `totalSupply`: read balances and supply
- Custom errors for clear failure reasons

## Run locally

```bash
forge build
forge test
```

## Deploy

Add `SEPOLIA_RPC_URL` and `ETHERSCAN_API_KEY` to a `.env` file, then:

```bash
source .env
forge create src/Token.sol:Token \
  --rpc-url $SEPOLIA_RPC_URL \
  --account testkey \
  --broadcast \
  --verify \
  --etherscan-api-key $ETHERSCAN_API_KEY \
  --constructor-args "Maja" "MAJA" 1000000 8
```

Never commit your `.env` file or private key.

## Note

This token is for testing only. It has no real value and has not been audited.