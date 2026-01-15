# OurToken (OTK) – Simple ERC20 Token

### Author
* **Gavin Singh** **GitHub:** [@consigli3r3](https://github.com/consigli3r3)
* **LinkedIn:** [Gavin Singh](https://www.linkedin.com/in/gavinsingh)
* **X (Twitter):** [@consigli3re](https://x.com/consigli3re)

---

## 📖 About The Project
This repository contains **OurToken**, a minimal ERC20 token built using OpenZeppelin’s ERC20 implementation and deployed with Foundry. The contract focuses on clarity and best practices rather than adding complex custom logic, making it ideal for learning and extension.

The token mints a fixed initial supply to the deployer and then relies on the standard ERC20 interface for transfers, approvals, and allowances. This project doubles as a learning playground for writing high‑quality Solidity tests around ERC20 behavior.

### Core Technical Logic
* **Standard ERC20:** Inherits from `@openzeppelin/contracts/token/ERC20/ERC20.sol` for a well‑audited base.
* **Fixed Initial Supply:** Constructor mints a configurable initial supply to the deployer (`msg.sender`).
* **Allowances & Approvals:** Uses ERC20’s built‑in `approve` and `transferFrom` to manage delegated spending.
* **Test-Driven Learning:** Includes tests for balances, transfers, allowances, edge cases, and events using Foundry’s `forge-std/Test.sol`.

---

## 🛠 Tech Stack
* **Smart Contracts:** Solidity
* **Framework:** Foundry (Forge, Cast, Anvil)
* **Libraries:** OpenZeppelin Contracts
* **Automation:** GNU Makefile for common commands

---

## 🚀 Getting Started

### Prerequisites
1. **Install Foundry**
2. **An Alchemy or Infura RPC URL** for Sepolia (or another testnet).
3. **A keystore-based deployer account** (no raw private keys in code or `.env`).

### Installation
Clone the repo:
`git clone https://github.com/consigli3r3/a-custom-erc-20-token.git`
`cd a-custom-erc-20-token`

Install dependencies:
`make install` # or: `forge install`

### Environment Setup
Create a `.env` file and add:
SEPOLIA_RPC_URL=your_rpc_url
ACCOUNT=your_keystore_account_name
ETHERSCAN_API_KEY=your_etherscan_api_key

---

## 🧪 Testing & Quality Control
This project uses Foundry’s testing framework to validate ERC20 behavior and edge cases.

**Run All Tests:**
`make test` # or: `forge test`

**Check Coverage:**
`forge coverage`

**Gas Snapshots:**
`make snapshot`

---

## 📦 Deployment Guide
A `Makefile` (or direct Foundry commands) is used to simplify deployment.

### Local Deployment (Anvil)
1. Start a local blockchain:
   `make anvil`
2. Deploy the contract:
   `make deploy`
   *This typically runs a Foundry script like `DeployOurToken.s.sol` to deploy OurToken with an initial supply.*

### Testnet Deployment (Sepolia)
To deploy to Sepolia and verify the contract on Etherscan:
`make deploy ARGS="--network sepolia"`

Internally, this will expand to a `forge script` command using your keystore-based `ACCOUNT`, `SEPOLIA_RPC_URL`, and `ETHERSCAN_API_KEY` to broadcast and verify the OurToken contract on the selected network.

---

## 📚 Learning Context
This repository is part of a broader journey through **Cyfrin Updraft’s** Solidity & Foundry track, focusing on:
* Understanding standard ERC20 tokens
* Writing solid unit tests for transfers and allowances
* Safely deploying contracts using encrypted keystores and Foundry scripts