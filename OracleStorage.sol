// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @notice Storage layout for the OneAssetOracle contract
library OracleStorage {
    /// @notice The storage layout
    struct Storage {
        uint256 test;
        mapping(string assetId => string value) assetTotalValue;
    }

    // Dedicated storage slot for the layout of the OneAssetOracle contract
    // keccak256(abi.encode(uint256(keccak256("%storage.OracleStorage%")) - 1)) & ~bytes32(uint256(0xff));
    bytes32 private constant _STORAGE_SLOT =
        0x17a14cd6b9967480b0f7e818e9d7364904568bb61dd318b902408e026d371b00;

    /// @notice Returns the storage layout
    function _getStorage() internal pure returns (Storage storage $) {
        assembly {
            // solhint-disable-line no-inline-assembly
            $.slot := _STORAGE_SLOT
        }
    }
}
