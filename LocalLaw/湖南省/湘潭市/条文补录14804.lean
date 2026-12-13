import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《湘潭市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
原文节选
第四条（节选）　市、县（市、区）人民政府应当将平安建设工作经费列入政府财政预算。
机构身份与应办事项记录
-/
def check_12f1d109c61f_4 : Rule :=
  ⟨"市、县（市、区）人民政府", "将平安建设工作经费列入政府财政预算", .duty⟩
theorem rule_12f1d109c61f_4 (e : Evidence) :
    review check_12f1d109c61f_4 e = finding check_12f1d109c61f_4.role true ↔ e.sameCase = true ∧
    e.identity check_12f1d109c61f_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_12f1d109c61f_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_12f1d109c61f_4.office check_12f1d109c61f_4.remit = .yes :=
  seen_iff check_12f1d109c61f_4 e
example : tests check_12f1d109c61f_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
