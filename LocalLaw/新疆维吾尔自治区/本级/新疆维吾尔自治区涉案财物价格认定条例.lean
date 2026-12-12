import Std

/- 《新疆维吾尔自治区涉案财物价格认定条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2025-11-26，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06a1a3e929d9
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区涉案财物价格认定条例»

/- 原文
第七条　价格认定工作所需经费应当纳入本级预算。价格认定机构开展价格认定工作不得收取任何费用。
-/

/- 价格认定工作经费和收费。所需经费纳入本级预算，价格认定机构不得收取任何费用。 -/
def Article7Compliant (inLocalBudget chargesAnyFee : Bool) : Prop :=
  inLocalBudget = true ∧ chargesAnyFee = false

theorem article7_budget_and_no_fee (inLocalBudget chargesAnyFee : Bool)
    (h : Article7Compliant inLocalBudget chargesAnyFee) :
    inLocalBudget = true ∧ chargesAnyFee = false := h

example : Article7Compliant true false := by unfold Article7Compliant; decide
example : ¬ Article7Compliant true true := by unfold Article7Compliant; decide
example : ¬ Article7Compliant false false := by unfold Article7Compliant; decide

/- 原文
第二十三条　提出机关或者当事人对价格认定复核决定仍有异议的，可以由提出机关自收到复核决定之日起六十日内，向作出复核决定的价格认定机构的上一级人民政府价格主管部门的价格认定机构提出复核申请。
对同一价格认定事项不得向已作出复核决定的价格认定机构重复提出复核，逐级提出复核次数不得超过两次。价格认定复核的具体程序和办法，按照国家有关规定执行。
-/

/- 再次复核的申请条件。提出机关或当事人仍有异议的，由提出机关在收到决定后六十日内向规定的上一级价格认定机构提出，同一事项不得向已作出复核决定的机构重复提出，逐级提出复核累计不超过两次。 -/
def Article23ReviewAllowed (objectionRemains filedByRequestingAuthority
    filedWithNextLevelInstitution sameMatterAlreadyDecidedByRecipient : Bool)
    (daysSinceReceipt priorReviewRequests : Nat) : Prop :=
  objectionRemains = true ∧ filedByRequestingAuthority = true ∧
  filedWithNextLevelInstitution = true ∧
  sameMatterAlreadyDecidedByRecipient = false ∧
  daysSinceReceipt ≤ 60 ∧ priorReviewRequests + 1 ≤ 2

theorem article23_two_prior_reviews_bar_another
    (objectionRemains filedByRequestingAuthority filedWithNextLevelInstitution
      sameMatterAlreadyDecidedByRecipient : Bool)
    (daysSinceReceipt priorReviewRequests : Nat) (hPrior : 2 ≤ priorReviewRequests) :
    ¬ Article23ReviewAllowed objectionRemains filedByRequestingAuthority
      filedWithNextLevelInstitution sameMatterAlreadyDecidedByRecipient
      daysSinceReceipt priorReviewRequests := by
  intro h
  unfold Article23ReviewAllowed at h
  have hTotal := h.2.2.2.2.2
  omega

example : Article23ReviewAllowed true true true false 60 1 := by unfold Article23ReviewAllowed; decide
example : ¬ Article23ReviewAllowed true true true false 61 1 := by unfold Article23ReviewAllowed; decide
example : ¬ Article23ReviewAllowed true true true true 60 1 := by unfold Article23ReviewAllowed; decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区涉案财物价格认定条例»
