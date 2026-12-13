import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第二十五条（节选）　实行收费的公园，门票价格由价格行政主管部门核定。
办理事项与权限核对
-/
def check_53f630ee850d_25 : Rule :=
  ⟨"实行收费的公园，门票价格", "价格行政主管部门", none, "核定", false⟩
theorem rule_53f630ee850d_25 (e : Evidence) :
    review check_53f630ee850d_25 e = seen check_53f630ee850d_25 ↔
    e.scope check_53f630ee850d_25.context = .yes ∧ e.linked = .yes ∧
    e.actor check_53f630ee850d_25.principal = .yes ∧ e.competent check_53f630ee850d_25.principal check_53f630ee850d_25.act = .yes ∧
    partnerStatus check_53f630ee850d_25 e = .yes ∧ e.recorded check_53f630ee850d_25.act = .yes :=
  seen_iff check_53f630ee850d_25 e
example : tests check_53f630ee850d_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第七条（节选）　规定本市特别重大事项的地方性法规，由市人民代表大会通过。
办理事项与权限核对
-/
def check_1cf7b48db569_7 : Rule :=
  ⟨"规定本市特别重大事项的地方性法规，", "市人民代表大会", none, "通过", false⟩
theorem rule_1cf7b48db569_7 (e : Evidence) :
    review check_1cf7b48db569_7 e = seen check_1cf7b48db569_7 ↔
    e.scope check_1cf7b48db569_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_1cf7b48db569_7.principal = .yes ∧ e.competent check_1cf7b48db569_7.principal check_1cf7b48db569_7.act = .yes ∧
    partnerStatus check_1cf7b48db569_7 e = .yes ∧ e.recorded check_1cf7b48db569_7.act = .yes :=
  seen_iff check_1cf7b48db569_7 e
example : tests check_1cf7b48db569_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
