import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《六安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
原文节选
第五条（节选）　市、县（区）精神文明建设指导机构负责指导、协调、监督、检查本行政区域内的文明行为促进工作。
机构身份与职责记录
-/
def check_31e7b31fb763_5 : Rule :=
  ⟨"市、县（区）精神文明建设指导机构", "指导、协调、监督、检查本行政区域内的文明行为促进工作", .responsible⟩
theorem rule_31e7b31fb763_5 (e : Evidence) :
    review check_31e7b31fb763_5 e = finding check_31e7b31fb763_5.role true ↔ e.sameCase = true ∧
    e.identity check_31e7b31fb763_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_31e7b31fb763_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_31e7b31fb763_5.office check_31e7b31fb763_5.remit = .yes :=
  seen_iff check_31e7b31fb763_5 e
example : tests check_31e7b31fb763_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
