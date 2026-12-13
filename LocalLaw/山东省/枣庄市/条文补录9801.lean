import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文节选
第二十五条（节选）　移交手续办理完毕前，由原养护管理责任人负责。
办理事项与权限核对
-/
def check_51c709f4ad2e_25 : Rule :=
  ⟨"移交手续办理完毕前，", "原养护管理责任人", none, "负责", false⟩
theorem rule_51c709f4ad2e_25 (e : Evidence) :
    review check_51c709f4ad2e_25 e = seen check_51c709f4ad2e_25 ↔
    e.scope check_51c709f4ad2e_25.context = .yes ∧ e.linked = .yes ∧
    e.actor check_51c709f4ad2e_25.principal = .yes ∧ e.competent check_51c709f4ad2e_25.principal check_51c709f4ad2e_25.act = .yes ∧
    partnerStatus check_51c709f4ad2e_25 e = .yes ∧ e.recorded check_51c709f4ad2e_25.act = .yes :=
  seen_iff check_51c709f4ad2e_25 e
example : tests check_51c709f4ad2e_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
