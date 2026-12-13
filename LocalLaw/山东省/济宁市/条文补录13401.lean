import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文节选
第四十二条（节选）　市场监管、商务等部门应当各负其责、强化配合，加强合法、诚信经营宣传，依法处理纠纷，制止不文明经营行为，依法查处欺诈消费者、不公平竞争等违法经营行为。
机构身份与应办事项记录
-/
def check_cc49fe915bac_42 : Rule :=
  ⟨"市场监管、商务等部门", "各负其责、强化配合，加强合法、诚信经营宣传，依法处理纠纷，制止不文明经营行为，依法查处欺诈消费者、不公平竞争等违法经营行为", .duty⟩
theorem rule_cc49fe915bac_42 (e : Evidence) :
    review check_cc49fe915bac_42 e = finding check_cc49fe915bac_42.role true ↔ e.sameCase = true ∧
    e.identity check_cc49fe915bac_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc49fe915bac_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc49fe915bac_42.office check_cc49fe915bac_42.remit = .yes :=
  seen_iff check_cc49fe915bac_42 e
example : tests check_cc49fe915bac_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
