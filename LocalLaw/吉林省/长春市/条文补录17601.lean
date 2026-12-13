import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文节选
第八条（节选）　市、县（市）、区各类档案馆，负责所保管档案的安全保护工作。
同一办理主体的机构身份与职责记录
-/
def check_9ee2f44c6a15_8 : Rule :=
  ⟨"市、县（市）、区各类档案馆", "所保管档案的安全保护工作", .responsible⟩
theorem rule_9ee2f44c6a15_8 (e : Evidence) :
    review check_9ee2f44c6a15_8 e = finding check_9ee2f44c6a15_8.role true ↔ e.sameCase = true ∧
    e.identity check_9ee2f44c6a15_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9ee2f44c6a15_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9ee2f44c6a15_8.office check_9ee2f44c6a15_8.remit = .yes :=
  seen_iff check_9ee2f44c6a15_8 e
example : tests check_9ee2f44c6a15_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
