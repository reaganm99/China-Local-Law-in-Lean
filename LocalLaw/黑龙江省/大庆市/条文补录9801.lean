import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第六十五条（节选）　对实行三次常务委员会会议审议的地方性法规案，常务委员会会议第一次审议时，由提案人向全体会议作说明。
办理事项与权限核对
-/
def check_11d725c005da_65 : Rule :=
  ⟨"对实行三次常务委员会会议审议的地方性法规案，常务委员会会议第一次审议时，", "提案人向全体会议", none, "作说明", false⟩
theorem rule_11d725c005da_65 (e : Evidence) :
    review check_11d725c005da_65 e = seen check_11d725c005da_65 ↔
    e.scope check_11d725c005da_65.context = .yes ∧ e.linked = .yes ∧
    e.actor check_11d725c005da_65.principal = .yes ∧ e.competent check_11d725c005da_65.principal check_11d725c005da_65.act = .yes ∧
    partnerStatus check_11d725c005da_65 e = .yes ∧ e.recorded check_11d725c005da_65.act = .yes :=
  seen_iff check_11d725c005da_65 e
example : tests check_11d725c005da_65 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
