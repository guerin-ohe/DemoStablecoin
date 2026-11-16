// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import { BaseToken } from "contracts/BaseToken.sol";

contract Stablecoin is BaseToken {

    // blacklisted address
    mapping(address => bool) private _frozen;

    // events
    event AddressFrozen(address indexed account, bool frozen);

    // constructor
    constructor(
       string memory name_,
       string memory symbol_
    ) BaseToken(name_, symbol_) { }

    // freeze/unfreeze
    //
    function freeze(address account) external onlyMinter() {
        _frozen[account] = true;
        emit AddressFrozen(account, true);
    }

    function unfreeze(address account) external onlyMinter() {
        _frozen[account] = false;
        emit AddressFrozen(account, false);
    }

    function isFrozen(address account) external view returns (bool) {
        return _frozen[account];
    }

    /**
     * check if to and from adress are frozen before update
     */
    function _update(address from, address to, uint256 value)
        internal
        override
        whenNotPaused
    {
        if (from != address(0)) {
            require(!_frozen[from], "Stablecoin: sender frozen");
        }
        if (to != address(0)) {
            require(!_frozen[to], "Stablecoin: recipient frozen");
        }
        super._update(from, to, value);
    }
}
