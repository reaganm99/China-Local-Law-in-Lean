import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《海口市民办教育促进和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f706860e5
原文节选
第五条（节选）　市、区劳动和社会保障部门以及民政、财政、价格、公安等行政部门在各自职责范围内，分别负责民办教育的有关工作。
同一办理主体的机构身份与职责记录
-/
def check_039f9bb9df6c_5 : Rule :=
  ⟨"市、区劳动和社会保障部门以及民政、财政、价格、公安等行政部门", "民办教育的有关工作", .responsible⟩
theorem rule_039f9bb9df6c_5 (e : Evidence) :
    review check_039f9bb9df6c_5 e = finding check_039f9bb9df6c_5.role true ↔ e.sameCase = true ∧
    e.identity check_039f9bb9df6c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_039f9bb9df6c_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_039f9bb9df6c_5.office check_039f9bb9df6c_5.remit = .yes :=
  seen_iff check_039f9bb9df6c_5 e
example : tests check_039f9bb9df6c_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
