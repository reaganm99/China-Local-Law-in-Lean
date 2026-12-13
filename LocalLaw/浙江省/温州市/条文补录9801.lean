import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第二十九条（节选）　常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明，再结合有关专门委员会的书面审议意见，由分组会议进行审议。
办理事项与权限核对
-/
def check_e2036c93dbaf_29 : Rule :=
  ⟨"常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明，再结合有关专门委员会的书面审议意见，", "分组会议", none, "进行审议", false⟩
theorem rule_e2036c93dbaf_29 (e : Evidence) :
    review check_e2036c93dbaf_29 e = seen check_e2036c93dbaf_29 ↔
    e.scope check_e2036c93dbaf_29.context = .yes ∧ e.linked = .yes ∧
    e.actor check_e2036c93dbaf_29.principal = .yes ∧ e.competent check_e2036c93dbaf_29.principal check_e2036c93dbaf_29.act = .yes ∧
    partnerStatus check_e2036c93dbaf_29 e = .yes ∧ e.recorded check_e2036c93dbaf_29.act = .yes :=
  seen_iff check_e2036c93dbaf_29 e
example : tests check_e2036c93dbaf_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
