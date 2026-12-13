import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《安阳市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab29bd855e25
原文节选
第五条（节选）　医疗保障部门负责完善医养结合相关医疗保险政策，组织实施长期护理保险制度，做好居家社区养老服务相关医疗保障工作。
明示公共机构与工作事项核对
-/
def check_0f3e22b9d0dd_5 : Rule :=
  ⟨"医疗保障部门", "负责完善医养结合相关医疗保险政策，组织实施长期护理保险制度，做好居家社区养老服务相关医疗保障工作", .responsible⟩
theorem rule_0f3e22b9d0dd_5 (e : Evidence) :
    review check_0f3e22b9d0dd_5 e = finding check_0f3e22b9d0dd_5.role true ↔ e.sameCase = true ∧
    e.identity check_0f3e22b9d0dd_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0f3e22b9d0dd_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0f3e22b9d0dd_5.office check_0f3e22b9d0dd_5.remit = .yes :=
  seen_iff check_0f3e22b9d0dd_5 e
example : tests check_0f3e22b9d0dd_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
