//SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
contract MyToken is ERC20, Ownable {
    constructor(
        address initialOwner
    ) ERC20("MyToken", "MTK") Ownable(initialOwner) {}
    function mint(address to, uint256 amount) external onlyOwner {
        _mint(to, amount);
    }
}
contract ICO is Ownable {
    MyToken public token;
    uint256 public rate; // tokens per 1 ETH (simple fixed rate)
    constructor(address tokenAddress, uint256 _rate) Ownable(msg.sender) {
        token = MyToken(tokenAddress);
        rate = _rate;
    }
    // Receive ETH and record in contract balance; token transfer happens via transferToken()
    receive() external payable {}
    // Exchange: user sends ETH to the ICO contract, then owner transfers tokens (simpleflow).
    function exchange() external payable {
        require(msg.value > 0, "send ETH");
        // In a real ICO you’d automatically transfer tokens here.
        // For this exercise we keep it simple and demonstrate the flow.
    }
    // Owner sends tokens from owner’s balance to buyer (requires approve + allowance OR owner holding tokens)
    function transferToken(address to, uint256 tokenAmount) external onlyOwner {
        require(token.transfer(to, tokenAmount), "token transfer failed");
    }
    function withdraw() external onlyOwner {
        payable(owner()).transfer(address(this).balance);
    }
}
