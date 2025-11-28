# Dockerized Ethereum Blockchain Development Environment

This project creates a portable, all-in-one development environment for Ethereum Blockchain applications using Docker. It encapsulates a full Ubuntu desktop, the Eclipse IDE (Enterprise Java Edition), and the complete Ethereum development stack (NodeJS, Truffle, Ganache-CLI) into a single, reproducible container.

## 📌 Project Overview
- **Base OS:** Ubuntu 22.04
- **GUI:** XFCE Desktop with VNC Server
- **IDE:** Eclipse IDE 2023-09 (JEE Version) with YAKINDU Solidity Tools
- **Blockchain Stack:** NodeJS v18.x, Truffle Suite, Ganache-CLI
- **Smart Contract:** Includes a "TSC Bank" smart contract with deposit/withdraw logic.

## 🛠️ How to Build and Run

### 1. Build the Image
```bash
docker build -t blockchain-ide .
