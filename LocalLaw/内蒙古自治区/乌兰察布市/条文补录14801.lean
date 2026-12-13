import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《乌兰察布市粉尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21043f8920479
原文节选
第九条（节选）　市、旗县级人民政府应当将粉尘污染防治应对措施纳入重污染天气应对预案。
机构身份与应办事项记录
-/
def check_0caaa235db99_9 : Rule :=
  ⟨"市、旗县级人民政府", "将粉尘污染防治应对措施纳入重污染天气应对预案", .duty⟩
theorem rule_0caaa235db99_9 (e : Evidence) :
    review check_0caaa235db99_9 e = finding check_0caaa235db99_9.role true ↔ e.sameCase = true ∧
    e.identity check_0caaa235db99_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0caaa235db99_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0caaa235db99_9.office check_0caaa235db99_9.remit = .yes :=
  seen_iff check_0caaa235db99_9 e
example : tests check_0caaa235db99_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
