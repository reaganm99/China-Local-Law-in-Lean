import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第五条（节选）　市人民代表大会及其常务委员会负责立法工作的组织协调，发挥在立法工作中的主导作用。
机构身份与职责记录
-/
def check_979ba8366144_5 : Rule :=
  ⟨"市人民代表大会及其常务委员会", "立法工作的组织协调，发挥在立法工作中的主导作用", .responsible⟩
theorem rule_979ba8366144_5 (e : Evidence) :
    review check_979ba8366144_5 e = finding check_979ba8366144_5.role true ↔ e.sameCase = true ∧
    e.identity check_979ba8366144_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_979ba8366144_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_979ba8366144_5.office check_979ba8366144_5.remit = .yes :=
  seen_iff check_979ba8366144_5 e
example : tests check_979ba8366144_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
