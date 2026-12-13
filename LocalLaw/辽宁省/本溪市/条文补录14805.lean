import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《本溪市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f56bf76d2
原文节选
第二十三条（节选）　市、自治县、区人民政府应当向本级人民代表大会及其常务委员会报告非税收入的征收、管理、使用情况，接受本级人民代表大会及其常务委员会的监督。
机构身份与应办事项记录
-/
def check_2626df5d829c_23 : Rule :=
  ⟨"市、自治县、区人民政府", "向本级人民代表大会及其常务委员会报告非税收入的征收、管理、使用情况，接受本级人民代表大会及其常务委员会的监督", .duty⟩
theorem rule_2626df5d829c_23 (e : Evidence) :
    review check_2626df5d829c_23 e = finding check_2626df5d829c_23.role true ↔ e.sameCase = true ∧
    e.identity check_2626df5d829c_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2626df5d829c_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2626df5d829c_23.office check_2626df5d829c_23.remit = .yes :=
  seen_iff check_2626df5d829c_23 e
example : tests check_2626df5d829c_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
