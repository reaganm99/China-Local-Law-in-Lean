import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文节选
第三十一条（节选）　城市管理部门负责养犬污染环境卫生行为的查处。
分句明示机构与承办事项
-/
def check_d3719e2a9378_31 : Rule :=
  ⟨"城市管理部门", "负责养犬污染环境卫生行为的查处", .responsible⟩
theorem rule_d3719e2a9378_31 (e : Evidence) :
    review check_d3719e2a9378_31 e = finding check_d3719e2a9378_31.role true ↔ e.sameCase = true ∧
    e.identity check_d3719e2a9378_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d3719e2a9378_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d3719e2a9378_31.office check_d3719e2a9378_31.remit = .yes :=
  seen_iff check_d3719e2a9378_31 e
example : tests check_d3719e2a9378_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
