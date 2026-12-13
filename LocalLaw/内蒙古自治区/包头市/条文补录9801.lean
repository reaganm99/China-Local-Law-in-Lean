import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第七十一条（节选）　制定地方性法规的经费，由市人民政府财政部门根据市人民代表大会常务委员会编制的立法计划列入预算。
办理事项与权限核对
-/
def check_3cb1c0258161_71 : Rule :=
  ⟨"制定地方性法规的经费，", "市人民政府财政部门", none, "根据市人民代表大会常务委员会编制的立法计划列入预算", false⟩
theorem rule_3cb1c0258161_71 (e : Evidence) :
    review check_3cb1c0258161_71 e = seen check_3cb1c0258161_71 ↔
    e.scope check_3cb1c0258161_71.context = .yes ∧ e.linked = .yes ∧
    e.actor check_3cb1c0258161_71.principal = .yes ∧ e.competent check_3cb1c0258161_71.principal check_3cb1c0258161_71.act = .yes ∧
    partnerStatus check_3cb1c0258161_71 e = .yes ∧ e.recorded check_3cb1c0258161_71.act = .yes :=
  seen_iff check_3cb1c0258161_71 e
example : tests check_3cb1c0258161_71 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
