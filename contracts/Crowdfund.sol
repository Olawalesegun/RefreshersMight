// SPDX-License-Identifier: MIT

pragma solidity ^0.8.17;

import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";

contract Crowdfund {

    uint256 public minimumUsd = 0.001 * (10 ** 18);

    mapping(address => uint256) public balances;

    function sendEth() public payable {
        // ETH-USD : 0x694AA1769357215DE4FAC081bf1f309aDC325306
        require(getConversionRate(msg.value) >= minimumUsd, "Insuficient ETH sent");
    }

    function withdrawEth() public{}

    function getPrice() public view returns (uint256) {
        AggregatorV3Interface priceFeed = AggregatorV3Interface(0x694AA1769357215DE4FAC081bf1f309aDC325306);
        (,int256 price,,,) = priceFeed.latestRoundData();

        return uint256 (price); 
        // price will be returned in 8 decimal that is 1e8, 
        //so this needs to be converted to 1e18 by multiplying with 1e10
    }

    function getConversionRate(uint256 ethAmount) public view returns(uint256){

       uint256 ethPrice = getPrice();
       uint256 usdAmount = (uint256 (ethPrice) * 1e10 * ethAmount) / 1e18;

       // so ethPrice is in 1e8, when multiplied by 1e10, it becomes 1e18
       // when multiplied by ethAmount i.e amount in 1e18, 
       // it becomes 1e36, so we need divide by 1e18 2 get 1e18

       return usdAmount;
    }

    function getVersion() public view returns (uint256){
        return AggregatorV3Interface(0x694AA1769357215DE4FAC081bf1f309aDC325306).version();
    }
}