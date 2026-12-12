import Std

/- 《新疆维吾尔自治区科学技术协会条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2024-06-06，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff808181907350630190b96b64030706
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区科学技术协会条例»

/- 原文
第七条　县级以上人民政府应当将科协工作经费列入本级财政预算，并及时、足额拨付。
县（市、区）人民政府应当为乡镇（街道）设立的科协基层组织提供必要的经费保障，确保其正常开展工作。
-/

/- 第一款县级以上人民政府的科协工作经费义务。本级预算、拨付及时和拨付足额三项均须满足。 -/
abbrev FundingCompliant (inLocalBudget paidOnTime : Bool) (due paid : Nat) : Prop :=
  inLocalBudget = true ∧ paidOnTime = true ∧ due ≤ paid

theorem late_payment_fails (inLocalBudget : Bool) (due paid : Nat) :
    ¬ FundingCompliant inLocalBudget false due paid := by
  simp [FundingCompliant]

example : FundingCompliant true true 100 100 := by decide
example : ¬ FundingCompliant true true 100 99 := by decide

/- 原文
第二十一条　县级以上人民政府应当将科学技术普及场馆、科学技术普及设施等建设纳入国土空间规划，保障政府投资建设的科学技术普及场馆、科学技术普及设施正常运行，支持社会力量投资建设科学技术普及场馆、科学技术普及设施。
县级以上人民政府投资建设的科学技术普及场馆、科学技术普及设施依法交由科协管理的，应当按照国家有关规定向公众免费开放。
-/

/- 第二款政府投资建设的科普场馆、设施。县级以上人民政府投资建设且依法交由科协管理时，须按照国家有关规定向公众免费开放。 -/
abbrev FreeAccessCompliant (countyOrHigherInvestment lawfullyAssignedToAssociation
    openToPublicFreeUnderNationalRules : Bool) : Prop :=
  (countyOrHigherInvestment = true ∧ lawfullyAssignedToAssociation = true) →
    openToPublicFreeUnderNationalRules = true

theorem qualifying_facilities_require_free_access (freeAccess : Bool)
    (compliant : FreeAccessCompliant true true freeAccess) : freeAccess = true :=
  compliant ⟨rfl, rfl⟩

example : FreeAccessCompliant true true true := by decide
example : ¬ FreeAccessCompliant true true false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区科学技术协会条例»
