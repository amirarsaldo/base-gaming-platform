// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IGameItems {
    function transferItem(uint256 itemId, address to) external;
}

contract Marketplace {
    struct Listing {
        uint256 itemId;
        address seller;
        uint256 price;
        bool active;
    }

    IGameItems public gameItems;
    uint256 public nextListingId;
    mapping(uint256 => Listing) public listings;

    event ItemListed(uint256 indexed listingId, uint256 indexed itemId, address seller, uint256 price);
    event ItemSold(uint256 indexed listingId, uint256 indexed itemId, address buyer, uint256 price);

    constructor(address gameItemsAddress) {
        gameItems = IGameItems(gameItemsAddress);
    }

    function listItem(uint256 itemId, uint256 price) external {
        listings[nextListingId] = Listing(itemId, msg.sender, price, true);
        emit ItemListed(nextListingId, itemId, msg.sender, price);
        nextListingId++;
    }

    function buyItem(uint256 listingId) external payable {
        Listing storage listing = listings[listingId];
        require(listing.active, "Listing not active");
        require(msg.value == listing.price, "Incorrect payment amount");

        listing.active = false;
        payable(listing.seller).transfer(msg.value);
        gameItems.transferItem(listing.itemId, msg.sender);
        emit ItemSold(listingId, listing.itemId, msg.sender, listing.price);
    }
}
