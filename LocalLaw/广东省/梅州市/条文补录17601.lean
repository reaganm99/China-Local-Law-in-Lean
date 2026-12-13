import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《梅州市客家围龙屋保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a
原文节选
第八条（节选）　市人民政府成立客家围龙屋保护专家委员会，负责客家围龙屋保护的咨询、指导、评审相关工作。
同一办理主体的机构身份与职责记录
-/
def check_45641bf89798_8 : Rule :=
  ⟨"市人民政府成立客家围龙屋保护专家委员会", "客家围龙屋保护的咨询、指导、评审相关工作", .responsible⟩
theorem rule_45641bf89798_8 (e : Evidence) :
    review check_45641bf89798_8 e = finding check_45641bf89798_8.role true ↔ e.sameCase = true ∧
    e.identity check_45641bf89798_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_45641bf89798_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_45641bf89798_8.office check_45641bf89798_8.remit = .yes :=
  seen_iff check_45641bf89798_8 e
example : tests check_45641bf89798_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
