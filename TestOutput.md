Ran 6 tests for test/UncheckedPitfall.t.sol:UncheckedPitfallTest
[PASS] testCheckedIncrementReverts() (gas: 3801)
Traces:
  [3801] UncheckedPitfallTest::testCheckedIncrementReverts()
    ├─ [0] VM::expectRevert(custom error 0xf4844814)
    │   └─ ← [Return]
    ├─ [399] UncheckedPitfallTest::helperCheckedIncrement(115792089237316195423570985008687907853269984665640564039457584007913129639935 [1.157e77]) [staticcall]
    │   └─ ← [Revert] panic: arithmetic underflow or overflow (0x11)
    └─ ← [Stop]

[PASS] testCounterOverflowInLoop() (gas: 34554)
Traces:
  [34554] UncheckedPitfallTest::testCounterOverflowInLoop()
    ├─ [0] VM::prank(0x000000000000000000000000000000000000bEEF)
    │   └─ ← [Return]
    ├─ [23168] UncheckedPitfall::exploitableLoop(115792089237316195423570985008687907853269984665640564039457584007913129639932 [1.157e77])
    │   └─ ← [Return] 0
    ├─ [485] UncheckedPitfall::balances(0x000000000000000000000000000000000000bEEF) [staticcall]
    │   └─ ← [Return] 999999000000000000000000 [9.999e23]
    └─ ← [Stop]

[PASS] testDangerousDistributeSmallExploit() (gas: 177647)
Traces:
  [177647] UncheckedPitfallTest::testDangerousDistributeSmallExploit()
    ├─ [22616] UncheckedPitfall::mint(0x000000000000000000000000000000000000bEEF, 1000000000000000000000 [1e21])
    │   └─ ← [Stop]
    ├─ [0] VM::prank(0x000000000000000000000000000000000000bEEF)
    │   └─ ← [Return]
    ├─ [136534] UncheckedPitfall::dangerousDistribute([0x0000000000000000000000000000000000000001, 0x0000000000000000000000000000000000000002, 0x0000000000000000000000000000000000000003, 0x0000000000000000000000000000000000000004, 0x0000000000000000000000000000000000000005], 10000000000000000000 [1e19])
    │   └─ ← [Stop]
    ├─ [485] UncheckedPitfall::balances(ECRecover: [0x0000000000000000000000000000000000000001]) [staticcall]
    │   └─ ← [Return] 10000000000000000000 [1e19]
    ├─ [485] UncheckedPitfall::balances(0x000000000000000000000000000000000000bEEF) [staticcall]
    │   └─ ← [Return] 950000000000000000000 [9.5e20]
    └─ ← [Stop]

[PASS] testSimpleCounterOverflow() (gas: 34893)
Traces:
  [34893] UncheckedPitfallTest::testSimpleCounterOverflow()
    ├─ [2485] UncheckedPitfall::balances(0x000000000000000000000000000000000000bEEF) [staticcall]
    │   └─ ← [Return] 0
    ├─ [0] VM::prank(0x000000000000000000000000000000000000bEEF)
    │   └─ ← [Return]
    ├─ [20464] UncheckedPitfall::simpleCounterBug()
    │   └─ ← [Stop]
    ├─ [485] UncheckedPitfall::balances(0x000000000000000000000000000000000000bEEF) [staticcall]
    │   └─ ← [Return] 500000000000000000000000 [5e23]
    └─ ← [Stop]

[PASS] testUncheckedDoesNotRevert() (gas: 270)
Traces:
  [270] UncheckedPitfallTest::testUncheckedDoesNotRevert()
    └─ ← [Stop]

[PASS] testUncheckedIncrementBehavior() (gas: 249)
Traces:
  [249] UncheckedPitfallTest::testUncheckedIncrementBehavior()
    └─ ← [Stop]

Suite result: ok. 6 passed; 0 failed; 0 skipped; finished in 7.01ms (2.85ms CPU time)

