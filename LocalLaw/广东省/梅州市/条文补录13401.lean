import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《梅州市客家围龙屋保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a
原文节选
第二十四条（节选）　县级人民政府文物主管部门可以与客家围龙屋所有权人或者使用权人、管理人通过依法签订保护责任书的方式，明确所有权人或者使用权人、管理人对客家围龙屋保护的权利义务。
机构身份与可选事项记录
-/
def check_45641bf89798_24 : Rule :=
  ⟨"县级人民政府文物主管部门", "与客家围龙屋所有权人或者使用权人、管理人通过依法签订保护责任书的方式，明确所有权人或者使用权人、管理人对客家围龙屋保护的权利义务", .permission⟩
theorem rule_45641bf89798_24 (e : Evidence) :
    review check_45641bf89798_24 e = finding check_45641bf89798_24.role true ↔ e.sameCase = true ∧
    e.identity check_45641bf89798_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_45641bf89798_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_45641bf89798_24.office check_45641bf89798_24.remit = .yes :=
  seen_iff check_45641bf89798_24 e
example : tests check_45641bf89798_24 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
