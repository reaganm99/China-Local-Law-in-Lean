import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《黔东南苗族侗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db47b712a500c
原文节选
第二十四条（节选）　常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明和有关专门委员会的审议意见，由会议进行审议。
办理事项与权限核对
-/
def check_0e5a96aecc88_24 : Rule :=
  ⟨"常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明和有关专门委员会的审议意见，", "会议", none, "进行审议", false⟩
theorem rule_0e5a96aecc88_24 (e : Evidence) :
    review check_0e5a96aecc88_24 e = seen check_0e5a96aecc88_24 ↔
    e.scope check_0e5a96aecc88_24.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0e5a96aecc88_24.principal = .yes ∧ e.competent check_0e5a96aecc88_24.principal check_0e5a96aecc88_24.act = .yes ∧
    partnerStatus check_0e5a96aecc88_24 e = .yes ∧ e.recorded check_0e5a96aecc88_24.act = .yes :=
  seen_iff check_0e5a96aecc88_24 e
example : tests check_0e5a96aecc88_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
