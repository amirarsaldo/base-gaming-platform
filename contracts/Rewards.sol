// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Rewards {
    mapping(address => uint256) public scores;
    mapping(address => uint256) public rewardBalance;

    event ScoreUpdated(address indexed player, uint256 newScore);
    event RewardMinted(address indexed player, uint256 amount);

    function updateScore(address player, uint256 score) external {
        scores[player] = score;
        emit ScoreUpdated(player, score);
    }

    function mintReward(address player, uint256 amount) external {
        rewardBalance[player] += amount;
        emit RewardMinted(player, amount);
    }

    function claimRewards() external {
        uint256 amount = rewardBalance[msg.sender];
        require(amount > 0, "No rewards to claim");
        rewardBalance[msg.sender] = 0;
        payable(msg.sender).transfer(amount);
    }

    receive() external payable {}
}
