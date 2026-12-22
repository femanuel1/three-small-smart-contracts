// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract SavingsGroup {

    address public immutable owner;

    mapping(address => bool) public members;
    mapping(address => uint256) private balances;

    event MemberAdded(address indexed member);

    event Deposited(
        address indexed member,
        uint256 amount
    );

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner");
        _;
    }

    modifier onlyMember() {
        require(members[msg.sender], "Not a member");
        _;
    }

    function addMember(address member)
        external onlyOwner
    {
        require(member != address(0), "Invalid address");
        require(!members[member], "Already a member");

        members[member] = true;

        emit MemberAdded(member);
    }

    function deposit()
        external payable onlyMember
    {
        require(msg.value > 0, "Amount must be positive");

        balances[msg.sender] += msg.value;

        emit Deposited(msg.sender, msg.value);
    }

    function balanceOf(address member)
        external view returns (uint256)
    {
        return balances[member];
    }
}