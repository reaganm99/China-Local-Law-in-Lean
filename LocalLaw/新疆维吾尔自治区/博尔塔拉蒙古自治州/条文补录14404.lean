import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《博尔塔拉蒙古自治州农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611591b824f47
原文节选
第二十二条（节选）　县（市）人民政府农业农村主管部门应当指导乡（镇）人民政府加强放牧管理，落实划片放牧、跟群放牧制度。
机构身份与应办事项记录
-/
def check_89e37bd3c846_22 : Rule :=
  ⟨"县（市）人民政府农业农村主管部门", "指导乡（镇）人民政府加强放牧管理，落实划片放牧、跟群放牧制度", .duty⟩
theorem rule_89e37bd3c846_22 (e : Evidence) :
    review check_89e37bd3c846_22 e = finding check_89e37bd3c846_22.role true ↔ e.sameCase = true ∧
    e.identity check_89e37bd3c846_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_89e37bd3c846_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_89e37bd3c846_22.office check_89e37bd3c846_22.remit = .yes :=
  seen_iff check_89e37bd3c846_22 e
example : tests check_89e37bd3c846_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
