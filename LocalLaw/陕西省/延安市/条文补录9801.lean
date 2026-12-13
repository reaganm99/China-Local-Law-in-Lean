import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第四十五条（节选）　社会服务的具体实施办法，由市人民政府制定。
办理事项与权限核对
-/
def check_ba56def81081_45 : Rule :=
  ⟨"社会服务的具体实施办法，", "市人民政府", none, "制定", false⟩
theorem rule_ba56def81081_45 (e : Evidence) :
    review check_ba56def81081_45 e = seen check_ba56def81081_45 ↔
    e.scope check_ba56def81081_45.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ba56def81081_45.principal = .yes ∧ e.competent check_ba56def81081_45.principal check_ba56def81081_45.act = .yes ∧
    partnerStatus check_ba56def81081_45 e = .yes ∧ e.recorded check_ba56def81081_45.act = .yes :=
  seen_iff check_ba56def81081_45 e
example : tests check_ba56def81081_45 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
