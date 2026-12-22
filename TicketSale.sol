// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract TicketSale {

    uint256 public constant PRICE = 0.01 ether;

    uint256 public constant MAX_TICKETS = 2;

    uint256 public ticketsSold;

    mapping(address => uint256) public ticketsOwned;

    error SoldOut();

    error WrongAmount(
        uint256 expected,
        uint256 received
    );

    event TicketPurchased(
        address indexed buyer,
        uint256 ticketNumber
    );

    function buy() external payable {

        if (ticketsSold >= MAX_TICKETS) {
            revert SoldOut();
        }

        if (msg.value != PRICE) {
            revert WrongAmount(PRICE, msg.value);
        }

        ticketsSold++;

        ticketsOwned[msg.sender]++;

        emit TicketPurchased(
            msg.sender,
            ticketsSold
        );
    }
}