import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第四十三条（节选）　宣誓仪式由主席团组织。
办理事项与权限核对
-/
def check_e565cc57b887_43 : Rule :=
  ⟨"宣誓仪式", "主席团", none, "组织", false⟩
theorem rule_e565cc57b887_43 (e : Evidence) :
    review check_e565cc57b887_43 e = seen check_e565cc57b887_43 ↔
    e.scope check_e565cc57b887_43.context = .yes ∧ e.linked = .yes ∧
    e.actor check_e565cc57b887_43.principal = .yes ∧ e.competent check_e565cc57b887_43.principal check_e565cc57b887_43.act = .yes ∧
    partnerStatus check_e565cc57b887_43 e = .yes ∧ e.recorded check_e565cc57b887_43.act = .yes :=
  seen_iff check_e565cc57b887_43 e
example : tests check_e565cc57b887_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
