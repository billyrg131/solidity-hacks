// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;
//Contract with zero code size
contract Target{
	function isContract(address account) public view returns(bool){
		uint256 size;
		assembly{
			size:= extCodeSize(account)
		}
		reeturn size > 0;
	}

	bool public pwned
	function protected() external{
		//Checks if contract has zero code size, thrws an error if false
		require(!isContract(msg.sender), "no contract is allowed");
		pwned = true;
	}
}

contract FailedAttack{
	//FailedAttack calls Target.protected() fn, an error is thrown 
	since Failed Attack has code size > 0
	function pwn(address _target) external{
		Target(_target).protected();
	}
}

contract Hack{
	bool public isContract;

	constructor(address _target){
		isContract = Target(_target).isContract(address(this));
		//If protected() fn is called in a constructor of another contract, the code size of Hack contract will be zero
		Target(_target).protected();
	}
}