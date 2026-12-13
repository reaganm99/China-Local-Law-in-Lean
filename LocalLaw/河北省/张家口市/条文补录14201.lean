import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《张家口市禁牧条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01624b23587634c6
原文节选
第二十条（节选）　县级人民政府可以依据本条例制定具体实施办法。
机构身份与可选事项记录
-/
def check_c0ec61b188f2_20 : Rule :=
  ⟨"县级人民政府", "依据本条例制定具体实施办法", .permission⟩
theorem rule_c0ec61b188f2_20 (e : Evidence) :
    review check_c0ec61b188f2_20 e = finding check_c0ec61b188f2_20.role true ↔ e.sameCase = true ∧
    e.identity check_c0ec61b188f2_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c0ec61b188f2_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c0ec61b188f2_20.office check_c0ec61b188f2_20.remit = .yes :=
  seen_iff check_c0ec61b188f2_20 e
example : tests check_c0ec61b188f2_20 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