Ran 2 tests for test/VulnerableToken.t.sol:VulnerableTokenTest
[PASS] testBatchTransferOverflow() (gas: 93908)
Traces:
  [113808] VulnerableTokenTest::testBatchTransferOverflow()
    ├─ [46780] VulnerableToken::mint(0x000000000000000000000000000000000000bEEF, 20)
    │   └─ ← [Stop]
    ├─ [0] VM::prank(0x000000000000000000000000000000000000bEEF)
    │   └─ ← [Return]
    ├─ [45610] VulnerableToken::batchTransfer([0x0000000000000000000000000000000000000001, 0x0000000000000000000000000000000000000002], 57896044618658097711785492504343953926634992332820282019728792003956564819978 [5.789e76])
    │   └─ ← [Stop]
    ├─ [449] VulnerableToken::balances(ECRecover: [0x0000000000000000000000000000000000000001]) [staticcall]
    │   └─ ← [Return] 57896044618658097711785492504343953926634992332820282019728792003956564819978 [5.789e76]
    ├─ [449] VulnerableToken::balances(SHA-256: [0x0000000000000000000000000000000000000002]) [staticcall]
    │   └─ ← [Return] 57896044618658097711785492504343953926634992332820282019728792003956564819978 [5.789e76]
    ├─ [449] VulnerableToken::balances(ECRecover: [0x0000000000000000000000000000000000000001]) [staticcall]
    │   └─ ← [Return] 57896044618658097711785492504343953926634992332820282019728792003956564819978 [5.789e76]
    ├─ [449] VulnerableToken::balances(SHA-256: [0x0000000000000000000000000000000000000002]) [staticcall]
    │   └─ ← [Return] 57896044618658097711785492504343953926634992332820282019728792003956564819978 [5.789e76]
    ├─ [449] VulnerableToken::balances(0x000000000000000000000000000000000000bEEF) [staticcall]
    │   └─ ← [Return] 0
    └─ ← [Stop]

[PASS] testTransferUnderflow() (gas: 60538)
Traces:
  [60538] VulnerableTokenTest::testTransferUnderflow()
    ├─ [2449] VulnerableToken::balances(0x000000000000000000000000000000000000bEEF) [staticcall]
    │   └─ ← [Return] 0
    ├─ [0] VM::prank(0x000000000000000000000000000000000000bEEF)
    │   └─ ← [Return]
    ├─ [42698] VulnerableToken::transfer(ECRecover: [0x0000000000000000000000000000000000000001], 1)
    │   └─ ← [Stop]
    ├─ [449] VulnerableToken::balances(0x000000000000000000000000000000000000bEEF) [staticcall]
    │   └─ ← [Return] 115792089237316195423570985008687907853269984665640564039457584007913129639935 [1.157e77]
    ├─ [449] VulnerableToken::balances(ECRecover: [0x0000000000000000000000000000000000000001]) [staticcall]
    │   └─ ← [Return] 1
    └─ ← [Stop]

Suite result: ok. 2 passed; 0 failed; 0 skipped; finished in 1.56ms (728.80µs CPU time)

Ran 12 tests for test/SecureToken.t.sol:SecureTokenTest
[PASS] testBatchTransferEntireBalance() (gas: 140533)
Traces:
  [160433] SecureTokenTest::testBatchTransferEntireBalance()
    ├─ [47054] SecureToken::mint(0x000000000000000000000000000000000000bEEF, 100)
    │   └─ ← [Stop]
    ├─ [0] VM::prank(0x000000000000000000000000000000000000bEEF)
    │   └─ ← [Return]
    ├─ [91573] SecureToken::batchTransfer([0x0000000000000000000000000000000000000001, 0x0000000000000000000000000000000000000002, 0x0000000000000000000000000000000000000003, 0x0000000000000000000000000000000000000004], 25)
    │   └─ ← [Stop]
    ├─ [530] SecureToken::balances(0x000000000000000000000000000000000000bEEF) [staticcall]
    │   └─ ← [Return] 0
    ├─ [530] SecureToken::balances(ECRecover: [0x0000000000000000000000000000000000000001]) [staticcall]
    │   └─ ← [Return] 25
    ├─ [530] SecureToken::balances(SHA-256: [0x0000000000000000000000000000000000000002]) [staticcall]
    │   └─ ← [Return] 25
    ├─ [530] SecureToken::balances(RIPEMD-160: [0x0000000000000000000000000000000000000003]) [staticcall]
    │   └─ ← [Return] 25
    ├─ [530] SecureToken::balances(Identity: [0x0000000000000000000000000000000000000004]) [staticcall]
    │   └─ ← [Return] 25
    └─ ← [Stop]

