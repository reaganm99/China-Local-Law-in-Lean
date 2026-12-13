import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《菏泽市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8
原文节选
第四条（节选）　市、县（区）人民政府应当组织编制儿童友好城市建设方案和行动计划，制定建设管理、推进保障等方面的政策措施和分领域建设指南，建立健全儿童友好城市建设推进协调机制。
机构身份与应办事项记录
-/
def check_6fca230784dc_4 : Rule :=
  ⟨"市、县（区）人民政府", "组织编制儿童友好城市建设方案和行动计划，制定建设管理、推进保障等方面的政策措施和分领域建设指南，建立健全儿童友好城市建设推进协调机制", .duty⟩
theorem rule_6fca230784dc_4 (e : Evidence) :
    review check_6fca230784dc_4 e = finding check_6fca230784dc_4.role true ↔ e.sameCase = true ∧
    e.identity check_6fca230784dc_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6fca230784dc_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6fca230784dc_4.office check_6fca230784dc_4.remit = .yes :=
  seen_iff check_6fca230784dc_4 e
example : tests check_6fca230784dc_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
