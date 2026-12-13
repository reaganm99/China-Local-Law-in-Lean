import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第七条（节选）　涉及本市的特别重大事项以及规范市人民代表大会自身活动的事项等，需要制定地方性法规的，由市人民代表大会制定。
办理事项与权限核对
-/
def check_b81f696610d8_7 : Rule :=
  ⟨"涉及本市的特别重大事项以及规范市人民代表大会自身活动的事项等，需要制定地方性法规的，", "市人民代表大会", none, "制定", false⟩
theorem rule_b81f696610d8_7 (e : Evidence) :
    review check_b81f696610d8_7 e = seen check_b81f696610d8_7 ↔
    e.scope check_b81f696610d8_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b81f696610d8_7.principal = .yes ∧ e.competent check_b81f696610d8_7.principal check_b81f696610d8_7.act = .yes ∧
    partnerStatus check_b81f696610d8_7 e = .yes ∧ e.recorded check_b81f696610d8_7.act = .yes :=
  seen_iff check_b81f696610d8_7 e
example : tests check_b81f696610d8_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
