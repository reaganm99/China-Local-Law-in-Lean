import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第五十一条（节选）　常务委员会有关工作机构研究拟订地方性法规解释草案，由主任会议提请常务委员会会议审议。
办理事项与权限核对
-/
def check_6a70113aa015_51 : Rule :=
  ⟨"常务委员会有关工作机构研究拟订地方性法规解释草案，", "主任会议", none, "提请常务委员会会议审议", false⟩
theorem rule_6a70113aa015_51 (e : Evidence) :
    review check_6a70113aa015_51 e = seen check_6a70113aa015_51 ↔
    e.scope check_6a70113aa015_51.context = .yes ∧ e.linked = .yes ∧
    e.actor check_6a70113aa015_51.principal = .yes ∧ e.competent check_6a70113aa015_51.principal check_6a70113aa015_51.act = .yes ∧
    partnerStatus check_6a70113aa015_51 e = .yes ∧ e.recorded check_6a70113aa015_51.act = .yes :=
  seen_iff check_6a70113aa015_51 e
example : tests check_6a70113aa015_51 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
