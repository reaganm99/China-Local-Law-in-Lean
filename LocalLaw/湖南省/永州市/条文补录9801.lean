import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《永州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
原文节选
第四十一条（节选）　社会服务的具体实施办法，由市人民政府制定。
办理事项与权限核对
-/
def check_3ac8cd2d41a5_41 : Rule :=
  ⟨"社会服务的具体实施办法，", "市人民政府", none, "制定", false⟩
theorem rule_3ac8cd2d41a5_41 (e : Evidence) :
    review check_3ac8cd2d41a5_41 e = seen check_3ac8cd2d41a5_41 ↔
    e.scope check_3ac8cd2d41a5_41.context = .yes ∧ e.linked = .yes ∧
    e.actor check_3ac8cd2d41a5_41.principal = .yes ∧ e.competent check_3ac8cd2d41a5_41.principal check_3ac8cd2d41a5_41.act = .yes ∧
    partnerStatus check_3ac8cd2d41a5_41 e = .yes ∧ e.recorded check_3ac8cd2d41a5_41.act = .yes :=
  seen_iff check_3ac8cd2d41a5_41 e
example : tests check_3ac8cd2d41a5_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
