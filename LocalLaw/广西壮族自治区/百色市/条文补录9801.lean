import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第五十四条（节选）　常务委员会组成人员在审议法规草案时提出的意见，涉及本市行政管理等方面重大问题的，由常务委员会法制工作机构进行协调。
办理事项与权限核对
-/
def check_a34a827487c2_54 : Rule :=
  ⟨"常务委员会组成人员在审议法规草案时提出的意见，涉及本市行政管理等方面重大问题的，", "常务委员会法制工作机构", none, "进行协调", false⟩
theorem rule_a34a827487c2_54 (e : Evidence) :
    review check_a34a827487c2_54 e = seen check_a34a827487c2_54 ↔
    e.scope check_a34a827487c2_54.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a34a827487c2_54.principal = .yes ∧ e.competent check_a34a827487c2_54.principal check_a34a827487c2_54.act = .yes ∧
    partnerStatus check_a34a827487c2_54 e = .yes ∧ e.recorded check_a34a827487c2_54.act = .yes :=
  seen_iff check_a34a827487c2_54 e
example : tests check_a34a827487c2_54 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
