// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./Rewards.sol";

contract GameItems {
    struct Item {
        uint256 id;
        string name;
        uint256 power;
        uint256 rarity;
        address owner;
    }

    uint256 public nextItemId;
    mapping(uint256 => Item) public items;

    event ItemCreated(uint256 indexed itemId, string name, address owner);
    event ItemTransferred(uint256 indexed itemId, address indexed from, address indexed to);

    function createItem(string memory name, uint256 power, uint256 rarity) external {
        items[nextItemId] = Item(nextItemId, name, power, rarity, msg.sender);
        emit ItemCreated(nextItemId, name, msg.sender);
        nextItemId++;
    }

    function transferItem(uint256 itemId, address to) external {
        Item storage item = items[itemId];
        require(item.owner == msg.sender, "Only owner can transfer");
        item.owner = to;
        emit ItemTransferred(itemId, msg.sender, to);
    }
}
