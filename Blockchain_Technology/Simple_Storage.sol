// SPDX-License-Identifier: MIT 
pragma solidity ^0.8.20;

contract SimpleStorage {
    // 1. State variable to store the number
    uint256 private storedNumber;

    // 2. Constructor to initialize the number during deployment
    constructor(uint256 _initialNumber) {
        storedNumber = _initialNumber;
    }

    // 3. Function to update the stored number
    function setNumber(uint256 _newNumber) public {
        storedNumber = _newNumber;
    }

    // 4. Function to retrieve the stored number
    function getNumber() public view returns (uint256) {
        return storedNumber;
    }
}