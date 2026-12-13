import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
原文节选
第六条（节选）　市场监督管理部门负责从事犬只经营活动的监督管理。
分句明示机构与承办事项
-/
def check_50f446337642_6 : Rule :=
  ⟨"市场监督管理部门", "负责从事犬只经营活动的监督管理", .responsible⟩
theorem rule_50f446337642_6 (e : Evidence) :
    review check_50f446337642_6 e = finding check_50f446337642_6.role true ↔ e.sameCase = true ∧
    e.identity check_50f446337642_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_50f446337642_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_50f446337642_6.office check_50f446337642_6.remit = .yes :=
  seen_iff check_50f446337642_6 e
example : tests check_50f446337642_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
