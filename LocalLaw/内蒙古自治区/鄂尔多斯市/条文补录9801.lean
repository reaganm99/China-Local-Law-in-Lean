import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第三十六条（节选）　常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明，由分组会议进行审议。
办理事项与权限核对
-/
def check_9a8ce6c14dde_36 : Rule :=
  ⟨"常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明，", "分组会议", none, "进行审议", false⟩
theorem rule_9a8ce6c14dde_36 (e : Evidence) :
    review check_9a8ce6c14dde_36 e = seen check_9a8ce6c14dde_36 ↔
    e.scope check_9a8ce6c14dde_36.context = .yes ∧ e.linked = .yes ∧
    e.actor check_9a8ce6c14dde_36.principal = .yes ∧ e.competent check_9a8ce6c14dde_36.principal check_9a8ce6c14dde_36.act = .yes ∧
    partnerStatus check_9a8ce6c14dde_36 e = .yes ∧ e.recorded check_9a8ce6c14dde_36.act = .yes :=
  seen_iff check_9a8ce6c14dde_36 e
example : tests check_9a8ce6c14dde_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
