import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《海东市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738
原文节选
第十八条（节选）　政府全额出资建设的管廊，由政府确定的单位负责运营管理。
办理事项与权限核对
-/
def check_b49acdd4bc7e_18 : Rule :=
  ⟨"政府全额出资建设的管廊，", "政府", none, "确定的单位负责运营管理", false⟩
theorem rule_b49acdd4bc7e_18 (e : Evidence) :
    review check_b49acdd4bc7e_18 e = seen check_b49acdd4bc7e_18 ↔
    e.scope check_b49acdd4bc7e_18.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b49acdd4bc7e_18.principal = .yes ∧ e.competent check_b49acdd4bc7e_18.principal check_b49acdd4bc7e_18.act = .yes ∧
    partnerStatus check_b49acdd4bc7e_18 e = .yes ∧ e.recorded check_b49acdd4bc7e_18.act = .yes :=
  seen_iff check_b49acdd4bc7e_18 e
example : tests check_b49acdd4bc7e_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
