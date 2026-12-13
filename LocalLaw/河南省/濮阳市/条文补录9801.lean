import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第三十八条（节选）　常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明，并将有关专门委员会的审议意见、地方性法规草案印发常务委员会会议，由分组会议进行初步审议。
办理事项与权限核对
-/
def check_8197d3d17f94_38 : Rule :=
  ⟨"常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明，并将有关专门委员会的审议意见、地方性法规草案印发常务委员会会议，", "分组会议", none, "进行初步审议", false⟩
theorem rule_8197d3d17f94_38 (e : Evidence) :
    review check_8197d3d17f94_38 e = seen check_8197d3d17f94_38 ↔
    e.scope check_8197d3d17f94_38.context = .yes ∧ e.linked = .yes ∧
    e.actor check_8197d3d17f94_38.principal = .yes ∧ e.competent check_8197d3d17f94_38.principal check_8197d3d17f94_38.act = .yes ∧
    partnerStatus check_8197d3d17f94_38 e = .yes ∧ e.recorded check_8197d3d17f94_38.act = .yes :=
  seen_iff check_8197d3d17f94_38 e
example : tests check_8197d3d17f94_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
