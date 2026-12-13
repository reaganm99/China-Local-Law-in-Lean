import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《滁州市促进光伏产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7
原文节选
第十五条（节选）　人力资源和社会保障部门会同有关部门建立和完善光伏产业人才培养、引进、使用、激励的保障制度，引进高层次、高技能的光伏科研和技术人才。
分句明示机构与承办事项
-/
def check_b70f48f99b83_15 : Rule :=
  ⟨"人力资源和社会保障部门", "会同有关部门建立和完善光伏产业人才培养、引进、使用、激励的保障制度，引进高层次、高技能的光伏科研和技术人才", .responsible⟩
theorem rule_b70f48f99b83_15 (e : Evidence) :
    review check_b70f48f99b83_15 e = finding check_b70f48f99b83_15.role true ↔ e.sameCase = true ∧
    e.identity check_b70f48f99b83_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b70f48f99b83_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b70f48f99b83_15.office check_b70f48f99b83_15.remit = .yes :=
  seen_iff check_b70f48f99b83_15 e
example : tests check_b70f48f99b83_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
