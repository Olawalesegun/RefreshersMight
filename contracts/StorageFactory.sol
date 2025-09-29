// SPDX-License-Identifier: MIT

pragma solidity ^0.8.24;

import "./SimpleStorage.sol";

contract StorageFactory {

    SimpleStorage[] public storageList;

    function create()public{
        SimpleStorage simStorage = new SimpleStorage();
        storageList.push(simStorage);
    }
}