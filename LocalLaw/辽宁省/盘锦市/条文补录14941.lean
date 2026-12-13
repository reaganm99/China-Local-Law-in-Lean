import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《盘锦市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193519d64605d85
原文节选
第十条（节选）　公安机关交通管理部门负责设置、维护和调整道路停车泊位，确定允许停放的时段，并向社会公布。
明示公共机构与工作事项核对
-/
def check_0fe9c2265cb7_10 : Rule :=
  ⟨"公安机关交通管理部门", "负责设置、维护和调整道路停车泊位，确定允许停放的时段，并向社会公布", .responsible⟩
theorem rule_0fe9c2265cb7_10 (e : Evidence) :
    review check_0fe9c2265cb7_10 e = finding check_0fe9c2265cb7_10.role true ↔ e.sameCase = true ∧
    e.identity check_0fe9c2265cb7_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0fe9c2265cb7_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0fe9c2265cb7_10.office check_0fe9c2265cb7_10.remit = .yes :=
  seen_iff check_0fe9c2265cb7_10 e
example : tests check_0fe9c2265cb7_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
