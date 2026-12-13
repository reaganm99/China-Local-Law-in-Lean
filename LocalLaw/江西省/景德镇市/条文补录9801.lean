import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《景德镇市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
原文节选
第七条（节选）　立法规划和年度立法计划的编制或者调整，由常务委员会主任会议通过并向社会公布。
办理事项与权限核对
-/
def check_f5c889cb55a4_7 : Rule :=
  ⟨"立法规划和年度立法计划的编制或者调整，", "常务委员会主任会议", none, "通过并向社会公布", false⟩
theorem rule_f5c889cb55a4_7 (e : Evidence) :
    review check_f5c889cb55a4_7 e = seen check_f5c889cb55a4_7 ↔
    e.scope check_f5c889cb55a4_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f5c889cb55a4_7.principal = .yes ∧ e.competent check_f5c889cb55a4_7.principal check_f5c889cb55a4_7.act = .yes ∧
    partnerStatus check_f5c889cb55a4_7 e = .yes ∧ e.recorded check_f5c889cb55a4_7.act = .yes :=
  seen_iff check_f5c889cb55a4_7 e
example : tests check_f5c889cb55a4_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
