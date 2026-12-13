import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《榆林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186151f99037bc7
原文节选
第三十五条（节选）　社会服务的具体实施办法，由市人民政府制定。
办理事项与权限核对
-/
def check_e047652abb26_35 : Rule :=
  ⟨"社会服务的具体实施办法，", "市人民政府", none, "制定", false⟩
theorem rule_e047652abb26_35 (e : Evidence) :
    review check_e047652abb26_35 e = seen check_e047652abb26_35 ↔
    e.scope check_e047652abb26_35.context = .yes ∧ e.linked = .yes ∧
    e.actor check_e047652abb26_35.principal = .yes ∧ e.competent check_e047652abb26_35.principal check_e047652abb26_35.act = .yes ∧
    partnerStatus check_e047652abb26_35 e = .yes ∧ e.recorded check_e047652abb26_35.act = .yes :=
  seen_iff check_e047652abb26_35 e
example : tests check_e047652abb26_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
