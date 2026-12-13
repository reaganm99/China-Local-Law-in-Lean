import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《酒泉市农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a47a05da8779a
原文节选
第六条（节选）　（二）农业农村部门负责农田林网的建设、管理和保护。
机构身份与职责记录
-/
def check_e13c6e9a5fe4_6 : Rule :=
  ⟨"（二）农业农村部门", "农田林网的建设、管理和保护", .responsible⟩
theorem rule_e13c6e9a5fe4_6 (e : Evidence) :
    review check_e13c6e9a5fe4_6 e = finding check_e13c6e9a5fe4_6.role true ↔ e.sameCase = true ∧
    e.identity check_e13c6e9a5fe4_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e13c6e9a5fe4_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e13c6e9a5fe4_6.office check_e13c6e9a5fe4_6.remit = .yes :=
  seen_iff check_e13c6e9a5fe4_6 e
example : tests check_e13c6e9a5fe4_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
