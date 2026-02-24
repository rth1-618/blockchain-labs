//SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/utils/Pausable.sol";
import "@openzeppelin/contracts/access/AccessControl.sol";
contract Pizza is ERC20, Pausable, AccessControl {
    uint8 public constant decimal = 2;
    uint public constant initialSupply = 1000000;
    bytes32 public constant ADMIN = keccak256("ADMIN");
    bytes32 public constant CUSTOMER = keccak256("CUSTOMER");
    bytes32 public constant CHEF = keccak256("CHEF");
    bytes32 public constant DELIVERER = keccak256("DELIVERER");
    uint8 public constant DELIVER_PRICE = 2;
    uint8 public constant PIZZA_PRICE = 10;
    enum STATUS {
        ordered,
        prepared,
        delivered
    }
    enum PIZZA_TYPE {
        margherita,
        pepperoni,
        veggie
    }
    enum PIZZA_SIZE {
        small,
        medium,
        large
    }
    struct Order {
        PIZZA_TYPE pizzaType;
        PIZZA_SIZE pizzaSize;
        STATUS pizzaState;
        uint8 price;
    }
    mapping(address => Order) public orders;
    address public contractAddress;
    event orderPizza(address indexed customer, Order order);
    event preparePizza(address indexed chef, Order order);
    event deliverPizza(address indexed deliverer, Order order);
    constructor(
        address defaultAdmin,
        address adminAddress,
        address chefAddress,
        address customerAddress,
        address delivererAddress
    ) ERC20("PizzaCoin", "PI") {
        _mint(msg.sender, initialSupply * 10 ** decimals());
        contractAddress = address(this);
        _grantRole(DEFAULT_ADMIN_ROLE, defaultAdmin);
        // Explicitly grant ADMIN to the adminAddress
        _grantRole(ADMIN, adminAddress);
        // Set which admin controls role assignment (kept simple)
        _setRoleAdmin(CHEF, DEFAULT_ADMIN_ROLE);
        _setRoleAdmin(CUSTOMER, DEFAULT_ADMIN_ROLE);
        _setRoleAdmin(DELIVERER, DEFAULT_ADMIN_ROLE);
        // Assign initial roles
        _grantRole(CHEF, chefAddress);
        _grantRole(CUSTOMER, customerAddress);
        _grantRole(DELIVERER, delivererAddress);
    }
    function pause() public onlyRole(ADMIN) {
        _pause();
    }
    function unpause() public onlyRole(ADMIN) {
        _unpause();
    }
    function decimals() public pure override returns (uint8) {
        return decimal;
    }
    receive() external payable {
        revert();
    }
    // --- State modifiers requested by the PDF
    modifier pizzaOrdered(address _customer) {
        require(
            uint(orders[_customer].pizzaState) == 0,
            "pizza not in ordered state"
        );
        _;
    }
    modifier pizzaPrepared(address _customer) {
        require(
            uint(orders[_customer].pizzaState) == 1,
            "pizza not in prepared state"
        );
        _;
    }
    // --- Customer places order and pays into contract
    function ordered(
        PIZZA_TYPE _pizzaType,
        PIZZA_SIZE _pizzaSize
    ) public whenNotPaused onlyRole(CUSTOMER) {
        _createOrder(_pizzaType, _pizzaSize);
        _sendToContract(PIZZA_PRICE);
        emit orderPizza(msg.sender, orders[msg.sender]);
    }
    // --- Chef prepares and gets paid (minus delivery fee)
    function prepare(
        address _customer
    ) public whenNotPaused onlyRole(CHEF) pizzaOrdered(_customer) {
        orders[_customer].pizzaState = STATUS.prepared;
        _withdrawFromContract(orders[_customer].price - DELIVER_PRICE);
        emit preparePizza(msg.sender, orders[_customer]);
    }
    // --- Deliverer delivers and gets the delivery fee
    function deliver(
        address _customer
    ) public whenNotPaused onlyRole(DELIVERER) pizzaPrepared(_customer) {
        orders[_customer].pizzaState = STATUS.delivered;
        _withdrawFromContract(DELIVER_PRICE);
        emit deliverPizza(msg.sender, orders[_customer]);
    }
    function _createOrder(
        PIZZA_TYPE _pizzaType,
        PIZZA_SIZE _pizzaSize
    ) internal {
        orders[msg.sender].pizzaType = _pizzaType;
        orders[msg.sender].pizzaSize = _pizzaSize;
        orders[msg.sender].pizzaState = STATUS.ordered;
        orders[msg.sender].price = PIZZA_PRICE;
    }
    function _sendToContract(uint256 _amount) internal whenNotPaused {
        require(_amount <= balanceOf(msg.sender), "insufficient funds");
        transfer(address(this), _amount);
    }
    function _withdrawFromContract(uint256 _amount) internal whenNotPaused {
        require(_amount <= balanceOf(address(this)), "insufficient funds");
        (bool success, ) = contractAddress.call(
            abi.encodeWithSignature(
                "transfer(address,uint256)",
                msg.sender,
                _amount
            )
        );
        require(success, "call to transfer failed");
    }
}
