import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《新疆维吾尔自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d
原文节选
第十一条（节选）　志愿者组织根据志愿活动的需要为参加志愿服务的志愿者办理相应的保险。
分句明示机构与承办事项
-/
def check_141abe6d9494_11 : Rule :=
  ⟨"志愿者组织", "根据志愿活动的需要为参加志愿服务的志愿者办理相应的保险", .responsible⟩
theorem rule_141abe6d9494_11 (e : Evidence) :
    review check_141abe6d9494_11 e = finding check_141abe6d9494_11.role true ↔ e.sameCase = true ∧
    e.identity check_141abe6d9494_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_141abe6d9494_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_141abe6d9494_11.office check_141abe6d9494_11.remit = .yes :=
  seen_iff check_141abe6d9494_11 e
example : tests check_141abe6d9494_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
