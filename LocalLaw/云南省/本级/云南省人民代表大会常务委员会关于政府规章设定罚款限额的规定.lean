import Std

/- 《云南省人民代表大会常务委员会关于政府规章设定罚款限额的规定》
云南省人民代表大会常务委员会 · 索引公布日 2016-05-27
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd02c81bca
-/

namespace LocalLaw.«云南省».«本级».«云南省人民代表大会常务委员会关于政府规章设定罚款限额的规定»

/- 原文
第二条　省人民政府、设区的市和自治州人民政府制定规章，对违反行政管理秩序的行为设定罚款的限额，适用本规定。
-/

/- 罚款限额规定的适用范围。省、设区的市和自治州人民政府通过规章对违反行政管理秩序的行为设定罚款时适用 -/
inductive RuleMaker where
  | provincialGovernment | districtCityGovernment | autonomousPrefectureGovernment | other
  deriving DecidableEq

def fineLimitApplies (maker : RuleMaker) (governmentRule administrativeOrderViolation : Bool) : Prop :=
  (maker = .provincialGovernment ∨ maker = .districtCityGovernment ∨
    maker = .autonomousPrefectureGovernment) ∧
  governmentRule = true ∧ administrativeOrderViolation = true

theorem outside_without_government_rule (maker : RuleMaker) (violation : Bool) :
    ¬ fineLimitApplies maker false violation := by
  intro h
  cases h.2.1

example : fineLimitApplies .autonomousPrefectureGovernment true true := by
  unfold fineLimitApplies
  decide
example : ¬ fineLimitApplies .other true true := by
  unfold fineLimitApplies
  decide

/- 原文
第三条　对违反行政管理秩序的行为设定罚款的限额为20万元。
-/

/- 行政罚款的设定上限。罚款设定金额以人民币元计，限额为二十万元 -/
def withinFineLimit (yuan : Nat) : Prop :=
  yuan ≤ 200000

theorem lower_fine_within_limit {lower upper : Nat} (h : lower ≤ upper)
    (bounded : withinFineLimit upper) : withinFineLimit lower :=
  Nat.le_trans h bounded

example : withinFineLimit 200000 := by
  unfold withinFineLimit
  decide
example : ¬ withinFineLimit 200001 := by
  unfold withinFineLimit
  decide

end LocalLaw.«云南省».«本级».«云南省人民代表大会常务委员会关于政府规章设定罚款限额的规定»
