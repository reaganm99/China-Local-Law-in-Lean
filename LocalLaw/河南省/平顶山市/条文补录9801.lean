import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《平顶山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182112af88e3361
原文节选
第二十一条（节选）　政务服务标准化、规范化、便利化的具体办法由市人民政府制定。
办理事项与权限核对
-/
def check_06d138934ef5_21 : Rule :=
  ⟨"政务服务标准化、规范化、便利化的具体办法", "市人民政府", none, "制定", false⟩
theorem rule_06d138934ef5_21 (e : Evidence) :
    review check_06d138934ef5_21 e = seen check_06d138934ef5_21 ↔
    e.scope check_06d138934ef5_21.context = .yes ∧ e.linked = .yes ∧
    e.actor check_06d138934ef5_21.principal = .yes ∧ e.competent check_06d138934ef5_21.principal check_06d138934ef5_21.act = .yes ∧
    partnerStatus check_06d138934ef5_21 e = .yes ∧ e.recorded check_06d138934ef5_21.act = .yes :=
  seen_iff check_06d138934ef5_21 e
example : tests check_06d138934ef5_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
