import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第三十一条（节选）　实行一次审议的地方性法规案，在常务委员会全体会议上听取提案人的说明和法制委员会关于地方性法规草案审议结果的报告，由分组会议进行审议。
办理事项与权限核对
-/
def check_f406f8e72cc4_31 : Rule :=
  ⟨"实行一次审议的地方性法规案，在常务委员会全体会议上听取提案人的说明和法制委员会关于地方性法规草案审议结果的报告，", "分组会议", none, "进行审议", false⟩
theorem rule_f406f8e72cc4_31 (e : Evidence) :
    review check_f406f8e72cc4_31 e = seen check_f406f8e72cc4_31 ↔
    e.scope check_f406f8e72cc4_31.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f406f8e72cc4_31.principal = .yes ∧ e.competent check_f406f8e72cc4_31.principal check_f406f8e72cc4_31.act = .yes ∧
    partnerStatus check_f406f8e72cc4_31 e = .yes ∧ e.recorded check_f406f8e72cc4_31.act = .yes :=
  seen_iff check_f406f8e72cc4_31 e
example : tests check_f406f8e72cc4_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
