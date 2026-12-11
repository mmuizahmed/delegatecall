# delegatecall()

Contract A runs Contract B's code with `delegatecall()`.
B's code writes into A's storage, and msg.sender stays the original caller.
This is the idea behind proxy contracts.

Run tests: `forge test`