[PASS] testBatchTransferInsufficientBalanceReverts() (gas: 71760)
Traces:
  [71760] SecureTokenTest::testBatchTransferInsufficientBalanceReverts()
    ├─ [47054] SecureToken::mint(0x000000000000000000000000000000000000bEEF, 20)
    │   └─ ← [Stop]
    ├─ [0] VM::prank(0x000000000000000000000000000000000000bEEF)
    │   └─ ← [Return]
    ├─ [0] VM::expectRevert(custom error 0xf28dceb3:  ¶Insufficient balance)
    │   └─ ← [Return]
    ├─ [999] SecureToken::batchTransfer([0x0000000000000000000000000000000000000001, 0x0000000000000000000000000000000000000002], 15)
    │   └─ ← [Revert] Insufficient balance
    ├─ [530] SecureToken::balances(0x000000000000000000000000000000000000bEEF) [staticcall]
    │   └─ ← [Return] 20
    ├─ [2530] SecureToken::balances(ECRecover: [0x0000000000000000000000000000000000000001]) [staticcall]
    │   └─ ← [Return] 0
    ├─ [2530] SecureToken::balances(SHA-256: [0x0000000000000000000000000000000000000002]) [staticcall]
    │   └─ ← [Return] 0
    └─ ← [Stop]

[PASS] testBatchTransferMaxValueOverflowReverts() (gas: 63908)
Traces:
  [63908] SecureTokenTest::testBatchTransferMaxValueOverflowReverts()
    ├─ [47054] SecureToken::mint(0x000000000000000000000000000000000000bEEF, 115792089237316195423570985008687907853269984665640564039457584007913129639935 [1.157e77])
    │   └─ ← [Stop]
    ├─ [0] VM::prank(0x000000000000000000000000000000000000bEEF)
    │   └─ ← [Return]
    ├─ [0] VM::expectRevert(custom error 0xf28dceb3:  ↨Multiplication overflow)
    │   └─ ← [Return]
    ├─ [696] SecureToken::batchTransfer([0x0000000000000000000000000000000000000001, 0x0000000000000000000000000000000000000002], 115792089237316195423570985008687907853269984665640564039457584007913129639935 [1.157e77])
    │   └─ ← [Revert] Multiplication overflow
    └─ ← [Stop]

[PASS] testBatchTransferOverflowReverts() (gas: 71726)
Traces:
  [71726] SecureTokenTest::testBatchTransferOverflowReverts()
    ├─ [47054] SecureToken::mint(0x000000000000000000000000000000000000bEEF, 20)
    │   └─ ← [Stop]
    ├─ [0] VM::prank(0x000000000000000000000000000000000000bEEF)
    │   └─ ← [Return]
    ├─ [0] VM::expectRevert(custom error 0xf28dceb3:  ↨Multiplication overflow)
    │   └─ ← [Return]
    ├─ [696] SecureToken::batchTransfer([0x0000000000000000000000000000000000000001, 0x0000000000000000000000000000000000000002], 57896044618658097711785492504343953926634992332820282019728792003956564819978 [5.789e76])
    │   └─ ← [Revert] Multiplication overflow
    ├─ [530] SecureToken::balances(0x000000000000000000000000000000000000bEEF) [staticcall]
    │   └─ ← [Return] 20
    ├─ [2530] SecureToken::balances(ECRecover: [0x0000000000000000000000000000000000000001]) [staticcall]
    │   └─ ← [Return] 0
    ├─ [2530] SecureToken::balances(SHA-256: [0x0000000000000000000000000000000000000002]) [staticcall]
    │   └─ ← [Return] 0
    └─ ← [Stop]

[PASS] testBatchTransferWithSingleReceiver() (gas: 86759)
Traces:
  [86759] SecureTokenTest::testBatchTransferWithSingleReceiver()
    ├─ [47054] SecureToken::mint(0x000000000000000000000000000000000000bEEF, 100)
    │   └─ ← [Stop]
    ├─ [0] VM::prank(0x000000000000000000000000000000000000bEEF)
    │   └─ ← [Return]
    ├─ [23869] SecureToken::batchTransfer([0x0000000000000000000000000000000000000001], 50)
    │   └─ ← [Stop]
    ├─ [530] SecureToken::balances(0x000000000000000000000000000000000000bEEF) [staticcall]
    │   └─ ← [Return] 50
    ├─ [530] SecureToken::balances(ECRecover: [0x0000000000000000000000000000000000000001]) [staticcall]
    │   └─ ← [Return] 50
    └─ ← [Stop]

