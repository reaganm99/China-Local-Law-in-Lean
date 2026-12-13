import Std

/- 《重庆市遗体和人体器官捐献条例》
重庆市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
-/

namespace LocalLaw.«重庆市».«本级».«重庆市遗体和人体器官捐献条例»

/- 原文
第二十七条　人体器官获取组织应当对获取的人体器官进行相应的检查，经检查不符合移植条件的人体器官，可以用于医学教学与科学研究，或者按照规定进行无害化处理。
-/

/- 检查与后续使用或处理。获取组织须对获取器官进行适当检查；判定不符合移植条件的，可用于教学科研或依法无害化处理。只建模用途合规。 -/
inductive OrganDisposition where
  | teaching | research | lawfulHarmlessDisposal | transplantation | other
  deriving DecidableEq
def article27AlternativeOrganDisposition (checked failsTransplantCriteria : Bool)
    (disposition : OrganDisposition) : Bool :=
  checked && failsTransplantCriteria && (disposition == .teaching || disposition == .research ||
    disposition == .lawfulHarmlessDisposal)
theorem ineligibleOrganTeachingUseIff (checked failsTransplantCriteria : Bool) :
    article27AlternativeOrganDisposition checked failsTransplantCriteria .teaching = true ↔
    checked = true ∧ failsTransplantCriteria = true := by
  simp [article27AlternativeOrganDisposition, Bool.and_eq_true]
example : article27AlternativeOrganDisposition true true .research = true := by decide
example : article27AlternativeOrganDisposition true true .transplantation = false := by decide

/- 原文
第三十四条　患者申请人体器官移植手术，其配偶、直系血亲或者三代以内旁系血亲曾经捐献遗体器官的，在同等条件下优先排序。
-/

/- 移植申请排序。申请移植患者的配偶、直系血亲或三代以内旁系血亲有遗体器官捐献，且条件同等时优先排序。 -/
inductive TransplantRelative where
  | spouse | lineal | collateral (generations : Nat) | other
def transplantPriority (relative : TransplantRelative) (applied previousDeceasedDonation equalConditions : Bool) : Bool :=
  applied && previousDeceasedDonation && equalConditions && match relative with
  | .spouse | .lineal => true
  | .collateral generations => decide (generations ≤ 3)
  | .other => false
theorem thirdDegreeCollateralPriorityIff (generations : Nat) :
    transplantPriority (.collateral generations) true true true = true ↔ generations ≤ 3 := by
  simp [transplantPriority]
example : transplantPriority (.collateral 3) true true true = true := by decide
example : transplantPriority (.collateral 4) true true true = false := by decide
example : transplantPriority .spouse true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市遗体和人体器官捐献条例»
