import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《云浮市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814d46f17d5f25
原文节选
第八条（节选）　国家机关应当在文明行为促进工作中发挥示范作用。
机构身份与应办事项记录
-/
def check_d797307f3cdf_8 : Rule :=
  ⟨"国家机关", "在文明行为促进工作中发挥示范作用", .duty⟩
theorem rule_d797307f3cdf_8 (e : Evidence) :
    review check_d797307f3cdf_8 e = finding check_d797307f3cdf_8.role true ↔ e.sameCase = true ∧
    e.identity check_d797307f3cdf_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d797307f3cdf_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d797307f3cdf_8.office check_d797307f3cdf_8.remit = .yes :=
  seen_iff check_d797307f3cdf_8 e
example : tests check_d797307f3cdf_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
