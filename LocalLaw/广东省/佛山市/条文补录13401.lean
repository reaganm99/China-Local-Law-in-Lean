import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第四十一条（节选）　区建设主管部门应当协助所有权人进行加固、修缮。
机构身份与应办事项记录
-/
def check_998ca2410280_41 : Rule :=
  ⟨"区建设主管部门", "协助所有权人进行加固、修缮", .duty⟩
theorem rule_998ca2410280_41 (e : Evidence) :
    review check_998ca2410280_41 e = finding check_998ca2410280_41.role true ↔ e.sameCase = true ∧
    e.identity check_998ca2410280_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_998ca2410280_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_998ca2410280_41.office check_998ca2410280_41.remit = .yes :=
  seen_iff check_998ca2410280_41 e
example : tests check_998ca2410280_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
