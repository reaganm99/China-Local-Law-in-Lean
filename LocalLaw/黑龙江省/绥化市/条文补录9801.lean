import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第五十七条（节选）　常务委员会会议实行一次审议的地方性法规案，在全体会议上听取提案人的说明，由分组会议进行审议。
办理事项与权限核对
-/
def check_6afa2c987780_57 : Rule :=
  ⟨"常务委员会会议实行一次审议的地方性法规案，在全体会议上听取提案人的说明，", "分组会议", none, "进行审议", false⟩
theorem rule_6afa2c987780_57 (e : Evidence) :
    review check_6afa2c987780_57 e = seen check_6afa2c987780_57 ↔
    e.scope check_6afa2c987780_57.context = .yes ∧ e.linked = .yes ∧
    e.actor check_6afa2c987780_57.principal = .yes ∧ e.competent check_6afa2c987780_57.principal check_6afa2c987780_57.act = .yes ∧
    partnerStatus check_6afa2c987780_57 e = .yes ∧ e.recorded check_6afa2c987780_57.act = .yes :=
  seen_iff check_6afa2c987780_57 e
example : tests check_6afa2c987780_57 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第五十八条（节选）　常务委员会会议实行二次审议的地方性法规案，常务委员会会议第一次审议法规案时，在全体会议上听取提案人的说明，由分组会议进行初步审议。
办理事项与权限核对
-/
def check_6afa2c987780_58 : Rule :=
  ⟨"常务委员会会议实行二次审议的地方性法规案，常务委员会会议第一次审议法规案时，在全体会议上听取提案人的说明，", "分组会议", none, "进行初步审议", false⟩
theorem rule_6afa2c987780_58 (e : Evidence) :
    review check_6afa2c987780_58 e = seen check_6afa2c987780_58 ↔
    e.scope check_6afa2c987780_58.context = .yes ∧ e.linked = .yes ∧
    e.actor check_6afa2c987780_58.principal = .yes ∧ e.competent check_6afa2c987780_58.principal check_6afa2c987780_58.act = .yes ∧
    partnerStatus check_6afa2c987780_58 e = .yes ∧ e.recorded check_6afa2c987780_58.act = .yes :=
  seen_iff check_6afa2c987780_58 e
example : tests check_6afa2c987780_58 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
