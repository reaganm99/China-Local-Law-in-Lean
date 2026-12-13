import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文节选
第二十九条（节选）　公安机关交通管理部门可以对违反道路通行规定的电动自行车驾驶人，现场宣传有关道路交通安全和电动自行车法律法规。
同一办理主体的机构身份与可选事项记录
-/
def check_4d4de3aad202_29 : Rule :=
  ⟨"公安机关交通管理部门", "对违反道路通行规定的电动自行车驾驶人，现场宣传有关道路交通安全和电动自行车法律法规", .permission⟩
theorem rule_4d4de3aad202_29 (e : Evidence) :
    review check_4d4de3aad202_29 e = finding check_4d4de3aad202_29.role true ↔ e.sameCase = true ∧
    e.identity check_4d4de3aad202_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4d4de3aad202_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4d4de3aad202_29.office check_4d4de3aad202_29.remit = .yes :=
  seen_iff check_4d4de3aad202_29 e
example : tests check_4d4de3aad202_29 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
