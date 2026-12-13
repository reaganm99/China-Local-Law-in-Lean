import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第二十条（节选）　公司、合伙企业的经营范围由章程、合伙协议载明并以登记机关登记为准。
办理事项与权限核对
-/
def check_9722add26f57_20 : Rule :=
  ⟨"公司、合伙企业的经营范围", "章程、合伙协议载明并以登记机关", none, "登记为准", false⟩
theorem rule_9722add26f57_20 (e : Evidence) :
    review check_9722add26f57_20 e = seen check_9722add26f57_20 ↔
    e.scope check_9722add26f57_20.context = .yes ∧ e.linked = .yes ∧
    e.actor check_9722add26f57_20.principal = .yes ∧ e.competent check_9722add26f57_20.principal check_9722add26f57_20.act = .yes ∧
    partnerStatus check_9722add26f57_20 e = .yes ∧ e.recorded check_9722add26f57_20.act = .yes :=
  seen_iff check_9722add26f57_20 e
example : tests check_9722add26f57_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
