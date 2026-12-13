import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文节选
第十九条（节选）　市精神文明建设指导委员会应当组织有关部门、单位和社会公众制定市民文明公约，并向社会公布。
机构身份与应办事项记录
-/
def check_1aff33edb91e_19 : Rule :=
  ⟨"市精神文明建设指导委员会", "组织有关部门、单位和社会公众制定市民文明公约，并向社会公布", .duty⟩
theorem rule_1aff33edb91e_19 (e : Evidence) :
    review check_1aff33edb91e_19 e = finding check_1aff33edb91e_19.role true ↔ e.sameCase = true ∧
    e.identity check_1aff33edb91e_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1aff33edb91e_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1aff33edb91e_19.office check_1aff33edb91e_19.remit = .yes :=
  seen_iff check_1aff33edb91e_19 e
example : tests check_1aff33edb91e_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
