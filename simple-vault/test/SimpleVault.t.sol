// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {SimpleVault} from "../src/SimpleVault.sol";

contract SimpleVaultTest is Test {

    SimpleVault vault;

    address user1 = address(1);

    function setUp() public {
        vault = new SimpleVault();
    }

    //  Deposit updates balance
    function testDepositUpdatesBalance() public {
        vm.deal(user1, 1 ether);

        vm.prank(user1);
        vault.deposit{value: 1 ether}();

        assertEq(vault.getBalance(user1), 1 ether);
    }

    //  Withdraw transfers ETH
    function testWithdrawTransfersETH() public {
        vm.deal(user1, 1 ether);

        vm.startPrank(user1);
        vault.deposit{value: 1 ether}();

        uint256 balanceBefore = user1.balance;

        vault.withdraw();

        uint256 balanceAfter = user1.balance;

        assertEq(balanceAfter, balanceBefore + 1 ether);
        assertEq(vault.getBalance(user1), 0);
        vm.stopPrank();
    }

    // Withdraw without balance reverts
    function testWithdrawWithoutBalanceReverts() public {
        vm.prank(user1);
        vm.expectRevert("No balance");
        vault.withdraw();
    }
}