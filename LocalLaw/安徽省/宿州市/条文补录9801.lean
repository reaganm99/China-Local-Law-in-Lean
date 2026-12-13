import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《宿州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
原文节选
第十八条（节选）　公园移交后，当年度的绿化养护、卫生保洁等所需资金由接收单位向同级财政部门申报。
办理事项与权限核对
-/
def check_ad63e44c3c02_18 : Rule :=
  ⟨"公园移交后，当年度的绿化养护、卫生保洁等所需资金", "接收单位", none, "向同级财政部门申报", false⟩
theorem rule_ad63e44c3c02_18 (e : Evidence) :
    review check_ad63e44c3c02_18 e = seen check_ad63e44c3c02_18 ↔
    e.scope check_ad63e44c3c02_18.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ad63e44c3c02_18.principal = .yes ∧ e.competent check_ad63e44c3c02_18.principal check_ad63e44c3c02_18.act = .yes ∧
    partnerStatus check_ad63e44c3c02_18 e = .yes ∧ e.recorded check_ad63e44c3c02_18.act = .yes :=
  seen_iff check_ad63e44c3c02_18 e
example : tests check_ad63e44c3c02_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
