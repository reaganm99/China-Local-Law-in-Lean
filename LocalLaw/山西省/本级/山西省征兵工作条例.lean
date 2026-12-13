import Std

/- 《山西省征兵工作条例》
山西省人民代表大会常务委员会 · 索引公布日 2025-09-24，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f1f28dc462e
-/

namespace LocalLaw.«山西省».«本级».«山西省征兵工作条例»

/- 原文
第五条　县级以上人民政府将征兵工作所需经费列入本级财政预算，专款专用。
-/

/- 县级以上政府征兵经费。所需经费列入本级财政预算并专款专用 -/
def fundingCompliant (inSameLevelBudget earmarked : Bool) : Bool :=
  inSameLevelBudget && earmarked

theorem funding_requires_both (inSameLevelBudget earmarked : Bool)
    (h : fundingCompliant inSameLevelBudget earmarked = true) :
    inSameLevelBudget = true ∧ earmarked = true := by
  cases inSameLevelBudget <;> cases earmarked <;> simp_all [fundingCompliant]

example : fundingCompliant true true = true := by decide
example : fundingCompliant true false = false := by decide

/- 原文
第二十七条　县级以上人民政府可以为应征公民购买人身意外伤害保险。
应征公民按照兵役机关通知，返乡、返校参加应征的，县级人民政府兵役机关可以给予差旅费补助。
-/

/- 应征公民差旅费补助。应征公民按照兵役机关通知返乡或返校参加应征时，县级兵役机关可以给予差旅费补助 -/
def travelSubsidyAllowed (perNotice returnedHome returnedToSchool participated : Bool) : Bool :=
  perNotice && (returnedHome || returnedToSchool) && participated

theorem notified_school_return_allows_subsidy (returnedHome : Bool) :
    travelSubsidyAllowed true returnedHome true true = true := by
  cases returnedHome <;> rfl

example : travelSubsidyAllowed true true false true = true := by decide
example : travelSubsidyAllowed false false true true = false := by decide
example : travelSubsidyAllowed true false true false = false := by decide

end LocalLaw.«山西省».«本级».«山西省征兵工作条例»
