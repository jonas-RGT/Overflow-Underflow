// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SecureToken {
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
        //Proper balance check BEFORE attempting subtraction

        require(balances[msg.sender] >= amount, "Insufficient balance");

        balances[msg.sender] -= amount;
        balances[to] += amount;
    }

    function batchTransfer(address[] calldata receivers, uint256 value) external {
        //Check if multiplication would overflow before doing it
        require(receivers.length > 0, "No receivers");
        require(value == 0 || receivers.length <= type(uint256).max / value, "Multiplication overflow");

        uint256 totalAmount = receivers.length * value;

        //Proper balance check
        require(balances[msg.sender] >= totalAmount, "Insufficient balance");

        balances[msg.sender] -= totalAmount;

        for (uint256 i = 0; i < receivers.length; i++) {
            balances[receivers[i]] += value;
        }
    }
}
