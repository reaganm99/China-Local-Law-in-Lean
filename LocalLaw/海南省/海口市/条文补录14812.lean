import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第十一条（节选）　实行自行管理的，共有部分的日常管理责任由房屋安全责任人依法共同承担。
办理事项与权限核对
-/
def check_60382a2061a4_11 : Rule :=
  ⟨"实行自行管理的，共有部分的日常管理责任", "房屋安全责任人", none, "依法共同承担", false⟩
theorem rule_60382a2061a4_11 (e : Evidence) :
    review check_60382a2061a4_11 e = seen check_60382a2061a4_11 ↔
    e.scope check_60382a2061a4_11.context = .yes ∧ e.linked = .yes ∧
    e.actor check_60382a2061a4_11.principal = .yes ∧ e.competent check_60382a2061a4_11.principal check_60382a2061a4_11.act = .yes ∧
    partnerStatus check_60382a2061a4_11 e = .yes ∧ e.recorded check_60382a2061a4_11.act = .yes :=
  seen_iff check_60382a2061a4_11 e
example : tests check_60382a2061a4_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
