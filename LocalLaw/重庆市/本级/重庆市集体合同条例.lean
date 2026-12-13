import Std

/- 《重庆市集体合同条例》
重庆市人民代表大会常务委员会 · 索引公布日 2016-11-24
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
-/

namespace LocalLaw.«重庆市».«本级».«重庆市集体合同条例»

/- 原文
第三十二条　变更或者协商解除集体合同，适用本条例订立集体合同的程序。
-/

/- 集体合同程序适用。变更或协商解除集体合同时适用订立程序。 -/
inductive CollectiveContractAction where
  | amendment | consensualTermination | other
  deriving DecidableEq
def requiresCollectiveContractFormationProcedure (action : CollectiveContractAction) : Bool := action != .other
theorem collectiveContractProcedureExtension (action : CollectiveContractAction) :
    requiresCollectiveContractFormationProcedure action = true ↔
    action = .amendment ∨ action = .consensualTermination := by
  cases action <;> decide
example : requiresCollectiveContractFormationProcedure .amendment = true := by decide
example : requiresCollectiveContractFormationProcedure .other = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市集体合同条例»
