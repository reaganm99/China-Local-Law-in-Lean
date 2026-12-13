import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《淮北市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d
原文节选
第五条（节选）　市、县（区）精神文明建设指导机构负责统筹指导、协调、监督、检查本行政区域内文明行为促进工作，组织开展宣传、表彰以及其他文明行为促进工作。
机构身份与职责记录
-/
def check_b46706248e9c_5 : Rule :=
  ⟨"市、县（区）精神文明建设指导机构", "统筹指导、协调、监督、检查本行政区域内文明行为促进工作，组织开展宣传、表彰以及其他文明行为促进工作", .responsible⟩
theorem rule_b46706248e9c_5 (e : Evidence) :
    review check_b46706248e9c_5 e = finding check_b46706248e9c_5.role true ↔ e.sameCase = true ∧
    e.identity check_b46706248e9c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b46706248e9c_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b46706248e9c_5.office check_b46706248e9c_5.remit = .yes :=
  seen_iff check_b46706248e9c_5 e
example : tests check_b46706248e9c_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
