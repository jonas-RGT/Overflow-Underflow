// SPDX-License-Identifier: MIT
pragma solidity ^0.7.0;

contract VulnerableToken {
    mapping(address => uint256) public balances;
    mapping(address => bool) public isAdmin;
    uint256 public totalSupply;

    constructor() {
        isAdmin[msg.sender] = true;
    }

    function mint(address to, uint256 amount) external {
        require(isAdmin[msg.sender], "Not admin");
        balances[to] += amount;
        totalSupply += amount;
    }

    function transfer(address to, uint256 amount) external {
        require(balances[msg.sender] - amount >= 0, "Insufficient balance");

        balances[msg.sender] -= amount;
        balances[to] += amount;
    }

    function batchTransfer(address[] calldata receivers, uint256 value) external {
        uint256 totalAmount = receivers.length * value;
        require(balances[msg.sender] >= totalAmount, "Insufficient balance");

        balances[msg.sender] -= totalAmount;
        for (uint256 i = 0; i < receivers.length; i++) {
            balances[receivers[i]] += value;
        }
    }
}
