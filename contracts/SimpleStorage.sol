// SPDX-License-Identifier: MIT

pragma solidity ^0.8.24;

contract SimpleStorage{

    address owner;
    uint256 number;

    function getNumber() public view returns(uint256){
        return number;
    }

    function setNumber(uint256 _number) public{
        number = _number;
    }

    function changeOwner(address _owner) public {
        owner = _owner;
    }

    function getOwner() public view returns(address){
        return owner;
    }
}