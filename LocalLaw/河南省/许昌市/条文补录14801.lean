import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《许昌市钧瓷文化保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3
原文节选
第六条（节选）　市、县（市）、区文化广电和旅游主管部门负责本行政区域内钧瓷文化保护利用和传承发展工作。
机构身份与职责记录
-/
def check_947351cf4aa2_6 : Rule :=
  ⟨"市、县（市）、区文化广电和旅游主管部门", "本行政区域内钧瓷文化保护利用和传承发展工作", .responsible⟩
theorem rule_947351cf4aa2_6 (e : Evidence) :
    review check_947351cf4aa2_6 e = finding check_947351cf4aa2_6.role true ↔ e.sameCase = true ∧
    e.identity check_947351cf4aa2_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_947351cf4aa2_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_947351cf4aa2_6.office check_947351cf4aa2_6.remit = .yes :=
  seen_iff check_947351cf4aa2_6 e
example : tests check_947351cf4aa2_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
