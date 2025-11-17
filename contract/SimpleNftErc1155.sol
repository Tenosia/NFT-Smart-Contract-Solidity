// SPDX-License-Identifier: MIT

// Amended by HashLips
/**
    !Disclaimer!
    
    These contracts have been used to create tutorials,
    and was created for the purpose to teach people
    how to create smart contracts on the blockchain.
    please review this code on your own before using any of
    the following code for production.
    The developer will not be responsible or liable for all loss or 
    damage whatsoever caused by you participating in any way in the 
    experimental code, whether putting money into the contract or 
    using the code for your own project.
*/

pragma solidity ^0.8.0;

import "@openzeppelin/contracts/token/ERC1155/ERC1155.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract NFT1155 is ERC1155, Ownable {
    
  string public name;
  string public symbol;

  mapping(uint256 => string) public tokenURI;

  constructor() ERC1155("") {
    name = "HashItems";
    symbol = "HASHITEMS";
  }

  function mint(address _to, uint256 _id, uint256 _amount) external onlyOwner {
    require(_to != address(0), "Cannot mint to zero address");
    require(_amount > 0, "Amount must be greater than 0");
    _mint(_to, _id, _amount, "");
  }

  function mintBatch(address _to, uint256[] memory _ids, uint256[] memory _amounts) external onlyOwner {
    require(_to != address(0), "Cannot mint to zero address");
    require(_ids.length == _amounts.length, "Arrays length mismatch");
    require(_ids.length > 0, "Arrays must not be empty");
    _mintBatch(_to, _ids, _amounts, "");
  }

  function burn(uint256 _id, uint256 _amount) external {
    require(_amount > 0, "Amount must be greater than 0");
    _burn(msg.sender, _id, _amount);
  }

  function burnBatch(uint256[] memory _ids, uint256[] memory _amounts) external {
    require(_ids.length == _amounts.length, "Arrays length mismatch");
    require(_ids.length > 0, "Arrays must not be empty");
    _burnBatch(msg.sender, _ids, _amounts);
  }

  function burnForMint(
    address _from, 
    uint256[] memory _burnIds, 
    uint256[] memory _burnAmounts, 
    uint256[] memory _mintIds, 
    uint256[] memory _mintAmounts
  ) external onlyOwner {
    require(_from != address(0), "Cannot burn from zero address");
    require(_burnIds.length == _burnAmounts.length, "Burn arrays length mismatch");
    require(_mintIds.length == _mintAmounts.length, "Mint arrays length mismatch");
    require(_burnIds.length > 0 && _mintIds.length > 0, "Arrays must not be empty");
    _burnBatch(_from, _burnIds, _burnAmounts);
    _mintBatch(_from, _mintIds, _mintAmounts, "");
  }

  function setURI(uint256 _id, string memory _uri) external onlyOwner {
    require(bytes(_uri).length > 0, "URI cannot be empty");
    tokenURI[_id] = _uri;
    emit URI(_uri, _id);
  }

  function uri(uint256 _id) public override view returns (string memory) {
    return tokenURI[_id];
  }

}
    
