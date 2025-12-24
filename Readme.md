SimpleETHVault 🏦

A simple Solidity smart contract that accepts, stores, and transfers Ether (ETH) using on-chain logic.

This project focuses on learning core Ether-handling concepts in Solidity, including payable functions, contract balances, and low-level value transfers.

---

📌 What This Project Does

Accepts ETH deposits into the contract

Stores ETH at the contract address

Allows withdrawing the entire balance

Supports withdrawals to the caller or a specified address

Demonstrates real Ether flow on the EVM

---

✨ Features

💰 Payable function for ETH deposits

🧾 On-chain ETH balance tracking

🔁 Full-balance withdrawal logic

📤 ETH transfer using low-level call

⚡ Minimal and beginner-friendly implementation

---


🛠 Tech Stack

Solidity ^0.8.20

Remix IDE – development & testing

VS Code – local development

GitHub – version control

---

📂 Contract Overview
Deposit ETH

Users send ETH using a payable function

msg.value represents the deposited amount

Balance Check

The real contract balance is fetched using
address(this).balance

Withdraw ETH

Transfers the entire contract balance

Supports withdrawal to:

the caller, or

a specified address

---

⚠️ Important Note

This contract does not include access control.
Any address can withdraw the stored ETH.

This is intentional and kept simple for learning purposes only.
Do not use this contract in production.

---


🎯 Learning Outcomes

Understanding payable functions

Working with msg.value and msg.sender

Tracking ETH inside smart contracts

Using low-level call for value transfers

Differentiating stored state vs on-chain balance

---


👤 Author

Siddheshwar Yangudale
Web3 & Solidity Developer

LinkedIn: https://www.linkedin.com/in/sidheshwar-yengudle-113882241/

Twitter (X): https://x.com/SYangudale

---

⭐ Support

If you found this repository helpful, consider starring it.

⭐ Star this repository if you found it helpful
Built with ❤️ for learning Solidity

---

📜 License

MIT License

---