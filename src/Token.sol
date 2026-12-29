// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

contract Token {
    string public name;
    string public symbol;
    uint256 TotalSupply;
    uint8 public decimals;

    mapping(address => uint256) balances;
    mapping(address => mapping(address => uint256)) allowances;

    event Transfer(address indexed from, address indexed to, uint256 amount);
    event Approval(address indexed owner, address indexed spender, uint256 tokens);

    error Token_InsufficientBalance(uint256 balance, uint256 needed);
    error Token_InvalidReceiver(address receiver);
    error Token_InvalidSpender(address spender);
    error Token_InsufficientAllowance(uint256 allowance, uint256 needed);

    constructor(
        string memory _name,
        string memory _symbol,
        uint256 _TotalSupply,
        uint8 _decimals
    ) {
        name = _name;
        symbol = _symbol;
        TotalSupply = _TotalSupply * 10 ** _decimals;
        decimals = _decimals;

        balances[msg.sender] = TotalSupply;
        emit Transfer(address(0), msg.sender, TotalSupply);
    }

    function totalSupply() external view returns (uint256) {
        return TotalSupply;
    }

    function balanceOf(address tokenOwner) external view returns (uint256) {
        return balances[tokenOwner];
    }

    function transfer(address to, uint256 tokens) external returns (bool) {
        if (to == address(0)) {
            revert Token_InvalidReceiver(to);
        }
        if (balances[msg.sender] < tokens) {
            revert Token_InsufficientBalance(balances[msg.sender], tokens);
        }

        balances[msg.sender] = balances[msg.sender] - tokens;
        balances[to] = balances[to] + tokens;

        emit Transfer(msg.sender, to, tokens);
        return true;
    }

    function approve(address spender, uint256 tokens) external returns (bool) {
        if (spender == address(0)) {
            revert Token_InvalidSpender(spender);
        }
        allowances[msg.sender][spender] = tokens;
        emit Approval(msg.sender, spender, tokens);
        return true;
    }

    function transferFrom(
        address from,
        address to,
        uint256 tokens
    ) external returns (bool) {
        if (to == address(0)) {
            revert Token_InvalidReceiver(to);
        }
        if (allowances[from][msg.sender] < tokens) {
            revert Token_InsufficientAllowance(allowances[from][msg.sender], tokens);
        }
        if (balances[from] < tokens) {
            revert Token_InsufficientBalance(balances[from], tokens);
        }

        allowances[from][msg.sender] = allowances[from][msg.sender] - tokens;
        balances[from] = balances[from] - tokens;
        balances[to] = balances[to] + tokens;

        emit Transfer(from, to, tokens);
        return true;
    }

    function allowance(
        address owner,
        address spender
    ) external view returns (uint256) {
        return allowances[owner][spender];
    }
}
