# On-chain DAO Starter (Base)

Very small governance example: ERC20 token + simple proposal/vote/execute flow.

## Steps
1. `npm ci`
2. `npm run compile`
3. Deploy: `npx hardhat run scripts/deploy-dao.js --network baseSepolia`
4. Mint or transfer gov tokens to voters and use `vote()` to participate.

## Notes
- This is intentionally compact; consider token snapshotting and timelock for real DAOs.