[PASS] testBatchTransferWithZeroValue() (gas: 72908)
Traces:
  [72908] SecureTokenTest::testBatchTransferWithZeroValue()
    ├─ [47054] SecureToken::mint(0x000000000000000000000000000000000000bEEF, 100)
    │   └─ ← [Stop]
    ├─ [0] VM::prank(0x000000000000000000000000000000000000bEEF)
    │   └─ ← [Return]
    ├─ [6565] SecureToken::batchTransfer([0x0000000000000000000000000000000000000001, 0x0000000000000000000000000000000000000002], 0)
    │   └─ ← [Stop]
    ├─ [530] SecureToken::balances(0x000000000000000000000000000000000000bEEF) [staticcall]
    │   └─ ← [Return] 100
    ├─ [530] SecureToken::balances(ECRecover: [0x0000000000000000000000000000000000000001]) [staticcall]
    │   └─ ← [Return] 0
    ├─ [530] SecureToken::balances(SHA-256: [0x0000000000000000000000000000000000000002]) [staticcall]
    │   └─ ← [Return] 0
    └─ ← [Stop]

[PASS] testMultipleTransfers() (gas: 115108)
Traces:
  [115108] SecureTokenTest::testMultipleTransfers()
    ├─ [47054] SecureToken::mint(0x000000000000000000000000000000000000bEEF, 100)
    │   └─ ← [Stop]
    ├─ [23154] SecureToken::mint(ECRecover: [0x0000000000000000000000000000000000000001], 50)
    │   └─ ← [Stop]
    ├─ [0] VM::prank(0x000000000000000000000000000000000000bEEF)
    │   └─ ← [Return]
    ├─ [23273] SecureToken::transfer(SHA-256: [0x0000000000000000000000000000000000000002], 30)
    │   └─ ← [Stop]
    ├─ [0] VM::prank(ECRecover: [0x0000000000000000000000000000000000000001])
    │   └─ ← [Return]
    ├─ [1373] SecureToken::transfer(SHA-256: [0x0000000000000000000000000000000000000002], 20)
    │   └─ ← [Stop]
    ├─ [530] SecureToken::balances(0x000000000000000000000000000000000000bEEF) [staticcall]
    │   └─ ← [Return] 70
    ├─ [530] SecureToken::balances(ECRecover: [0x0000000000000000000000000000000000000001]) [staticcall]
    │   └─ ← [Return] 30
    ├─ [530] SecureToken::balances(SHA-256: [0x0000000000000000000000000000000000000002]) [staticcall]
    │   └─ ← [Return] 50
    └─ ← [Stop]

[PASS] testNormalBatchTransferWorks() (gas: 136579)
Traces:
  [136579] SecureTokenTest::testNormalBatchTransferWorks()
    ├─ [47054] SecureToken::mint(0x000000000000000000000000000000000000bEEF, 100)
    │   └─ ← [Stop]
    ├─ [0] VM::prank(0x000000000000000000000000000000000000bEEF)
    │   └─ ← [Return]
    ├─ [69005] SecureToken::batchTransfer([0x0000000000000000000000000000000000000001, 0x0000000000000000000000000000000000000002, 0x0000000000000000000000000000000000000003], 20)
    │   └─ ← [Stop]
    ├─ [530] SecureToken::balances(0x000000000000000000000000000000000000bEEF) [staticcall]
    │   └─ ← [Return] 40
    ├─ [530] SecureToken::balances(ECRecover: [0x0000000000000000000000000000000000000001]) [staticcall]
    │   └─ ← [Return] 20
    ├─ [530] SecureToken::balances(SHA-256: [0x0000000000000000000000000000000000000002]) [staticcall]
    │   └─ ← [Return] 20
    ├─ [530] SecureToken::balances(RIPEMD-160: [0x0000000000000000000000000000000000000003]) [staticcall]
    │   └─ ← [Return] 20
    └─ ← [Stop]

