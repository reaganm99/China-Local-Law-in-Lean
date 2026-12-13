import Std

/- 《重庆市人民调解条例》
重庆市人民代表大会常务委员会 · 索引公布日 2007-11-23，施行日 2008-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284
-/

namespace LocalLaw.«重庆市».«本级».«重庆市人民调解条例»

/- 原文
第五条　人民调解委员会调解民间纠纷不收费。
-/

/- 免费调解。人民调解委员会调解民间纠纷不得收费。 -/
def mediationFeeCompliance (peoplesCommittee privateDispute : Bool) (fee : Nat) : Bool :=
  !(peoplesCommittee && privateDispute) || (fee == 0)
theorem mediationFeeMustBeZero (fee : Nat) :
    mediationFeeCompliance true true fee = true ↔ fee = 0 := by simp [mediationFeeCompliance]
example : mediationFeeCompliance true true 0 = true := by decide
example : mediationFeeCompliance true true 1 = false := by decide

/- 原文
第十八条　人民调解委员会调解公民之间、公民与法人和其他社会组织之间涉及民事权利义务关系的各种纠纷。
-/

/- 调解范围。涉及民事权利义务的公民间纠纷，以及公民和法人或其他社会组织间纠纷，属于调解事项。 -/
inductive MediationParties where
  | citizens | citizenAndLegalPerson | citizenAndOtherSocialOrganization | other
  deriving DecidableEq
def coveredMediation (parties : MediationParties) (civilRightsAndDuties : Bool) : Bool :=
  (parties != .other) && civilRightsAndDuties
theorem citizenLegalPersonMediationIff (civilRightsAndDuties : Bool) :
    coveredMediation .citizenAndLegalPerson civilRightsAndDuties = true ↔ civilRightsAndDuties = true := by
  cases civilRightsAndDuties <;> decide
example : coveredMediation .citizens true = true := by decide
example : coveredMediation .citizenAndOtherSocialOrganization false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市人民调解条例»
