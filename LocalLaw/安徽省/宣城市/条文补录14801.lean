import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第六条（节选）　国家机关、人民团体、企事业单位、社会组织和基层群众性自治组织应当结合自身实际，按照各自职责积极支持、参与文明行为促进工作。
机构身份与应办事项记录
-/
def check_ee2f43aacf4d_6 : Rule :=
  ⟨"国家机关、人民团体、企事业单位、社会组织和基层群众性自治组织", "结合自身实际，按照各自职责积极支持、参与文明行为促进工作", .duty⟩
theorem rule_ee2f43aacf4d_6 (e : Evidence) :
    review check_ee2f43aacf4d_6 e = finding check_ee2f43aacf4d_6.role true ↔ e.sameCase = true ∧
    e.identity check_ee2f43aacf4d_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ee2f43aacf4d_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ee2f43aacf4d_6.office check_ee2f43aacf4d_6.remit = .yes :=
  seen_iff check_ee2f43aacf4d_6 e
example : tests check_ee2f43aacf4d_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
