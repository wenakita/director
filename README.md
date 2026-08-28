# Director (audit pin)

Bytecode-recovered audit pin for the **custom** (non-Uniswap) contracts used in Robinhood launch tx [`0xe8dd2e69fd79f612bbc68b83738757f962c4f501559a4bc784114ae920b04fd8`](https://robinhoodchain.blockscout.com/tx/0xe8dd2e69fd79f612bbc68b83738757f962c4f501559a4bc784114ae920b04fd8) (PONSU).

This is **not** a product repo and **not** original authorship of the onchain bytecode. Implementations are unverified on Blockscout. This tree publishes recovered **interfaces**, **addresses**, and **runtime bytecode** so One Dollar Audit / LeftClaw can fetch a public source URL.

Chain: Robinhood `4663`.

## Custom contracts

| Name | Address |
|------|---------|
| Director | [`0xD83e60217b6FAEa5BE388A50Ee3663585AA3aBA2`](https://robinhoodchain.blockscout.com/address/0xD83e60217b6FAEa5BE388A50Ee3663585AA3aBA2) |
| RoomRegistry | [`0x69b90d76ed482c9f2b28bd5a7c325049c9bb225f`](https://robinhoodchain.blockscout.com/address/0x69b90d76ed482c9f2b28bd5a7c325049c9bb225f) |
| RoomFeeSplitterFactory | [`0x0B2CCD4C0d0962BFA77cE3058927d561C5673189`](https://robinhoodchain.blockscout.com/address/0x0B2CCD4C0d0962BFA77cE3058927d561C5673189) |
| RoomFeeSplitter (room 2 / PONSU) | [`0xc3a353e6635d80446e9942f4dfc795aaaf64004a`](https://robinhoodchain.blockscout.com/address/0xc3a353e6635d80446e9942f4dfc795aaaf64004a) |

Owner of Director + registry: `0x023A3d49dC01b5C5C34e01E1Dfa15fc12e72a829`.

## Not in this repo

Uniswap implementations (UERC20Factory, V3 factory, NPM, SwapRouter), the PONSU token, the V3 pool, USDG, and any 4626 vault / CCA / AlfaClub code.

Interfaces under `src/interfaces/uniswap/` and `src/interfaces/oz/` are the **minimum compile deps** for those custom surfaces.

## Build

```bash
forge build
```

## Layout

- [`addresses.json`](./addresses.json) — live pins + skip list
- [`src/interfaces/`](./src/interfaces/) — recovered ABIs
- [`bytecode/`](./bytecode/) — runtime hex + solc metadata CIDs
