// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract PersonalCounter {

    mapping(address => uint256) private counters;

    function increment() public {
        counters[msg.sender] += 1;
    }

    function reset() public {
        require(counters[msg.sender] > 0, "Nothing to reset");
        counters[msg.sender] = 0;
    }

    function getCounter(address user) public view returns (uint256) {
        return counters[user];
    }
}