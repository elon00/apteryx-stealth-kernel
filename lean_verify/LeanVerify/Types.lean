-- Grounded in apteryx-stealth-kernel (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def apteryx_stealth_kernelUnitCostWei : Nat := 100000
def apteryx_stealth_kernelMaxCap : Nat := 10000
def apteryx_stealth_kernelDecimals : Nat := 18
inductive ApteryxStealthKernelErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
