// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

// my token 
contract MyToken {
    string public token = "MY TOKEN";
    string public name = "TYTK";
    uint8 public decimal = 18;
    uint256 public totalSupply;

    mapping (address => uint256) public balanceOf;
    mapping (address => mapping (address => uint256)) public allowance;

    event Transfer(address indexed owner, address indexed to, uint256 amount);
    event Approve(address indexed owner, address indexed _spender, uint amount);

    constructor (uint256 _totalAmount) {
        totalSupply = _totalAmount * 10 ** decimal;
        balanceOf[msg.sender] = totalSupply;
    }

    function transfer (address to, uint256 _amount) public returns (bool) {
        require(balanceOf[msg.sender] >= _amount, "Balance not enough");
        balanceOf[msg.sender] -= _amount;
        balanceOf[to]  += _amount;

        emit Transfer(msg.sender, to, _amount);

        return true;
    }

    function approve(address spender, uint256 _amount ) public returns (bool) {
           require(balanceOf[msg.sender] >= _amount, "Balance not enough");
           allowance[msg.sender][spender] += _amount; 

           emit Approve(msg.sender, spender, _amount);

           return true;
    }

    function transferFrom(address from, address to, uint256 _amount) public returns (bool) {
        require(allowance[from][msg.sender] >= _amount, "Your allowance exceed");
        allowance[from][msg.sender] -= _amount;
        balanceOf[from] -= _amount;
        balanceOf[to] += _amount;

        emit Transfer(from, to, _amount);


        return true;  

    }
}