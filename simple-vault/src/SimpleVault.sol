// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SimpleVault {

    mapping(address => uint256) private balances;

    // Deposit ETH
    function deposit() external payable {
        require(msg.value > 0, "Must send ETH");
        balances[msg.sender] += msg.value;
    }

    // Withdraw ETH
    function withdraw() external {
        uint256 amount = balances[msg.sender];
        require(amount > 0, "No balance");

        balances[msg.sender] = 0;

        (bool success, ) = msg.sender.call{value: amount}("");
        require(success, "Transfer failed");
    }

    // Check balance
    function getBalance(address user) external view returns (uint256) {
        return balances[user];
    }
}