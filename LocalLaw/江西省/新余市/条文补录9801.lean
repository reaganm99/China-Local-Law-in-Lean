import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第五十条（节选）　市人民代表大会及其常务委员会制定的地方性法规，其规定需要进一步明确具体含义或者制定后出现新的情况，需要明确适用地方性法规依据的，由常务委员会进行解释。
办理事项与权限核对
-/
def check_f74f5f7998ea_50 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规，其规定需要进一步明确具体含义或者制定后出现新的情况，需要明确适用地方性法规依据的，", "常务委员会", none, "进行解释", false⟩
theorem rule_f74f5f7998ea_50 (e : Evidence) :
    review check_f74f5f7998ea_50 e = seen check_f74f5f7998ea_50 ↔
    e.scope check_f74f5f7998ea_50.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f74f5f7998ea_50.principal = .yes ∧ e.competent check_f74f5f7998ea_50.principal check_f74f5f7998ea_50.act = .yes ∧
    partnerStatus check_f74f5f7998ea_50 e = .yes ∧ e.recorded check_f74f5f7998ea_50.act = .yes :=
  seen_iff check_f74f5f7998ea_50 e
example : tests check_f74f5f7998ea_50 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
