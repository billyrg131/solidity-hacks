// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract KingOfEther{
	address public king;
	uint256 public balance;
	mapping(address=>uint) public balances;

	function claimThrone() external payable{
		require(msg.value>balance, "Pay more to beccome king");
		//Withdrawal fails, since Attack contract doesnt have a fallback function that receives ether 
		//Next sender wouldnt be able to send more ether than the contract balance and king state variable isnt set, causing denial of service
		//(bool _sent,) = king.call{value:balance}("");
		//require(sent, "Failed to send ether");

		//Preventative measures
		//Push and Pull
		balances[king] += balance;
		balance = msg.value;
		king = msg.value;
	}

	function withdraw() public{
		require(msg.sender != king, "Current king cant withdraw");

		uint256 amount = balances[msg.sender];
		balances[msg.sender] = 0;

		(bool sent,) = msg.sender.call{value:amount}("");
		require(sent, "Failed to send ether");
	}
}

contract Attack{
	//Malicious contract deposits more ether than the balance of KingOfEther contract to become current king. 
	function attack(KingOfEther _kingOfEther) public payable{
		_kingOfEther.claimThrone{value:msg.value}();
	}
}