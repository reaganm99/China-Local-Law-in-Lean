import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《咸阳市中小学校幼儿园周边交通安全治理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196aa2612175a14
原文节选
第十七条（节选）　公安机关交通管理部门根据实际交通情况，按照本规定第十九条采取相关措施。
明示公共机构与工作事项核对
-/
def check_c9327c69fa52_17 : Rule :=
  ⟨"公安机关交通管理部门", "根据实际交通情况，按照本规定第十九条采取相关措施", .responsible⟩
theorem rule_c9327c69fa52_17 (e : Evidence) :
    review check_c9327c69fa52_17 e = finding check_c9327c69fa52_17.role true ↔ e.sameCase = true ∧
    e.identity check_c9327c69fa52_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c9327c69fa52_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c9327c69fa52_17.office check_c9327c69fa52_17.remit = .yes :=
  seen_iff check_c9327c69fa52_17 e
example : tests check_c9327c69fa52_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
