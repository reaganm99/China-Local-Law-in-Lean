import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《渭南市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828e7fbfd15df
原文节选
第十五条（节选）　二次供水设施的运行、维护与管理应有专门的单位和人员，也可由供水单位实施专业化管理。
办理事项与权限核对
-/
def check_ce0b0a05f96d_15 : Rule :=
  ⟨"二次供水设施的运行、维护与管理应有专门的单位和人员，也可", "供水单位", none, "实施专业化管理", false⟩
theorem rule_ce0b0a05f96d_15 (e : Evidence) :
    review check_ce0b0a05f96d_15 e = seen check_ce0b0a05f96d_15 ↔
    e.scope check_ce0b0a05f96d_15.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ce0b0a05f96d_15.principal = .yes ∧ e.competent check_ce0b0a05f96d_15.principal check_ce0b0a05f96d_15.act = .yes ∧
    partnerStatus check_ce0b0a05f96d_15 e = .yes ∧ e.recorded check_ce0b0a05f96d_15.act = .yes :=
  seen_iff check_ce0b0a05f96d_15 e
example : tests check_ce0b0a05f96d_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
