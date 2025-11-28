// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract TscBank {
    // Mapping to hold balances
    mapping(address => uint) private balances;

    // Function to view bank's total balance
    function getBalance() public view returns (uint) {
        return address(this).balance;
    }

    // Deposit function
    function deposit() public payable {
        balances[msg.sender] += msg.value;
    }

    // Withdraw function
    function withdraw(uint amount) public {
        require(balances[msg.sender] >= amount, "Insufficient funds");
        balances[msg.sender] -= amount;
        payable(msg.sender).transfer(amount);
    }

    // Function to check my own balance
    function getMyBalance() public view returns (uint) {
        return balances[msg.sender];
    }
}