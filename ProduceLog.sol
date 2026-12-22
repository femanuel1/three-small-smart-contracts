// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract ProduceLog {

    address public immutable owner;

    struct Delivery {
        string farmer;
        uint256 kg;
        string grade;
        uint256 timestamp;
    }

    mapping(address => bool) public approvedCollectors;

    Delivery[] public deliveries;

    event CollectorApproved(address indexed collector);

    event DeliveryLogged(
        string farmer,
        uint256 kg,
        string grade,
        uint256 timestamp
    );

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner");
        _;
    }

    modifier onlyCollector() {
        require(
            approvedCollectors[msg.sender],
            "Collector not approved"
        );
        _;
    }

    function approveCollector(address collector)
        external onlyOwner
    {
        require(collector != address(0), "Invalid address");

        approvedCollectors[collector] = true;

        emit CollectorApproved(collector);
    }

    function addDelivery(
        string calldata farmer,
        uint256 kg,
        string calldata grade
    )
        external onlyCollector
    {
        require(kg > 0, "Weight must be positive");

        deliveries.push(
            Delivery(
                farmer,
                kg,
                grade,
                block.timestamp
            )
        );

        emit DeliveryLogged(
            farmer,
            kg,
            grade,
            block.timestamp
        );
    }

    function deliveryCount()
        external view returns (uint256)
    {
        return deliveries.length;
    }
}