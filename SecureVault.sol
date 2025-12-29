// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SecureVault {
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can withdraw");
        _;
    }

    function deposit() public payable {}

    function withdrawAll() public onlyOwner {
        payable(owner).transfer(address(this).balance);
    }
}
