// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";
import "../src/SecureToken.sol";

contract SecureTokenTest is Test {
    SecureToken token;

    address attacker = address(0xBEEF);
    address receiver1 = address(0x1);
    address receiver2 = address(0x2);

    function setUp() public {
        token = new SecureToken();
    }

    function testTransferUnderflowReverts() public {
        // Attacker has 0 tokens
        assertEq(token.balances(attacker), 0);

        // Attempt to transfer 1 token with 0 balance
        vm.prank(attacker);
        vm.expectRevert("Insufficient balance");
        token.transfer(receiver1, 1);

        // Verify balances unchanged
        assertEq(token.balances(attacker), 0);
        assertEq(token.balances(receiver1), 0);
    }

    function testTransferInsufficientBalanceReverts() public {
        // Give attacker 50 tokens
        token.mint(attacker, 50);

        // Attempt to transfer 100 tokens (more than balance)
        vm.prank(attacker);
        vm.expectRevert("Insufficient balance");
        token.transfer(receiver1, 100);

        // Verify balances unchanged
        assertEq(token.balances(attacker), 50);
        assertEq(token.balances(receiver1), 0);
    }

    function testBatchTransferOverflowReverts() public {
        // Give attacker 20 tokens
        token.mint(attacker, 20);

        address[] memory receivers = new address[](2);
        receivers[0] = receiver1;
        receivers[1] = receiver2;

        uint256 value = (type(uint256).max / 2) + 1 + 10;

        vm.prank(attacker);
        vm.expectRevert("Multiplication overflow");
        token.batchTransfer(receivers, value);

        // Verify balances unchanged
        assertEq(token.balances(attacker), 20);
        assertEq(token.balances(receiver1), 0);
        assertEq(token.balances(receiver2), 0);
    }

    function testBatchTransferInsufficientBalanceReverts() public {
        // Give attacker 20 tokens
        token.mint(attacker, 20);

        address[] memory receivers = new address[](2);
        receivers[0] = receiver1;
        receivers[1] = receiver2;

        // Attempt to send 15 tokens to each (30 total, but only have 20)
        vm.prank(attacker);
        vm.expectRevert("Insufficient balance");
        token.batchTransfer(receivers, 15);

        // Verify balances unchanged
        assertEq(token.balances(attacker), 20);
        assertEq(token.balances(receiver1), 0);
        assertEq(token.balances(receiver2), 0);
    }

    function testBatchTransferMaxValueOverflowReverts() public {
        // Give attacker maximum tokens
        token.mint(attacker, type(uint256).max);

        address[] memory receivers = new address[](2);
        receivers[0] = receiver1;
        receivers[1] = receiver2;

        uint256 value = type(uint256).max;

        vm.prank(attacker);
        vm.expectRevert("Multiplication overflow");
        token.batchTransfer(receivers, value);
    }

    function testNormalTransferWorks() public {
        // Give attacker 100 tokens
        token.mint(attacker, 100);

        // Transfer 30 tokens to receiver1
        vm.prank(attacker);
        token.transfer(receiver1, 30);

        // Verify balances are correct
        assertEq(token.balances(attacker), 70);
        assertEq(token.balances(receiver1), 30);

        // Transfer another 20 to receiver2
        vm.prank(attacker);
        token.transfer(receiver2, 20);

        assertEq(token.balances(attacker), 50);
        assertEq(token.balances(receiver2), 20);
    }

    function testNormalBatchTransferWorks() public {
        // Give attacker 100 tokens
        token.mint(attacker, 100);

        address[] memory receivers = new address[](3);
        receivers[0] = receiver1;
        receivers[1] = receiver2;
        receivers[2] = address(0x3);

        // Send 20 tokens to each (60 total)
        vm.prank(attacker);
        token.batchTransfer(receivers, 20);

        // Verify all balances are correct
        assertEq(token.balances(attacker), 40);
        assertEq(token.balances(receiver1), 20);
        assertEq(token.balances(receiver2), 20);
        assertEq(token.balances(address(0x3)), 20);
    }

    function testTransferEntireBalance() public {
        // Give attacker 50 tokens
        token.mint(attacker, 50);

        // Transfer entire balance
        vm.prank(attacker);
        token.transfer(receiver1, 50);

        assertEq(token.balances(attacker), 0);
        assertEq(token.balances(receiver1), 50);
    }

    function testBatchTransferEntireBalance() public {
        // Give attacker 100 tokens
        token.mint(attacker, 100);

        address[] memory receivers = new address[](4);
        receivers[0] = receiver1;
        receivers[1] = receiver2;
        receivers[2] = address(0x3);
        receivers[3] = address(0x4);

        // Send 25 tokens to each
        vm.prank(attacker);
        token.batchTransfer(receivers, 25);

        assertEq(token.balances(attacker), 0);
        assertEq(token.balances(receiver1), 25);
        assertEq(token.balances(receiver2), 25);
        assertEq(token.balances(address(0x3)), 25);
        assertEq(token.balances(address(0x4)), 25);
    }

    function testMultipleTransfers() public {
        // Give tokens to multiple users
        token.mint(attacker, 100);
        token.mint(receiver1, 50);

        // Attacker transfers to receiver2
        vm.prank(attacker);
        token.transfer(receiver2, 30);

        // Receiver1 transfers to receiver2
        vm.prank(receiver1);
        token.transfer(receiver2, 20);

        // Verify final balances
        assertEq(token.balances(attacker), 70);
        assertEq(token.balances(receiver1), 30);
        assertEq(token.balances(receiver2), 50);
    }

    function testBatchTransferWithZeroValue() public {
        token.mint(attacker, 100);

        address[] memory receivers = new address[](2);
        receivers[0] = receiver1;
        receivers[1] = receiver2;

        // Send 0 tokens to each
        vm.prank(attacker);
        token.batchTransfer(receivers, 0);

        // Balances should be unchanged
        assertEq(token.balances(attacker), 100);
        assertEq(token.balances(receiver1), 0);
        assertEq(token.balances(receiver2), 0);
    }

    function testBatchTransferWithSingleReceiver() public {
        token.mint(attacker, 100);

        address[] memory receivers = new address[](1);
        receivers[0] = receiver1;

        vm.prank(attacker);
        token.batchTransfer(receivers, 50);

        assertEq(token.balances(attacker), 50);
        assertEq(token.balances(receiver1), 50);
    }
}
