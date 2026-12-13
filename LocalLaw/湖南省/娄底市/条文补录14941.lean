import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《娄底市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55
原文节选
第三十六条（节选）　街道办事处履行本条例对乡（镇）人民政府规定的农村住房建设监督管理服务职责。
明示公共机构与工作事项核对
-/
def check_a48e59a5e5f7_36 : Rule :=
  ⟨"街道办事处", "履行本条例对乡（镇）人民政府规定的农村住房建设监督管理服务职责", .responsible⟩
theorem rule_a48e59a5e5f7_36 (e : Evidence) :
    review check_a48e59a5e5f7_36 e = finding check_a48e59a5e5f7_36.role true ↔ e.sameCase = true ∧
    e.identity check_a48e59a5e5f7_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a48e59a5e5f7_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a48e59a5e5f7_36.office check_a48e59a5e5f7_36.remit = .yes :=
  seen_iff check_a48e59a5e5f7_36 e
example : tests check_a48e59a5e5f7_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
