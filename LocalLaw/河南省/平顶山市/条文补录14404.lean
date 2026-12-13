import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
原文节选
第四条（节选）　市、县（市、区）精神文明建设指导委员会负责统筹本行政区域内的文明行为促进工作，研究解决文明行为促进工作中的重大问题。
机构身份与职责记录
-/
def check_050614f793e3_4 : Rule :=
  ⟨"市、县（市、区）精神文明建设指导委员会", "统筹本行政区域内的文明行为促进工作，研究解决文明行为促进工作中的重大问题", .responsible⟩
theorem rule_050614f793e3_4 (e : Evidence) :
    review check_050614f793e3_4 e = finding check_050614f793e3_4.role true ↔ e.sameCase = true ∧
    e.identity check_050614f793e3_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_050614f793e3_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_050614f793e3_4.office check_050614f793e3_4.remit = .yes :=
  seen_iff check_050614f793e3_4 e
example : tests check_050614f793e3_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
