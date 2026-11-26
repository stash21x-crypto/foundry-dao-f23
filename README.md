# Foundry DAO

![Smart Contract Development](https://img.shields.io/badge/Focus-Smart%20Contract%20Development-blue)
![Education](https://img.shields.io/badge/Learning-Cyfrin%20Updraft-orange)
![License](https://img.shields.io/badge/License-MIT%20License-yellow)

A minimal on-chain governance example built with Foundry and OpenZeppelin
Contracts. Token holders propose and vote on actions, and successful proposals
are executed through a timelock. The included `Box` contract demonstrates how
to place an asset or application under DAO control.

## Contracts

- `GovToken` is an ERC-20 voting token with permit support and vote checkpoints.
  Holders must delegate their voting power (to themselves or another address)
  before it counts. Minting is restricted to the token owner; transfer ownership
  to the timelock if token issuance should be governed by the DAO.
- `MyGovernor` uses simple For/Against/Abstain voting, a 4% quorum, a one-block
  voting delay, a 50,400-block voting period, and no proposal threshold.
- `TimeLock` delays execution of successful proposals. The governor must have
  proposer and executor roles, and the deployer should renounce the admin role
  after configuration to avoid retaining unilateral control.
- `Box` is an example target contract. Its owner can update the stored number;
  transfer its ownership to the timelock so updates require a successful
  governance proposal.

These settings and role assignments are example defaults, not a production-ready
governance policy. Review the voting, issuance, delay, quorum, proposal, and
administrative controls before deploying with real assets.

## Requirements

- [Foundry](https://getfoundry.sh/)
- Git with submodule support

## Build and test

Clone the repository with its dependencies and run:

```sh
git clone --recurse-submodules <repository-url>
cd foundry-dao-f23
forge build
forge test
forge fmt --check
```

The tests cover restricted token minting, direct access control on `Box`, and a
successful proposal lifecycle from voting through delayed execution.

## Local development

Run a local Ethereum node with `anvil`, then use `forge script` or your preferred
deployment tooling to deploy and configure the contracts. A deployment should:

1. Deploy the token and distribute voting tokens.
2. Deploy the timelock and governor, then grant the governor the timelock's
   proposer and executor roles.
3. Transfer `Box` ownership (and any other governed contracts) to the timelock.
4. Renounce the timelock admin role once configuration is complete.
5. Delegate voting power for token holders before creating proposals.

Keep the timelock admin and token minter privileges in mind during deployment:
the deployer initially holds both responsibilities unless ownership is
transferred.

---

## Acknowledgements

Built following the [Cyfrin Updraft](https://updraft.cyfrin.io/) Foundry DeFi course by Patrick Collins.

---

## License

[MIT](LICENSE)