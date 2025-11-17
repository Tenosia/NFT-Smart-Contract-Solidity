# HashLips NFT Contract Collection

![](https://github.com/HashLips/hashlips_nft_contract/blob/main/logo.png)

A collection of optimized NFT smart contracts for Ethereum and EVM-compatible blockchains. These contracts have been enhanced with security improvements, gas optimizations, and better error handling.

## Table of Contents

- [Overview](#overview)
- [Contracts](#contracts)
- [Features](#features)
- [Optimizations](#optimizations)
- [Installation](#installation)
- [Deployment](#deployment)
- [Usage](#usage)
- [Security Considerations](#security-considerations)
- [Gas Optimization](#gas-optimization)
- [Disclaimer](#disclaimer)

## Overview

This repository contains three main NFT contract implementations:

1. **SimpleNft.sol** - Full-featured ERC721 contract with enumeration support
2. **SimpleNftLowerGas.sol** - Gas-optimized ERC721 contract without enumeration
3. **SimpleNftErc1155.sol** - Multi-token ERC1155 contract for fungible and non-fungible tokens

Each contract has been optimized for security, gas efficiency, and production readiness.

## Contracts

### 1. SimpleNft.sol (ERC721 with Enumerable)

**Best for:** Projects that need to query all tokens owned by an address efficiently.

**Features:**
- ERC721Enumerable extension for efficient token enumeration
- Reveal functionality (hidden metadata before reveal)
- Pausable minting
- Configurable mint price and limits
- Owner can mint for free
- Automatic royalty split (5% to HashLips, 95% to owner)

**Gas Cost:** Higher due to Enumerable extension (~20-30% more than non-enumerable)

### 2. SimpleNftLowerGas.sol (ERC721 Optimized)

**Best for:** Projects prioritizing gas efficiency and lower minting costs.

**Features:**
- Standard ERC721 (no enumeration) for lower gas costs
- Reveal functionality
- Pausable minting
- Configurable mint price and limits
- Owner minting function
- Automatic royalty split

**Gas Cost:** Significantly lower than enumerable version (~20-30% savings)

**Note:** `walletOfOwner()` function is less efficient as it loops through all token IDs. For large collections, consider using off-chain indexing.

### 3. SimpleNftErc1155.sol (Multi-Token Standard)

**Best for:** Projects needing both fungible and non-fungible tokens in one contract.

**Features:**
- ERC1155 standard (supports multiple token types)
- Batch minting and burning
- Individual token URI management
- Burn-for-mint functionality
- Owner-only minting

**Use Cases:**
- Game items
- Collectibles with quantities
- Multi-tier NFT systems

## ✨ Features

### Security Enhancements
- ✅ **ReentrancyGuard** protection on all payable functions
- ✅ Comprehensive input validation
- ✅ Clear error messages for better debugging
- ✅ Safe withdrawal pattern

### Gas Optimizations
- ✅ Removed unnecessary storage reads
- ✅ Optimized loop structures
- ✅ Efficient balance calculations
- ✅ Non-enumerable option for lower costs

### Functionality
- ✅ Reveal mechanism for hidden metadata
- ✅ Pausable contracts
- ✅ Configurable pricing
- ✅ Owner controls
- ✅ Batch operations (ERC1155)

## Installation

### Prerequisites
- Node.js (v14 or higher)
- npm or yarn
- Hardhat or Remix IDE

### Setup

1. Clone the repository:
```bash
git clone https://github.com/HashLips/hashlips_nft_contract.git
cd hashlips_nft_contract
```

2. Install dependencies (if using Hardhat):
```bash
npm install @openzeppelin/contracts
```

## Deployment

### Using Remix IDE

1. Go to [Remix IDE](https://remix.ethereum.org)
2. Create a new file in the `contracts` folder
3. Copy the contents of your chosen contract file
4. Compile the contract (Solidity compiler)
5. Deploy using your preferred network (Mainnet, Testnet, etc.)

### Using Hardhat

1. Create a `hardhat.config.js` file
2. Configure your network settings
3. Create a deployment script
4. Run: `npx hardhat run scripts/deploy.js --network <network>`

### Deployment Parameters

#### SimpleNft.sol
```solidity
constructor(
    string memory _name,        // e.g., "My NFT Collection"
    string memory _symbol,       // e.g., "MNFT"
    string memory _initBaseURI,  // e.g., "ipfs://QmYourHash/"
    string memory _initNotRevealedUri // Hidden metadata URI
)
```

#### SimpleNftLowerGas.sol
```solidity
// Update in constructor:
constructor() ERC721("Your Collection Name", "SYMBOL") {
    setHiddenMetadataUri("ipfs://__CID__/hidden.json");
}
```

#### SimpleNftErc1155.sol
```solidity
constructor() ERC1155("") {
    name = "Your Collection Name";
    symbol = "SYMBOL";
}
```

## Usage

### Minting NFTs

#### SimpleNft.sol / SimpleNftLowerGas.sol
```solidity
// Public mint (requires payment)
nftContract.mint(5); // Mints 5 NFTs

// Owner mint (free)
nftContract.mint(10); // Owner can mint without payment
```

#### SimpleNftErc1155.sol
```solidity
// Single token mint
nftContract.mint(recipient, tokenId, amount);

// Batch mint
uint256[] memory ids = new uint256[](2);
uint256[] memory amounts = new uint256[](2);
ids[0] = 1; amounts[0] = 10;
ids[1] = 2; amounts[1] = 5;
nftContract.mintBatch(recipient, ids, amounts);
```

### Owner Functions

```solidity
// Set mint price
setCost(0.1 ether);

// Set max mint per transaction
setmaxMintAmount(10); // or setMaxMintAmountPerTx for LowerGas

// Pause/unpause minting
pause(true);  // Pause
pause(false); // Unpause

// Reveal metadata
reveal(); // or setRevealed(true) for LowerGas

// Update base URI
setBaseURI("ipfs://NewHash/");

// Withdraw funds
withdraw();
```

## Security Considerations

### Before Deploying to Mainnet

1. **Audit the Code**: Have a professional security audit performed
2. **Test Thoroughly**: Deploy to testnets and test all functions
3. **Review Parameters**: Double-check all constructor parameters
4. **Remove HashLips Royalty**: If desired, remove the 5% royalty in `withdraw()` function
5. **Verify Ownership**: Ensure you're the contract owner after deployment
6. **Test Withdrawal**: Test the withdrawal function with small amounts first

### Security Features Implemented

- **ReentrancyGuard**: Prevents reentrancy attacks on mint and withdraw functions
- **Input Validation**: All functions validate inputs before execution
- **Access Control**: Owner-only functions are protected
- **Safe Transfers**: Uses OpenZeppelin's battle-tested transfer functions

### Known Limitations

- `walletOfOwner()` in `SimpleNftLowerGas.sol` can be gas-intensive for large collections
- ERC721Enumerable adds gas overhead but provides efficient enumeration
- Owner can mint unlimited tokens (by design)

## Gas Optimization

### Comparison

| Contract | Mint Cost (1 NFT) | Mint Cost (10 NFTs) | Enumerable |
|----------|------------------|---------------------|------------|
| SimpleNft.sol | ~100k gas | ~900k gas | ✅ Yes |
| SimpleNftLowerGas.sol | ~75k gas | ~650k gas | ❌ No |

### Tips for Lower Gas Costs

1. **Use SimpleNftLowerGas.sol** for large collections
2. **Batch mints** when possible (ERC1155)
3. **Optimize metadata** - use IPFS/Arweave for off-chain storage
4. **Consider lazy minting** for very large collections
5. **Use efficient token ID strategies** (sequential vs random)

## Contract Structure

```
contract/
├── SimpleNft.sol              # ERC721 with Enumerable
├── SimpleNft_flat.sol         # Flattened version (all dependencies)
├── SimpleNftLowerGas.sol       # Gas-optimized ERC721
├── SimpleNftErc1155.sol       # ERC1155 multi-token
└── SimpleNftErc1155_flat.sol  # Flattened version
```

**Flat Files**: The `_flat.sol` files contain all dependencies in a single file, useful for:
- Remix IDE deployment
- Etherscan verification
- Avoiding import issues

## Customization

### Removing HashLips Royalty

In both `SimpleNft.sol` and `SimpleNftLowerGas.sol`, modify the `withdraw()` function:

```solidity
function withdraw() public payable onlyOwner nonReentrant {
    // Remove the HashLips payment section
    // =============================================================================
    
    // Direct owner withdrawal
    (bool os, ) = payable(owner()).call{value: address(this).balance}("");
    require(os, "Owner payment failed");
}
```

### Adding Whitelist

Consider adding a whitelist mechanism for presale functionality. This would require additional state variables and functions.

## Additional Resources

- [OpenZeppelin Contracts Documentation](https://docs.openzeppelin.com/contracts)
- [ERC721 Standard](https://eips.ethereum.org/EIPS/eip-721)
- [ERC1155 Standard](https://eips.ethereum.org/EIPS/eip-1155)
- [Solidity Documentation](https://docs.soliditylang.org)

## Disclaimer

**IMPORTANT**: These contracts have been used to create tutorials and were created for educational purposes to teach people how to create smart contracts on the blockchain.

**Please review this code on your own before using any of the following code for production.**

HashLips will not be liable in any way for the use of the code. That being said, the code has been tested to the best of the developers' knowledge to work as intended.

### Recommendations

- ✅ Always get a professional audit before mainnet deployment
- ✅ Test extensively on testnets
- ✅ Start with small amounts
- ✅ Understand all functions before deployment
- ✅ Keep private keys secure
- ✅ Verify contract source code on Etherscan

## License

MIT License - see [LICENSE](LICENSE) file for details.

## Contributing

Contributions, issues, and feature requests are welcome! Feel free to check the [issues page](https://github.com/HashLips/hashlips_nft_contract/issues).

## Support

For support, join the HashLips Discord or Telegram channels listed above.
