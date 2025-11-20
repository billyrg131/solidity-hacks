// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;
//Phishing with tx.origin

contract Wallet{
	address public owner;

	constructor() public{
		owner == msg.sender;
	}

	function deposit() public payable{}

	function transfer(address payable _to, uint256 _amount) public {
		//require(tx.origin == owner, "Not owner");
		//Preventative measure - use msg.sender
		//msg.sender will point to the malicious address that called this contract
		//This will throw an error, as owner is set to the address that deployed the Wallet contract
		require(msg.sender == owner, "Not owner");
		(bool sent,) = msg.sender.call{value:_amount}("");
		require(sent, "Failed to send ether");
	}

	function getBalance() public view returns(uint256){
		return address(this).balance;
	}
}

contract Attack{
	address payable public owner;
	Wallet wallet;

	constructor(Wallet _wallet) public{
		wallet = Wallet(_wallet);
		owner = msg.sender;
	}

	function attack() public{
	//Attacker will trick user via tx.origin to call malicious contract in order to send ether
		wallet.transfer(owner, address(wallet).balance);
	}
}