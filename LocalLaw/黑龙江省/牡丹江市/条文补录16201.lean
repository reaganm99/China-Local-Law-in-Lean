import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《牡丹江市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
原文节选
第六条（节选）　市、县级人民政府文化行政主管部门负责指导、协调和监督本行政区域内红色文化遗存的保护利用工作。
分句明示机构与承办事项
-/
def check_a2f0d393d55a_6 : Rule :=
  ⟨"市、县级人民政府文化行政主管部门", "负责指导、协调和监督本行政区域内红色文化遗存的保护利用工作", .responsible⟩
theorem rule_a2f0d393d55a_6 (e : Evidence) :
    review check_a2f0d393d55a_6 e = finding check_a2f0d393d55a_6.role true ↔ e.sameCase = true ∧
    e.identity check_a2f0d393d55a_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a2f0d393d55a_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a2f0d393d55a_6.office check_a2f0d393d55a_6.remit = .yes :=
  seen_iff check_a2f0d393d55a_6 e
example : tests check_a2f0d393d55a_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
