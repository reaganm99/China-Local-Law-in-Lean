import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第五十四条（节选）　市人民代表大会及其常务委员会制定的地方性法规，其规定需要进一步明确具体含义或者制定后出现新的情况，需要明确适用地方性法规依据的，由常务委员会进行解释。
办理事项与权限核对
-/
def check_66c67b599b06_54 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规，其规定需要进一步明确具体含义或者制定后出现新的情况，需要明确适用地方性法规依据的，", "常务委员会", none, "进行解释", false⟩
theorem rule_66c67b599b06_54 (e : Evidence) :
    review check_66c67b599b06_54 e = seen check_66c67b599b06_54 ↔
    e.scope check_66c67b599b06_54.context = .yes ∧ e.linked = .yes ∧
    e.actor check_66c67b599b06_54.principal = .yes ∧ e.competent check_66c67b599b06_54.principal check_66c67b599b06_54.act = .yes ∧
    partnerStatus check_66c67b599b06_54 e = .yes ∧ e.recorded check_66c67b599b06_54.act = .yes :=
  seen_iff check_66c67b599b06_54 e
example : tests check_66c67b599b06_54 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
