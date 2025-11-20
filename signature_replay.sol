// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;
//Signature replay attack
import "@openzepellin/contracts/cryptography/ECDSA.sol"

contract MultiSigWallet{
	using ECDSA for bytes32;
	address[2] public owners;
	mapping(bytes32=>bool) public executed;

	constructor(address[2] memory _owners) public{
		owners = _owners;
	}

	function deposit() external payable{}
	//Attacker uses same signature to call transfer() fn multiple times using signature replay attack
	function transfer(address _to, uint256 _amount, uint256 nonce, bytes[2] memory _sigs) external{
		//Adding nonce as part of the signature checks whether transaction was executed
		bytes32 txHash = getTxHash(_to, _amount, _nonce);
		require(!executed[txHash], "tx is executed");
		require(_checkSigs(_sigs, txHash), "Invalid signature");
		//Executed mapping is updated to true when a transcation is executed, prevents replay attack 
		executed[txHash] = true

		(boo sent, ) = msg.sender.call{value: _amount}("");
		require(sent, "Failed to send ether");
	}

	function getTxHash(address _to, uint256 _amount, uint256 nonce) public view returns(bytes){
		//Preventing replay attack on this contract deployed on a different address by adding the address of the contract 
		return keccak256(abi.encodePacked(address(this),_to, _amount, _nonce));
	}

	function _checkSigs(bytes[2] memory _sigs, bytes32 txHash) private view returns(bool){
		bytes32 ethSignedHash = txHash.toEthSignedMessageHash();

		for(uint i=0; i < _sigs.length; i++){
			address signer = ethSignedHash.recover(_sigs[i]);
			bool valid = signer == owners[i];

			if(!valid){
				return false;
			}
		}

		return true;
	}



}