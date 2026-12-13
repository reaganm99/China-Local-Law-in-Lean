import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第五十四条（节选）　社会服务的具体办法由市人民政府制定。
办理事项与权限核对
-/
def check_fadb820f5d6d_54 : Rule :=
  ⟨"社会服务的具体办法", "市人民政府", none, "制定", false⟩
theorem rule_fadb820f5d6d_54 (e : Evidence) :
    review check_fadb820f5d6d_54 e = seen check_fadb820f5d6d_54 ↔
    e.scope check_fadb820f5d6d_54.context = .yes ∧ e.linked = .yes ∧
    e.actor check_fadb820f5d6d_54.principal = .yes ∧ e.competent check_fadb820f5d6d_54.principal check_fadb820f5d6d_54.act = .yes ∧
    partnerStatus check_fadb820f5d6d_54 e = .yes ∧ e.recorded check_fadb820f5d6d_54.act = .yes :=
  seen_iff check_fadb820f5d6d_54 e
example : tests check_fadb820f5d6d_54 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
