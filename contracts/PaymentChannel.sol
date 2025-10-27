// contracts/PaymentChannel.sol
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract PaymentChannel {
    address public sender;
    address public receiver;
    uint256 public expiration;

    constructor(address _receiver, uint256 duration) payable {
        sender = msg.sender;
        receiver = _receiver;
        expiration = block.timestamp + duration;
    }

    function close() external {
        require(msg.sender == receiver, "not receiver");
        payable(receiver).transfer(address(this).balance);
    }
}
