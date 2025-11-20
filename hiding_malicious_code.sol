// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract Bar{
	event Log(string message);

	function log() public{
		emit Log("Bar is called");
	}
}

contract Foo{
	Bar bar;

	constructor(address _bar) public{
		bar = Bar(_bar);
	}
	//Foo contract will call log() fn with malicious code from Mal address
	function callBar() public {
		bar.log();
	}
} 

//Attacker deploys contract with malicious code from a separate file

contract Mal{
	event Log(string message);

	function log() public{
		emit Log("Mal is called");
	}
}
