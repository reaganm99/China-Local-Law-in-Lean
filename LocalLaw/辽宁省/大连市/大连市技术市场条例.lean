import Std

/- 《大连市技术市场条例》
大连市人民代表大会常务委员会 · 索引公布日 2022-06-09，施行日 2022-06-09
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8ec69a7f6e
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市技术市场条例»

/- 原文
第二十六条　行政机关实施行政处罚，应依照法定程序下达行政处罚决定书。实施罚款处罚，应使用财政部门统一制发的专用票据。罚款及没收的违法所得全部上缴国库。
-/

/- 第二十六条行政处罚决定书、专用票据和上缴要求。行政机关依法定程序下达处罚决定书，罚款增加使用统一专用票据及罚款全额上缴的要求，没收违法所得时另须全额上缴违法所得 -/
structure PenaltyProcedure where
  decisionIssuedByLegalProcedure : Bool
  imposesFine : Bool
  usesFinanceReceipt : Bool
  allFineRemittedToTreasury : Bool
  confiscatesIllegalGains : Bool
  allGainsRemittedToTreasury : Bool

def satisfiesPenaltyProcedure (procedure : PenaltyProcedure) : Bool :=
  procedure.decisionIssuedByLegalProcedure &&
    (!procedure.imposesFine || (procedure.usesFinanceReceipt && procedure.allFineRemittedToTreasury)) &&
    (!procedure.confiscatesIllegalGains || procedure.allGainsRemittedToTreasury)

theorem fineWithConfiscationRequiresAllSteps (procedure : PenaltyProcedure)
    (fine : procedure.imposesFine = true)
    (confiscation : procedure.confiscatesIllegalGains = true) :
    satisfiesPenaltyProcedure procedure = true ↔
      (procedure.decisionIssuedByLegalProcedure = true ∧
        (procedure.usesFinanceReceipt = true ∧ procedure.allFineRemittedToTreasury = true)) ∧
      procedure.allGainsRemittedToTreasury = true := by
  simp [satisfiesPenaltyProcedure, fine, confiscation]

example : satisfiesPenaltyProcedure ⟨true, true, true, true, true, true⟩ = true := by decide
example : satisfiesPenaltyProcedure ⟨true, true, false, true, true, true⟩ = false := by decide
example : satisfiesPenaltyProcedure ⟨true, false, false, false, true, false⟩ = false := by decide
example : satisfiesPenaltyProcedure ⟨true, false, false, false, false, false⟩ = true := by decide

end LocalLaw.«辽宁省».«大连市».«大连市技术市场条例»
