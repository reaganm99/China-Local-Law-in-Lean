import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第四十一条（节选）　常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明、有关专门委员会的审议报告或者常务委员会有关工作机构的审查报告，由分组会议进行初步审议。
办理事项与权限核对
-/
def check_39c4f781ddd1_41 : Rule :=
  ⟨"常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明、有关专门委员会的审议报告或者常务委员会有关工作机构的审查报告，", "分组会议", none, "进行初步审议", false⟩
theorem rule_39c4f781ddd1_41 (e : Evidence) :
    review check_39c4f781ddd1_41 e = seen check_39c4f781ddd1_41 ↔
    e.scope check_39c4f781ddd1_41.context = .yes ∧ e.linked = .yes ∧
    e.actor check_39c4f781ddd1_41.principal = .yes ∧ e.competent check_39c4f781ddd1_41.principal check_39c4f781ddd1_41.act = .yes ∧
    partnerStatus check_39c4f781ddd1_41 e = .yes ∧ e.recorded check_39c4f781ddd1_41.act = .yes :=
  seen_iff check_39c4f781ddd1_41 e
example : tests check_39c4f781ddd1_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
