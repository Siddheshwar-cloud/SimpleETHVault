// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract sendreceiveMoney {
    uint public balanceReceived;

    function deposit() external payable {
        balanceReceived += msg.value;
    }

    function getContractBalance() public view returns (uint) {
        return address(this).balance;
    }

    function withdrawAll() external {
        uint balance = address(this).balance;
        address payable to = payable(msg.sender);

        (bool success, ) = to.call{value: balance}("");
        require(success, "Transfer failed");
    }

    function withdrawToAddress(address payable to) external {
        uint balance = address(this).balance;

        (bool success, ) = to.call{value: balance}("");
        require(success, "Transfer failed");
    }
}
