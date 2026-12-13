import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广元市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427205ce606f
原文节选
第四条（节选）　市、县（区）精神文明建设指导机构负责统筹推进本行政区域内的文明行为促进工作。
机构身份与职责记录
-/
def check_b4f5e94db980_4 : Rule :=
  ⟨"市、县（区）精神文明建设指导机构", "统筹推进本行政区域内的文明行为促进工作", .responsible⟩
theorem rule_b4f5e94db980_4 (e : Evidence) :
    review check_b4f5e94db980_4 e = finding check_b4f5e94db980_4.role true ↔ e.sameCase = true ∧
    e.identity check_b4f5e94db980_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b4f5e94db980_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b4f5e94db980_4.office check_b4f5e94db980_4.remit = .yes :=
  seen_iff check_b4f5e94db980_4 e
example : tests check_b4f5e94db980_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
