# Blockchain Technology - Three Smart Contracts

## Project Overview

This project was developed as part of my learning of Blockchain Technology to gain practical experience in setting up an Ethereum smart contract development environment using Hardhat.

The project demonstrates smart contract compilation, automated testing, secure configuration management and source code management using GitHub.

## Technologies Used

- Solidity
- Hardhat 3
- TypeScript
- Mocha
- Ethers.js
- Visual Studio Code
- Git and GitHub

## Activities Completed

- Initialised and configured a Hardhat project.
- Successfully compiled two Solidity files.
- Executed Solidity and Mocha automated tests.
- Configured `.gitignore` to prevent sensitive environment files from being uploaded to GitHub.
- Funded a Sepolia test wallet with 0.0500 Sepolia ETH.
- Published the project source code to GitHub.

## Running the Project

Install the required dependencies:

```bash
npm install
```

Compile the smart contracts:

```bash
npx hardhat compile
```

Run the automated tests:

```bash
npx hardhat test
```

## Test Results

| Test category | Passed | Failed |
|---|---:|---:|
| Solidity tests | 3 | 0 |
| Mocha tests | 2 | 0 |
| **Total** | **5** | **0** |

All five tests passed successfully, confirming that the development environment was correctly configured and that the Counter smart contract behaved as expected in the tested scenarios.

## Security Practices

The `.gitignore` file excludes environment files, dependencies and compilation outputs from version control. Private keys and other sensitive credentials must not be committed to the repository.

## Learning Outcomes

Through this practical exercise, I gained experience in configuring a blockchain development environment, compiling smart contracts, running automated tests, protecting sensitive information and publishing source code to GitHub.

## Author

**MFITUMUKIZA Emmanuel**
