// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

interface IERC20 {
    function totalSupply() external view returns (uint256);
    function balanceOf(address account) external view returns (uint256 balance);
    function transfer(
        address recipient,
        uint256 amount
    ) external returns (bool success);
    function allowance(
        address owner,
        address spender
    ) external view returns (uint256 remaining);
    function approve(
        address spender,
        uint256 amount
    ) external returns (bool success);
    function transferFrom(
        address sender,
        address recipient,
        uint256 amount
    ) external returns (bool success);
}

contract ERC20 is IERC20 {
    // state variables
    string public name;
    string public symbol;
    uint256 public totalSupply;
    uint8 public decimals;


    mapping(address account => uint256 balance) public balanceOf;
    mapping(address owner => mapping(address spender => uint256 amount))
        public allowance;

    // events to emit
    /**
        Transfer event is triggered when tokens are transferred
     */
    event Transfer(address indexed from, address indexed to, uint256 value);
    /**
        Approval event is triggered on any successful call to approve
     */
    event Approval(
        address indexed owner,
        address indexed spender,
        uint256 value
    );

    constructor(
        string memory _name,
        string memory _symbol,
        uint8 _decimals
    ) {
        require(bytes(_name).length > 0, "ERC20: name cannot be empty");
        require(bytes(_symbol).length > 0, "ERC20: symbol cannot be empty");
        name = _name;
        symbol = _symbol;
        decimals = _decimals;
    }

    function transfer(
        address _recipient,
        uint256 _amount
    ) external returns (bool success) {
        require(_recipient != address(0), "ERC20: transfer to zero address");
        require(balanceOf[msg.sender] >= _amount, "ERC20: insufficient balance");
        balanceOf[msg.sender] -= _amount;
        balanceOf[_recipient] += _amount;
        emit Transfer(msg.sender, _recipient, _amount);
        return true;
    }

    function approve(
        address _spender,
        uint256 _amount
    ) external returns (bool success) {
        require(_spender != address(0), "ERC20: approve to zero address");
        allowance[msg.sender][_spender] = _amount;
        emit Approval(msg.sender, _spender, _amount);
        return true;
    }

    function transferFrom(
        address _sender,
        address _recipient,
        uint256 _amount
    ) external returns (bool success) {
         require(_sender != address(0), "ERC20: transfer from zero address");
        require(_recipient != address(0), "ERC20: transfer to zero address");
        require(balanceOf[_sender] >= _amount, "ERC20: insufficient balance");
        require(allowance[_sender][msg.sender] >= _amount, "ERC20: allowance exceeded");

        require(_amount <= balanceOf[_sender]);    
        require(_amount <= allowance[_sender][msg.sender]);
        allowance[_sender][msg.sender] -= _amount;
        balanceOf[_sender] -= _amount;
        balanceOf[_recipient] += _amount;
        emit Transfer(_sender, _recipient, _amount);
        return true;
    }

    function _mint(address _to, uint256 _amount) internal {
                require(_to != address(0), "ERC20: mint to zero address");

        balanceOf[_to] += _amount;
        totalSupply += _amount;
        emit Transfer(address(0), _to, _amount);
    }

    function _burn(address _from, uint256 _amount) internal {
        require(_from != address(0), "ERC20: burn from zero address");
        require(balanceOf[_from] >= _amount, "ERC20: burn amount exceeds balance");
        balanceOf[_from] -= _amount;
        totalSupply -= _amount;
        emit Transfer(_from, address(0), _amount);
    }

    function mint(address _to, uint256 _amount) external {
        _mint(_to, _amount);
    }

    function burn(address _from, uint256 _amount) external {
        _burn(_from, _amount);
    }
}
