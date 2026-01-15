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
1.  **Install Foundry**
2.  **An Alchemy or Infura RPC URL** for Sepolia (or another testnet).
3.  **A keystore-based deployer account** (no raw private keys in code or `.env`).

### Installation
Clone the repo:
```bash
git clone [https://github.com/consigli3r3/a-custom-erc-20-token.git](https://github.com/consigli3r3/a-custom-erc-20-token.git)
cd a-custom-erc-20-token