[PASS] testNormalTransferWorks() (gas: 114451)
Traces:
  [114451] SecureTokenTest::testNormalTransferWorks()
    ├─ [47054] SecureToken::mint(0x000000000000000000000000000000000000bEEF, 100)
    │   └─ ← [Stop]
    ├─ [0] VM::prank(0x000000000000000000000000000000000000bEEF)
    │   └─ ← [Return]
    ├─ [23273] SecureToken::transfer(ECRecover: [0x0000000000000000000000000000000000000001], 30)
    │   └─ ← [Stop]
    ├─ [530] SecureToken::balances(0x000000000000000000000000000000000000bEEF) [staticcall]
    │   └─ ← [Return] 70
    ├─ [530] SecureToken::balances(ECRecover: [0x0000000000000000000000000000000000000001]) [staticcall]
    │   └─ ← [Return] 30
    ├─ [0] VM::prank(0x000000000000000000000000000000000000bEEF)
    │   └─ ← [Return]
    ├─ [23273] SecureToken::transfer(SHA-256: [0x0000000000000000000000000000000000000002], 20)
    │   └─ ← [Stop]
    ├─ [530] SecureToken::balances(0x000000000000000000000000000000000000bEEF) [staticcall]
    │   └─ ← [Return] 50
    ├─ [530] SecureToken::balances(SHA-256: [0x0000000000000000000000000000000000000002]) [staticcall]
    │   └─ ← [Return] 20
    └─ ← [Stop]

[PASS] testTransferEntireBalance() (gas: 65761)
Traces:
  [85661] SecureTokenTest::testTransferEntireBalance()
    ├─ [47054] SecureToken::mint(0x000000000000000000000000000000000000bEEF, 50)
    │   └─ ← [Stop]
    ├─ [0] VM::prank(0x000000000000000000000000000000000000bEEF)
    │   └─ ← [Return]
    ├─ [23273] SecureToken::transfer(ECRecover: [0x0000000000000000000000000000000000000001], 50)
    │   └─ ← [Stop]
    ├─ [530] SecureToken::balances(0x000000000000000000000000000000000000bEEF) [staticcall]
    │   └─ ← [Return] 0
    ├─ [530] SecureToken::balances(ECRecover: [0x0000000000000000000000000000000000000001]) [staticcall]
    │   └─ ← [Return] 50
    └─ ← [Stop]

[PASS] testTransferInsufficientBalanceReverts() (gas: 65547)
Traces:
  [65547] SecureTokenTest::testTransferInsufficientBalanceReverts()
    ├─ [47054] SecureToken::mint(0x000000000000000000000000000000000000bEEF, 50)
    │   └─ ← [Stop]
    ├─ [0] VM::prank(0x000000000000000000000000000000000000bEEF)
    │   └─ ← [Return]
    ├─ [0] VM::expectRevert(custom error 0xf28dceb3:  ¶Insufficient balance)
    │   └─ ← [Return]
    ├─ [717] SecureToken::transfer(ECRecover: [0x0000000000000000000000000000000000000001], 100)
    │   └─ ← [Revert] Insufficient balance
    ├─ [530] SecureToken::balances(0x000000000000000000000000000000000000bEEF) [staticcall]
    │   └─ ← [Return] 50
    ├─ [2530] SecureToken::balances(ECRecover: [0x0000000000000000000000000000000000000001]) [staticcall]
    │   └─ ← [Return] 0
    └─ ← [Stop]

[PASS] testTransferUnderflowReverts() (gas: 21044)
Traces:
  [21044] SecureTokenTest::testTransferUnderflowReverts()
    ├─ [2530] SecureToken::balances(0x000000000000000000000000000000000000bEEF) [staticcall]
    │   └─ ← [Return] 0
    ├─ [0] VM::prank(0x000000000000000000000000000000000000bEEF)
    │   └─ ← [Return]
    ├─ [0] VM::expectRevert(custom error 0xf28dceb3:  ¶Insufficient balance)
    │   └─ ← [Return]
    ├─ [717] SecureToken::transfer(ECRecover: [0x0000000000000000000000000000000000000001], 1)
    │   └─ ← [Revert] Insufficient balance
    ├─ [530] SecureToken::balances(0x000000000000000000000000000000000000bEEF) [staticcall]
    │   └─ ← [Return] 0
    ├─ [2530] SecureToken::balances(ECRecover: [0x0000000000000000000000000000000000000001]) [staticcall]
    │   └─ ← [Return] 0
    └─ ← [Stop]

Suite result: ok. 12 passed; 0 failed; 0 skipped; finished in 21.73ms (9.34ms CPU time)

Ran 3 test suites in 2.17s (30.30ms CPU time): 20 tests passed, 0 failed, 0 skipped (20 total tests)
