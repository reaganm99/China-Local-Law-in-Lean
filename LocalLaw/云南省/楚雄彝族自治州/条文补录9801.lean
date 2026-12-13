import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《楚雄彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d
原文节选
第二十八条（节选）　向常务委员会提出的地方性法规案，由常务委员会办公室统一签收、登记，并分送有关委员会。
办理事项与权限核对
-/
def check_8758a9f61eb9_28 : Rule :=
  ⟨"向常务委员会提出的地方性法规案，", "常务委员会办公室", none, "统一签收、登记，并分送有关委员会", false⟩
theorem rule_8758a9f61eb9_28 (e : Evidence) :
    review check_8758a9f61eb9_28 e = seen check_8758a9f61eb9_28 ↔
    e.scope check_8758a9f61eb9_28.context = .yes ∧ e.linked = .yes ∧
    e.actor check_8758a9f61eb9_28.principal = .yes ∧ e.competent check_8758a9f61eb9_28.principal check_8758a9f61eb9_28.act = .yes ∧
    partnerStatus check_8758a9f61eb9_28 e = .yes ∧ e.recorded check_8758a9f61eb9_28.act = .yes :=
  seen_iff check_8758a9f61eb9_28 e
example : tests check_8758a9f61eb9_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
