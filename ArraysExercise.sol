// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ArraysExercise {
    // storage array initialized with numbers 1 through 10
    uint[] public numbers = [1,2,3,4,5,6,7,8,9,10];

    // address and timestamp storage arrays
    address[] public senders;
    uint[] public timestamps;

    /// @notice Return the full numbers array
    /// @return allNumbers The array of numbers
    function getNumbers() public view returns (uint[] memory allNumbers) {
        return numbers;
    }

    /// @notice Reset the numbers array to initial state [1..10]
    function resetNumbers() public {
        // clear the array
        delete numbers;
        // populate new values
        for (uint i = 1; i <= 10; i++) {
            numbers.push(i);
        }
    }

    /// @notice Append an array of uints to the numbers array
    /// @param _toAppend The array of uint values to append
    function appendToNumbers(uint[] calldata _toAppend) public {
        for (uint i = 0; i < _toAppend.length; i++) {
            numbers.push(_toAppend[i]);
        }
    }

    /// @notice Save the caller address and provided unix timestamp
    /// @param _unixTimestamp The unix timestamp to record
    function saveTimestamp(uint _unixTimestamp) public {
        senders.push(msg.sender);
        timestamps.push(_unixTimestamp);
    }

    /// @notice Return arrays of timestamps and senders where timestamp > Jan 1 2000
    /// @return filteredTimestamps The timestamps after 2000-01-01 00:00 UTC
    /// @return filteredSenders The corresponding senders for those timestamps
    function afterY2K() public view returns (uint[] memory filteredTimestamps, address[] memory filteredSenders) {
        uint cutoff = 946702800;  // Unix timestamp for Jan 1 2000 00:00 UTC
        // first count how many entries qualify
        uint count = 0;
        for (uint i = 0; i < timestamps.length; i++) {
            if (timestamps[i] > cutoff) {
                count++;
            }
        }
        // allocate memory arrays of that size
        filteredTimestamps = new uint[](count);
        filteredSenders = new address[](count);

        // fill them
        uint idx = 0;
        for (uint j = 0; j < timestamps.length; j++) {
            if (timestamps[j] > cutoff) {
                filteredTimestamps[idx] = timestamps[j];
                filteredSenders[idx] = senders[j];
                idx++;
            }
        }
        return (filteredTimestamps, filteredSenders);
    }

    /// @notice Reset the senders array
    function resetSenders() public {
        delete senders;
    }

    /// @notice Reset the timestamps array
    function resetTimestamps() public {
        delete timestamps;
    }
}
