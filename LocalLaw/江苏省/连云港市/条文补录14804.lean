import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文节选
第三十三条（节选）　有关部门应当按照国家和省相关规定对不文明行为实施信用管理。
机构身份与应办事项记录
-/
def check_f27d0c44ca15_33 : Rule :=
  ⟨"有关部门", "按照国家和省相关规定对不文明行为实施信用管理", .duty⟩
theorem rule_f27d0c44ca15_33 (e : Evidence) :
    review check_f27d0c44ca15_33 e = finding check_f27d0c44ca15_33.role true ↔ e.sameCase = true ∧
    e.identity check_f27d0c44ca15_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f27d0c44ca15_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f27d0c44ca15_33.office check_f27d0c44ca15_33.remit = .yes :=
  seen_iff check_f27d0c44ca15_33 e
example : tests check_f27d0c44ca15_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
