import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《乌海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
原文节选
第五条（节选）　各区城市管理综合执法部门负责辖区内养犬的登记、管理、收容和执法等具体工作。
分句明示机构与承办事项
-/
def check_5e5821c84c33_5 : Rule :=
  ⟨"各区城市管理综合执法部门", "负责辖区内养犬的登记、管理、收容和执法等具体工作", .responsible⟩
theorem rule_5e5821c84c33_5 (e : Evidence) :
    review check_5e5821c84c33_5 e = finding check_5e5821c84c33_5.role true ↔ e.sameCase = true ∧
    e.identity check_5e5821c84c33_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5e5821c84c33_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5e5821c84c33_5.office check_5e5821c84c33_5.remit = .yes :=
  seen_iff check_5e5821c84c33_5 e
example : tests check_5e5821c84c33_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
