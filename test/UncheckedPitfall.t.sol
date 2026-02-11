// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";
import "../src/UncheckedPitfall.sol";

contract UncheckedPitfallTest is Test {
    UncheckedPitfall token;

    address attacker = address(0xBEEF);
    address user1 = address(0x1);
    address user2 = address(0x2);

    function setUp() public {
        token = new UncheckedPitfall();
    }

    function testSimpleCounterOverflow() public {
        uint256 balanceBefore = token.balances(attacker);
        assertEq(balanceBefore, 0);

        vm.prank(attacker);
        token.simpleCounterBug();

        uint256 balanceAfter = token.balances(attacker);
        assertEq(balanceAfter, 500000 ether);
    }

    function testCounterOverflowInLoop() public {
        uint256 startValue = type(uint256).max - 3;

        vm.prank(attacker);
        uint256 result = token.exploitableLoop(startValue);

        assertEq(result, 0);
        assertEq(token.balances(attacker), 999999 ether);
    }

    function testDangerousDistributeSmallExploit() public {
        token.mint(attacker, 1000 ether);

        address[] memory recipients = new address[](5);
        recipients[0] = user1;
        recipients[1] = user2;
        recipients[2] = address(0x3);
        recipients[3] = address(0x4);
        recipients[4] = address(0x5);

        vm.prank(attacker);
        token.dangerousDistribute(recipients, 10 ether);

        assertEq(token.balances(user1), 10 ether);
        assertEq(token.balances(attacker), 950 ether);
    }

    function testUncheckedIncrementBehavior() public {
        uint256 counter = type(uint256).max;

        //This is dangerous
        unchecked {
            counter++; //It will overflow to 0
        }

        assertEq(counter, 0);
    }

    function testCheckedIncrementReverts() public {
        uint256 counter = type(uint256).max;

        vm.expectRevert();
        this.helperCheckedIncrement(counter);
    }

    function helperCheckedIncrement(uint256 value) external pure returns (uint256) {
        return value + 1;
    }

    function testUncheckedDoesNotRevert() public {
        uint256 unsafeCounter = type(uint256).max;

        //This is dangerous but it won't revert
        unchecked {
            unsafeCounter++; //// Unchecked arithmetic wraps around instead of reverting
        }
        assertEq(unsafeCounter, 0);
    }
}
