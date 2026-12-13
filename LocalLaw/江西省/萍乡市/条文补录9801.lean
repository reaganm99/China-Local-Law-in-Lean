import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第五十五条（节选）　市人民代表大会及其常务委员会制定的地方性法规，其规定需要进一步明确具体含义或者制定后出现新的情况，需要明确适用法规依据的，由常务委员会进行解释。
办理事项与权限核对
-/
def check_918c4982f5e0_55 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规，其规定需要进一步明确具体含义或者制定后出现新的情况，需要明确适用法规依据的，", "常务委员会", none, "进行解释", false⟩
theorem rule_918c4982f5e0_55 (e : Evidence) :
    review check_918c4982f5e0_55 e = seen check_918c4982f5e0_55 ↔
    e.scope check_918c4982f5e0_55.context = .yes ∧ e.linked = .yes ∧
    e.actor check_918c4982f5e0_55.principal = .yes ∧ e.competent check_918c4982f5e0_55.principal check_918c4982f5e0_55.act = .yes ∧
    partnerStatus check_918c4982f5e0_55 e = .yes ∧ e.recorded check_918c4982f5e0_55.act = .yes :=
  seen_iff check_918c4982f5e0_55 e
example : tests check_918c4982f5e0_55 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
