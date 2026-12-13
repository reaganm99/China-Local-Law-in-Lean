import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《来宾市忻城土司文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638a6c7c263433
原文节选
第二十三条（节选）　具体办法由忻城县人民政府根据相关法律法规制定。
办理事项与权限核对
-/
def check_d6eb366b492e_23 : Rule :=
  ⟨"具体办法", "忻城县人民政府", none, "根据相关法律法规制定", false⟩
theorem rule_d6eb366b492e_23 (e : Evidence) :
    review check_d6eb366b492e_23 e = seen check_d6eb366b492e_23 ↔
    e.scope check_d6eb366b492e_23.context = .yes ∧ e.linked = .yes ∧
    e.actor check_d6eb366b492e_23.principal = .yes ∧ e.competent check_d6eb366b492e_23.principal check_d6eb366b492e_23.act = .yes ∧
    partnerStatus check_d6eb366b492e_23 e = .yes ∧ e.recorded check_d6eb366b492e_23.act = .yes :=
  seen_iff check_d6eb366b492e_23 e
example : tests check_d6eb366b492e_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
