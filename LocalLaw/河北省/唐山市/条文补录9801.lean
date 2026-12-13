import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《唐山市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605
原文节选
第十条（节选）　县道的建设项目年度计划由县级人民政府交通运输主管部门根据县道发展规划和工程项目的前期工作情况编制。
办理事项与权限核对
-/
def check_ac3e881e7463_10 : Rule :=
  ⟨"县道的建设项目年度计划", "县级人民政府交通运输主管部门", none, "根据县道发展规划和工程项目的前期工作情况编制", false⟩
theorem rule_ac3e881e7463_10 (e : Evidence) :
    review check_ac3e881e7463_10 e = seen check_ac3e881e7463_10 ↔
    e.scope check_ac3e881e7463_10.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ac3e881e7463_10.principal = .yes ∧ e.competent check_ac3e881e7463_10.principal check_ac3e881e7463_10.act = .yes ∧
    partnerStatus check_ac3e881e7463_10 e = .yes ∧ e.recorded check_ac3e881e7463_10.act = .yes :=
  seen_iff check_ac3e881e7463_10 e
example : tests check_ac3e881e7463_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
