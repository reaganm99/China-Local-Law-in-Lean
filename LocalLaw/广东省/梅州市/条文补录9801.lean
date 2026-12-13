import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第十五条（节选）　立法规划和年度立法计划由主任会议通过并向社会公布。
办理事项与权限核对
-/
def check_91a94061c1d1_15 : Rule :=
  ⟨"立法规划和年度立法计划", "主任会议", none, "通过并向社会公布", false⟩
theorem rule_91a94061c1d1_15 (e : Evidence) :
    review check_91a94061c1d1_15 e = seen check_91a94061c1d1_15 ↔
    e.scope check_91a94061c1d1_15.context = .yes ∧ e.linked = .yes ∧
    e.actor check_91a94061c1d1_15.principal = .yes ∧ e.competent check_91a94061c1d1_15.principal check_91a94061c1d1_15.act = .yes ∧
    partnerStatus check_91a94061c1d1_15 e = .yes ∧ e.recorded check_91a94061c1d1_15.act = .yes :=
  seen_iff check_91a94061c1d1_15 e
example : tests check_91a94061c1d1_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
