import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《宜昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
原文节选
第四十七条（节选）　社会服务实施办法由市人民政府另行制定。
办理事项与权限核对
-/
def check_ac409b269bea_47 : Rule :=
  ⟨"社会服务实施办法", "市人民政府", none, "另行制定", false⟩
theorem rule_ac409b269bea_47 (e : Evidence) :
    review check_ac409b269bea_47 e = seen check_ac409b269bea_47 ↔
    e.scope check_ac409b269bea_47.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ac409b269bea_47.principal = .yes ∧ e.competent check_ac409b269bea_47.principal check_ac409b269bea_47.act = .yes ∧
    partnerStatus check_ac409b269bea_47 e = .yes ∧ e.recorded check_ac409b269bea_47.act = .yes :=
  seen_iff check_ac409b269bea_47 e
example : tests check_ac409b269bea_47 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
