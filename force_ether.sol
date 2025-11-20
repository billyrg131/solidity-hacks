// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract EtherGame {
    uint256 public constant TARGET_AMOUNT = 7 ether;
    address public winner;
    uint256 public balance;

    function deposit() public payable {
        require(msg.value == 1 ether, "You can only send 1 Ether");
        //uint256 balance = address(this).balance;
        //Prevent usage of address(this).balance when sending ether
        //This prevents malicious contract from updating the value of balance state variable using selfdestruct
        balance += msg.value;
        require(balance <= TARGET_AMOUNT, "Game is over");

        if (balance == TARGET_AMOUNT) {
            winner = msg.sender;
        }
    }

    function claimReward() public {
        require(msg.sender == winner, "Not winner");

        (bool sent,) = msg.sender.call{value: address(this).balance}("");
        require(sent, "Failed to send Ether");
    }
}

contract Attack {
    EtherGame etherGame;

    constructor(EtherGame _etherGame) {
        etherGame = EtherGame(_etherGame);
    }

    function attack() public payable {
        // You can simply break the game by sending ether so that
        // the game balance >= 7 ether

        //Malicious contract uses self-destruct to forcefully send 5 ether to EtherGame cocntract.
        //The current balance in EtherGame will be 7 ether and any address that sends 1 ether greater than targetAmount 
        //to EtherGame will likely fail(hence no winner is set, as balance remains in EtherGame)
        
        // cast address to payable
        address payable addr = payable(address(etherGame));
        selfdestruct(addr);
    }
}


