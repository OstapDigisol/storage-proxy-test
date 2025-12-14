// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol";
import "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol";
import "@openzeppelin/contracts-upgradeable/proxy/utils/UUPSUpgradeable.sol";

import {OracleStorage} from "./OracleStorage.sol";

contract Oracle is Initializable, OwnableUpgradeable, UUPSUpgradeable {
    /// @custom:oz-upgrades-unsafe-allow constructor
    constructor() {
        _disableInitializers();
    }

    function initialize(address _owner) external initializer {
        require(_owner != address(0), InvalidOwnerAddress());

        __UUPSUpgradeable_init();
        __Ownable_init(_owner);
    }

    function setAssetTotalValue(
        string calldata assetId,
        string calldata totalValue
    ) external onlyOwner {
        _validateInput(assetId, totalValue);

        OracleStorage._getStorage().assetTotalValue[assetId] = totalValue;

        emit AssetValueUpdated(assetId, totalValue);
    }

    function setTestNumber(uint256 testNumber) external onlyOwner {
        OracleStorage._getStorage().test = testNumber;
    }

    function getAssetTotalValue(
        string calldata assetId
    ) external view returns (string memory) {
        return OracleStorage._getStorage().assetTotalValue[assetId];
    }

    function getTestNumber() external view returns (uint256) {
        return OracleStorage._getStorage().test;
    }

    /**
     * @notice Validates the input parameters for asset-related functions.
     * @param assetId The unique identifier of the asset.
     * @param value The value associated with the asset.
     */
    function _validateInput(
        string calldata assetId,
        string calldata value
    ) internal pure {
        require(bytes(assetId).length != 0, InvalidAssetId());
        require(bytes(value).length != 0, InvalidValue());
    }

    /**
     * @notice Authorizes the contract upgrade only to the owner (Factory Manager/Admin).
     * @dev Correctly overrides the function from UUPSUpgradeable.
     */
    function _authorizeUpgrade(
        address newImplementation
    ) internal view override onlyOwner {
        // Only the owner (Factory Manager/Admin) can update the contract logic.
    }
}
