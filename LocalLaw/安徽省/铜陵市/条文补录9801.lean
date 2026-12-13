import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《铜陵市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
原文节选
第十二条（节选）　养犬具体管理办法，由市人民政府另行制定。
办理事项与权限核对
-/
def check_96e99a09e514_12 : Rule :=
  ⟨"养犬具体管理办法，", "市人民政府", none, "另行制定", false⟩
theorem rule_96e99a09e514_12 (e : Evidence) :
    review check_96e99a09e514_12 e = seen check_96e99a09e514_12 ↔
    e.scope check_96e99a09e514_12.context = .yes ∧ e.linked = .yes ∧
    e.actor check_96e99a09e514_12.principal = .yes ∧ e.competent check_96e99a09e514_12.principal check_96e99a09e514_12.act = .yes ∧
    partnerStatus check_96e99a09e514_12 e = .yes ∧ e.recorded check_96e99a09e514_12.act = .yes :=
  seen_iff check_96e99a09e514_12 e
example : tests check_96e99a09e514_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
