import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第四十五条（节选）　常务委员会会议第一次审议法规案时，在全体会议上听取提案人的说明、有关专门委员会审议意见的报告或者常务委员会有关工作机构研究意见的报告后，由分组会议进行审议。
办理事项与权限核对
-/
def check_a4984693d1e8_45 : Rule :=
  ⟨"常务委员会会议第一次审议法规案时，在全体会议上听取提案人的说明、有关专门委员会审议意见的报告或者常务委员会有关工作机构研究意见的报告后，", "分组会议", none, "进行审议", false⟩
theorem rule_a4984693d1e8_45 (e : Evidence) :
    review check_a4984693d1e8_45 e = seen check_a4984693d1e8_45 ↔
    e.scope check_a4984693d1e8_45.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a4984693d1e8_45.principal = .yes ∧ e.competent check_a4984693d1e8_45.principal check_a4984693d1e8_45.act = .yes ∧
    partnerStatus check_a4984693d1e8_45 e = .yes ∧ e.recorded check_a4984693d1e8_45.act = .yes :=
  seen_iff check_a4984693d1e8_45 e
example : tests check_a4984693d1e8_45 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第七十条（节选）　市人民代表大会及其常务委员会制定的法规，由市人民代表大会常务委员会进行立法解释。
办理事项与权限核对
-/
def check_a4984693d1e8_70 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的法规，", "市人民代表大会常务委员会", none, "进行立法解释", false⟩
theorem rule_a4984693d1e8_70 (e : Evidence) :
    review check_a4984693d1e8_70 e = seen check_a4984693d1e8_70 ↔
    e.scope check_a4984693d1e8_70.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a4984693d1e8_70.principal = .yes ∧ e.competent check_a4984693d1e8_70.principal check_a4984693d1e8_70.act = .yes ∧
    partnerStatus check_a4984693d1e8_70 e = .yes ∧ e.recorded check_a4984693d1e8_70.act = .yes :=
  seen_iff check_a4984693d1e8_70 e
example : tests check_a4984693d1e8_70 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
