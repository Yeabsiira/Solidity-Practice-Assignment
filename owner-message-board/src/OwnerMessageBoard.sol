// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract OwnerMessageBoard {

    address public owner;
    string private message;

    event MessageUpdated(string newMessage);

    constructor(string memory initialMessage) {
        owner = msg.sender;
        message = initialMessage;
    }

    function updateMessage(string memory newMessage) external {
        require(msg.sender == owner, "Not owner");
        message = newMessage;
        emit MessageUpdated(newMessage);
    }

    function getMessage() external view returns (string memory) {
        return message;
    }
}