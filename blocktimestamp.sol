//SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;


/*Block timestamp manipulation
Exploit
- Miners can manipulate block.timestamp with some constraints

Constraints
- it must be after the previous block.timestamp
- it cant be too far in the future
*/
contract Roulette{
	constructor() external payable{}

	function spin() public payable{
		require(msg.value >= 1 ether);
		//Malicious address will manipulate block timestamp to be divisible by 7, in order to receive the total balance of this contract
		if(block.timestamp % 7 = 0){
			(bool sent, ) = msg.sender.call{value: address(this).balance}("");
			require(sent, "Failed to send ether");
		}
	}
}