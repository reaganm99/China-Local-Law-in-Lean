import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第三十八条（节选）　市、县（市）人民政府及其城乡规划主管部门应当依法及时向社会公示各类城乡规划，并且重点公开规划管理、监督检查和违法建设查处情况，接受公众的监督。
机构身份与应办事项记录
-/
def check_134f0ac6503e_38 : Rule :=
  ⟨"市、县（市）人民政府及其城乡规划主管部门", "依法及时向社会公示各类城乡规划，并且重点公开规划管理、监督检查和违法建设查处情况，接受公众的监督", .duty⟩
theorem rule_134f0ac6503e_38 (e : Evidence) :
    review check_134f0ac6503e_38 e = finding check_134f0ac6503e_38.role true ↔ e.sameCase = true ∧
    e.identity check_134f0ac6503e_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_134f0ac6503e_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_134f0ac6503e_38.office check_134f0ac6503e_38.remit = .yes :=
  seen_iff check_134f0ac6503e_38 e
example : tests check_134f0ac6503e_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
