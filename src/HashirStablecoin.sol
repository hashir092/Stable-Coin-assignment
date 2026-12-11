
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

contract HashirStablecoin is ERC20, Ownable {

    constructor(uint256 initialSupply)
        ERC20("Hashir Stablecoin", "HSC")
        Ownable(msg.sender)
    {
        _mint(msg.sender, initialSupply * 10 ** decimals());
    }

    // Only owner can mint new tokens
    function mint(address to, uint256 amount) public onlyOwner {
        _mint(to, amount);
    }

    // Users can burn their own tokens
    function burn(uint256 amount) public {
        _burn(msg.sender, amount);
    }
}
