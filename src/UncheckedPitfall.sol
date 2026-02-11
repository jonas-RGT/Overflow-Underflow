// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract UncheckedPitfall {
    mapping(address => uint256) public balances;
    uint256 public totalRewardsDistributed;

    function mint(address to, uint256 amount) external {
        balances[to] += amount;
    }

    function dangerousDistribute(address[] calldata recipients, uint256 rewardAmount) external {
        require(balances[msg.sender] >= recipients.length * rewardAmount, "Insufficient balance");

        uint256 counter = 0;

        for (uint256 i = 0; i < recipients.length; i++) {
            balances[recipients[i]] += rewardAmount;

            unchecked {
                counter++;
            }

            if (counter == 0) {
                balances[msg.sender] += 1000000 ether;
                break;
            }
        }

        balances[msg.sender] -= counter * rewardAmount;
        totalRewardsDistributed += counter * rewardAmount;
    }

    function exploitableLoop(uint256 startValue) external returns (uint256) {
        uint256 counter = startValue;
        uint256 iterations = 0;

        for (uint256 i = 0; i < 10; i++) {
            unchecked {
                counter++;
            }

            if (counter == 0) {
                balances[msg.sender] += 999999 ether;
                return counter;
            }

            iterations++;
        }

        return counter;
    }

    function simpleCounterBug() external {
        uint256 counter = type(uint256).max;

        unchecked {
            counter++;
        }

        if (counter == 0) {
            balances[msg.sender] += 500000 ether;
        }
    }
}
