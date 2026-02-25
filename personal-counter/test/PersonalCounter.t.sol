// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {PersonalCounter} from "../src/PersonalCounter.sol";

contract PersonalCounterTest is Test {

    PersonalCounter counter;

    address user1 = address(1);
    address user2 = address(2);

    function setUp() public {
        counter = new PersonalCounter();
    }

    function testIncrementWorks() public {
        vm.prank(user1);
        counter.increment();
        assertEq(counter.getCounter(user1), 1);
    }

    function testResetWorks() public {
        vm.startPrank(user1);
        counter.increment();
        counter.reset();
        assertEq(counter.getCounter(user1), 0);
        vm.stopPrank();
    }

    function testCannotResetAnotherUsersCounter() public {
        vm.prank(user1);
        counter.increment();

        vm.prank(user2);
        vm.expectRevert("Nothing to reset");
        counter.reset();
    }
}