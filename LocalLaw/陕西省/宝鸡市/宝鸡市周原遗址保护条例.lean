import Std

/- 《宝鸡市周原遗址保护条例》
宝鸡市人民代表大会常务委员会 · 索引公布日 2024-12-02，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943aaa21683aa6
-/

namespace LocalLaw.«陕西省».«宝鸡市».«宝鸡市周原遗址保护条例»

/- 原文
第十六条　在周原遗址保护范围内，不得进行文物保护工程以外的其他建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要进行其他建设工程或者爆破、钻探、挖掘等作业的，应当经国务院文物行政主管部门同意后，报省人民政府批准，并采取相应措施，确保文物安全。
-/

/- 保护范围内的非文物保护建设工程。特殊情形下，经国务院文物行政主管部门同意后报省政府批准，并须采取保护措施。 -/
def exceptionalConstruction (specialNeed safeguards : Bool)
    (consentEvent submissionEvent approvalEvent : Option Nat) : Bool :=
  match consentEvent, submissionEvent, approvalEvent with
  | some consent, some submission, some approval =>
      specialNeed && safeguards && decide (consent < submission) && decide (submission < approval)
  | _, _, _ => false

theorem submission_requires_prior_consent (specialNeed safeguards : Bool)
    (consent submission approval : Nat) (submittedEarly : submission ≤ consent) :
    exceptionalConstruction specialNeed safeguards (some consent) (some submission)
      (some approval) = false := by
  simp [exceptionalConstruction, Nat.not_lt_of_ge submittedEarly]

example : exceptionalConstruction true true (some 4) (some 5) (some 6) = true := by decide
example : exceptionalConstruction true true none (some 5) (some 6) = false := by decide

/- 原文
第三十二条　违反本条例第二十二条规定，由有关部门依法处理：
（一）违反第二项规定的，由县级以上生态环境主管部门依照有关法律、法规的规定给予处罚；
（二）违反第四项规定的，由县级以上人民政府责令限期整改。
-/

/- 第二十二条两类违反事项的处理机关。违反第二项的，由县级以上生态环境主管部门依法处罚。违反第四项的，由县级以上政府责令限期整改。 -/
inductive HeritageResponse where
  | environmentalPenalty
  | governmentRectification
  deriving DecidableEq

def heritageResponse (item : Nat) (countyOrHigher : Bool) : Option HeritageResponse :=
  if !countyOrHigher then none
  else if item = 2 then some .environmentalPenalty
  else if item = 4 then some .governmentRectification
  else none

theorem item_four_requires_rectification :
    heritageResponse 4 true = some .governmentRectification := by decide

example : heritageResponse 2 true = some .environmentalPenalty := by decide
example : heritageResponse 4 false = none := by decide

end LocalLaw.«陕西省».«宝鸡市».«宝鸡市周原遗址保护条例»
