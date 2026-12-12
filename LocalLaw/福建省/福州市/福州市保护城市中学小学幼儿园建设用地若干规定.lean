import Std

/- 《福州市保护城市中学小学幼儿园建设用地若干规定》
福州市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612859c6041927
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859c6041927
-/

namespace LocalLaw.«福建省».«福州市».«福州市保护城市中学小学幼儿园建设用地若干规定»

/- 原文
第九条　禁止将中学、小学、幼儿园的规划预留建设用地改作他用。因特殊情况需要调整的，市城乡规划主管部门必须征得市教育主管部门同意后，报市人民政府批准。
-/

/- 规划预留建设用地改作他用。特殊情况须先取得教育主管部门同意，再取得市政府批准。 -/
def mayRedesignate (special education government : Bool)
    (consentOrder approvalOrder : Nat) : Prop :=
  special = true ∧ education = true ∧ government = true ∧ consentOrder < approvalOrder

theorem redesignation_requires_prior_education_consent
    {special education government : Bool} {consentOrder approvalOrder : Nat}
    (h : mayRedesignate special education government consentOrder approvalOrder) :
    consentOrder < approvalOrder := h.2.2.2

example : mayRedesignate true true true 1 2 := by
  unfold mayRedesignate
  decide

example : ¬ mayRedesignate true true true 2 1 := by
  unfold mayRedesignate
  decide

/- 原文
第十一条　不得在中学、小学、幼儿园的现有用地内兴建教工住宅。
不得在中学、小学、幼儿园的现有用地内兴建与教学无关的建筑物、构筑物和其他设施。因特殊情况确需建设的，须征得市教育主管部门和市城乡规划主管部门同意后，报市人民政府批准。
-/

/- 现有用地内的建设活动。教工住宅禁止兴建，与教学无关的设施须满足特殊确需及三方同意或批准。 -/
def mayBuildOnExistingLand
    (staffHousing teachingRelated exceptionalNeed education planning government : Bool) : Prop :=
  staffHousing = false ∧
    (teachingRelated = true ∨
      (exceptionalNeed = true ∧ education = true ∧ planning = true ∧ government = true))

theorem staff_housing_remains_prohibited
    {teachingRelated exceptionalNeed education planning government : Bool} :
    ¬ mayBuildOnExistingLand true teachingRelated exceptionalNeed education planning government := by
  intro h
  cases h.1

example : mayBuildOnExistingLand false false true true true true := by
  unfold mayBuildOnExistingLand
  decide

example : ¬ mayBuildOnExistingLand false false true true false true := by
  unfold mayBuildOnExistingLand
  decide

end LocalLaw.«福建省».«福州市».«福州市保护城市中学小学幼儿园建设用地若干规定»
