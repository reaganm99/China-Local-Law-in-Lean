import Std

/- 《新疆维吾尔自治区矿产资源勘查投入监督管理规定》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2024-06-01，施行日 2024-06-01
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b4a7cb472999
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区矿产资源勘查投入监督管理规定»

/- 原文
第六条　矿产资源勘查投入不得低于国家规定的标准。探矿权人当年度的勘查投入高于最低勘查投入标准的，高于的部分可以计入下一个勘查年度的勘查投入。
-/

/- 年度勘查投入高于最低标准时可结转的金额。仅超过当年度最低标准的部分可以计入下一勘查年度。 -/
def CarryoverAllowed (actual minimum amount : Nat) : Prop :=
  minimum < actual ∧ amount ≤ actual - minimum

theorem carryover_iff_within_excess (actual minimum amount : Nat)
    (h : minimum < actual) :
    CarryoverAllowed actual minimum amount ↔ minimum + amount ≤ actual := by
  unfold CarryoverAllowed
  omega

example : CarryoverAllowed 120 100 20 := by unfold CarryoverAllowed; decide
example : ¬ CarryoverAllowed 120 100 21 := by unfold CarryoverAllowed; decide

/- 原文
第九条　探矿权人未完成最低勘查投入、拒绝接受监督检查或者弄虚作假的，由县级以上人民政府自然资源主管部门责令限期改正；逾期不改正的，依法予以罚款并再次责令改正；拒不改正的，原发证机关依法吊销其矿产资源勘查许可证。
探矿权人在本条第一款的整改期限内，主动向矿业权登记管理机关申请缩减勘查面积，且缩减后勘查面积范围的勘查投入符合国家规定标准的，视为改正完成。
-/

/- 第二款的缩减勘查面积视为改正完成规则。在整改期限内主动向矿业权登记管理机关申请缩减勘查面积，且缩减后范围的勘查投入达到国家标准。 -/
def DeemedCorrected (withinPeriod voluntary filedWithRegistrationAuthority : Bool)
    (actual revisedMinimum : Nat) : Prop :=
  withinPeriod = true ∧ voluntary = true ∧ filedWithRegistrationAuthority = true ∧
    revisedMinimum ≤ actual

theorem late_request_excludes_deemed_correction
    (voluntary filedWithRegistrationAuthority : Bool) (actual revisedMinimum : Nat) :
    ¬ DeemedCorrected false voluntary filedWithRegistrationAuthority actual revisedMinimum := by
  simp [DeemedCorrected]

example : DeemedCorrected true true true 80 80 := by unfold DeemedCorrected; decide
example : ¬ DeemedCorrected true true true 79 80 := by unfold DeemedCorrected; decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区矿产资源勘查投入监督管理规定»
