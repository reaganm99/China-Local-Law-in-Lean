import Std

/- 《宁夏回族自治区收费公路管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2006-09-27
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区收费公路管理条例»

/- 原文
第十六条　政府还贷公路车辆通行费收入应当纳入自治区财政专户，严格实行收支两条线管理，除必要的收费公路管理、养护费用从财政部门批准的车辆通行费预算中列支外，全部用于偿还贷款和集资款本息，不得挪作他用。
政府还贷公路的附属设施（含广告、加油站、光缆、服务区等）管理的收入，实行收支两条线，纳入自治区财政专户，全部用于偿还贷款本息，不得挪作他用。
-/

/- 政府还贷公路收入的列支用途。通行费收入可用于还款及财政核准预算中的必要管理养护，附属设施收入全部用于偿还贷款本息。 -/
inductive RevenueSource where
  | toll | ancillary

inductive RevenueUse where
  | loanDebt | raisedFundsDebt | managementOrMaintenance | other

def permittedRevenueUse (source : RevenueSource) (use : RevenueUse)
    (necessary budgetApproved : Bool) : Bool :=
  match source, use with
  | _, .loanDebt => true
  | .toll, .raisedFundsDebt => true
  | .toll, .managementOrMaintenance => necessary && budgetApproved
  | _, _ => false

theorem ancillaryRevenueLoanOnly (use : RevenueUse) (necessary budgetApproved : Bool) :
    permittedRevenueUse .ancillary use necessary budgetApproved = true ↔
      use = .loanDebt := by
  cases use <;> simp [permittedRevenueUse]

example : permittedRevenueUse .toll .managementOrMaintenance true true = true := rfl
example : permittedRevenueUse .toll .managementOrMaintenance true false = false := rfl

/- 原文
第十七条　政府还贷公路的收费期限，最长不得超过二十年；经营性公路的收费期限，最长不得超过三十年。
-/

/- 收费期限上限。政府还贷公路最长收费二十年，经营性公路最长收费三十年。 -/
inductive TollRoadKind where
  | governmentRepayment | commercial

def withinTollTermLimit (kind : TollRoadKind) (years : Nat) : Prop :=
  years ≤ (match kind with
    | .governmentRepayment => 20
    | .commercial => 30)

theorem commercialOnlyTermRange (years : Nat) (overTwenty : 20 < years)
    (atMostThirty : years ≤ 30) :
    withinTollTermLimit .commercial years ∧ ¬ withinTollTermLimit .governmentRepayment years :=
  ⟨atMostThirty, Nat.not_le_of_gt overTwenty⟩

example : withinTollTermLimit .governmentRepayment 20 := by unfold withinTollTermLimit; decide
example : ¬ withinTollTermLimit .commercial 31 := by unfold withinTollTermLimit; decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区收费公路管理条例»
