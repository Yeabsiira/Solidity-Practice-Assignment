// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {OwnerMessageBoard} from "../src/OwnerMessageBoard.sol";

contract OwnerMessageBoardTest is Test {

    OwnerMessageBoard board;

    address owner = address(this); // test contract deploys it
    address user = address(1);

    function setUp() public {
        board = new OwnerMessageBoard("Hello");
    }

    //  Owner can update
    function testOwnerCanUpdate() public {
        board.updateMessage("New Message");
        assertEq(board.getMessage(), "New Message");
    }

    //  Non-owner cannot update
    function testNonOwnerCannotUpdate() public {
        vm.prank(user);
        vm.expectRevert("Not owner");
        board.updateMessage("Hack Attempt");
    }

    // Event emitted correctly
    function testEventEmitted() public {
        vm.expectEmit(true, false, false, true);
        emit OwnerMessageBoard.MessageUpdated("Updated");

        board.updateMessage("Updated");
    }
}