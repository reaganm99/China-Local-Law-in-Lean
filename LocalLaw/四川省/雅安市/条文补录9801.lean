import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《雅安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda878fb21dba
原文节选
第三十一条（节选）　社会服务的具体办法由市人民政府制定。
办理事项与权限核对
-/
def check_b9cd9e1204d7_31 : Rule :=
  ⟨"社会服务的具体办法", "市人民政府", none, "制定", false⟩
theorem rule_b9cd9e1204d7_31 (e : Evidence) :
    review check_b9cd9e1204d7_31 e = seen check_b9cd9e1204d7_31 ↔
    e.scope check_b9cd9e1204d7_31.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b9cd9e1204d7_31.principal = .yes ∧ e.competent check_b9cd9e1204d7_31.principal check_b9cd9e1204d7_31.act = .yes ∧
    partnerStatus check_b9cd9e1204d7_31 e = .yes ∧ e.recorded check_b9cd9e1204d7_31.act = .yes :=
  seen_iff check_b9cd9e1204d7_31 e
example : tests check_b9cd9e1204d7_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
