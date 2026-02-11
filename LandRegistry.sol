pragma solidity ^0.8.0;

contract LandRegistry {

    struct Land {
        uint landId;
        string location;
        uint area;
        address owner;
        bool isRegistered;
    }

    mapping(uint => Land) public lands;

    event LandRegistered(uint landId, address owner);
    event OwnershipTransferred(uint landId, address oldOwner, address newOwner);

    function registerLand(
        uint _landId,
        string memory _location,
        uint _area
    ) public {

        require(!lands[_landId].isRegistered, "Land already registered");

        lands[_landId] = Land(
            _landId,
            _location,
            _area,
            msg.sender,
            true
        );

        emit LandRegistered(_landId, msg.sender);
    }

    function transferOwnership(uint _landId, address _newOwner) public {

        require(lands[_landId].isRegistered, "Land not registered");
        require(lands[_landId].owner == msg.sender, "Not the owner");

        address oldOwner = lands[_landId].owner;
        lands[_landId].owner = _newOwner;

        emit OwnershipTransferred(_landId, oldOwner, _newOwner);
    }

    function getLand(uint _landId) public view returns (
        uint, string memory, uint, address
    ) {
        require(lands[_landId].isRegistered, "Land not registered");

        Land memory l = lands[_landId];
        return (l.landId, l.location, l.area, l.owner);
    }
}
