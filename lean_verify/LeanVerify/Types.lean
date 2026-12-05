-- Grounded in algofeed (algofeed)
namespace LeanVerify
def algofeedQuotaCap : Nat := 10000
def algofeedEpochUnit : Nat := 100000
inductive AlgofeedStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
