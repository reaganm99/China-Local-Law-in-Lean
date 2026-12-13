import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第三十九条（节选）　常务委员会会议第一次审议法规案时，在全体会议上听取提案人的说明，由分组会议进行初步审议。
办理事项与权限核对
-/
def check_a4c7a87c16d3_39 : Rule :=
  ⟨"常务委员会会议第一次审议法规案时，在全体会议上听取提案人的说明，", "分组会议", none, "进行初步审议", false⟩
theorem rule_a4c7a87c16d3_39 (e : Evidence) :
    review check_a4c7a87c16d3_39 e = seen check_a4c7a87c16d3_39 ↔
    e.scope check_a4c7a87c16d3_39.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a4c7a87c16d3_39.principal = .yes ∧ e.competent check_a4c7a87c16d3_39.principal check_a4c7a87c16d3_39.act = .yes ∧
    partnerStatus check_a4c7a87c16d3_39 e = .yes ∧ e.recorded check_a4c7a87c16d3_39.act = .yes :=
  seen_iff check_a4c7a87c16d3_39 e
example : tests check_a4c7a87c16d3_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
