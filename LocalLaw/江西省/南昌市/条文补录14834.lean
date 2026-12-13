import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第三十三条（节选）　常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明和有关专门委员会的审议意见报告，然后由会议进行审议。
办理事项与权限核对
-/
def check_3147a4f1ca12_33 : Rule :=
  ⟨"常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明和有关专门委员会的审议意见报告，然后", "会议", none, "进行审议", false⟩
theorem rule_3147a4f1ca12_33 (e : Evidence) :
    review check_3147a4f1ca12_33 e = seen check_3147a4f1ca12_33 ↔
    e.scope check_3147a4f1ca12_33.context = .yes ∧ e.linked = .yes ∧
    e.actor check_3147a4f1ca12_33.principal = .yes ∧ e.competent check_3147a4f1ca12_33.principal check_3147a4f1ca12_33.act = .yes ∧
    partnerStatus check_3147a4f1ca12_33 e = .yes ∧ e.recorded check_3147a4f1ca12_33.act = .yes :=
  seen_iff check_3147a4f1ca12_33 e
example : tests check_3147a4f1ca12_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
