// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

import { ERC20Burnable } from "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";
import { ERC20Pausable } from "@openzeppelin/contracts/token/ERC20/extensions/ERC20Pausable.sol";

// BaseContract : root implemntation
contract BaseToken is ERC20, Ownable, ERC20Burnable, ERC20Pausable {

   // events 
   event Deposit(address to, uint256 amount);
   event Withdraw(address from, uint256 amount);

   // constructor
   constructor(
       string memory name_,
       string memory symbol_
   ) ERC20(name_, symbol_) Ownable(msg.sender) { 
   }

    // update
    function _update(
        address from,
        address to,
        uint256 value
    ) internal virtual override(ERC20, ERC20Pausable) {
        super._update(from, to, value);
    }

    // checkOwner
    function checkOwner() public view returns (bool) {
        return (msg.sender == owner());
    }

    // pausable
    //
    
    // pause 
    function pause() public onlyOwner {
        _pause();
    }

    // unpause
    function unpause() public onlyOwner {
        _unpause();
    }

    // deposit/wirhdraw
    //

    // deposit
    function deposit(address to, uint256 amount) external onlyOwner {
       _mint(to, amount);
       emit Deposit(to, amount);
    }

    // withdraw
    function withdraw(address from, uint256 amount) external onlyOwner {
       _burn(from, amount);
       emit Withdraw(from, amount);
    }
}
