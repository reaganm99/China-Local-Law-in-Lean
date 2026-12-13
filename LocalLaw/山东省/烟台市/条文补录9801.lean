import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第三条（节选）　规定本市特别重大事项的地方性法规,由市人民代表大会通过。
办理事项与权限核对
-/
def check_77fa3048e858_3 : Rule :=
  ⟨"规定本市特别重大事项的地方性法规,", "市人民代表大会", none, "通过", false⟩
theorem rule_77fa3048e858_3 (e : Evidence) :
    review check_77fa3048e858_3 e = seen check_77fa3048e858_3 ↔
    e.scope check_77fa3048e858_3.context = .yes ∧ e.linked = .yes ∧
    e.actor check_77fa3048e858_3.principal = .yes ∧ e.competent check_77fa3048e858_3.principal check_77fa3048e858_3.act = .yes ∧
    partnerStatus check_77fa3048e858_3 e = .yes ∧ e.recorded check_77fa3048e858_3.act = .yes :=
  seen_iff check_77fa3048e858_3 e
example : tests check_77fa3048e858_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
