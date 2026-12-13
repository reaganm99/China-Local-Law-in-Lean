import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《许昌市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f5a688d470c
原文节选
第二十二条（节选）　具体保护管理区域范围由贾鲁河流域县级人民政府划定并向社会公布。
办理事项与权限核对
-/
def check_603d82e533de_22 : Rule :=
  ⟨"具体保护管理区域范围", "贾鲁河流域县级人民政府", none, "划定并向社会公布", false⟩
theorem rule_603d82e533de_22 (e : Evidence) :
    review check_603d82e533de_22 e = seen check_603d82e533de_22 ↔
    e.scope check_603d82e533de_22.context = .yes ∧ e.linked = .yes ∧
    e.actor check_603d82e533de_22.principal = .yes ∧ e.competent check_603d82e533de_22.principal check_603d82e533de_22.act = .yes ∧
    partnerStatus check_603d82e533de_22 e = .yes ∧ e.recorded check_603d82e533de_22.act = .yes :=
  seen_iff check_603d82e533de_22 e
example : tests check_603d82e533de_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
