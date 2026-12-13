import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《岳阳市住宅物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a4871a6d3b1f
原文节选
第四条（节选）　物业管理委员会组建、运行的具体办法由市人民政府制定并与本规定同步实施。
办理事项与权限核对
-/
def check_a526aa6d5d14_4 : Rule :=
  ⟨"物业管理委员会组建、运行的具体办法", "市人民政府", none, "制定并与本规定同步实施", false⟩
theorem rule_a526aa6d5d14_4 (e : Evidence) :
    review check_a526aa6d5d14_4 e = seen check_a526aa6d5d14_4 ↔
    e.scope check_a526aa6d5d14_4.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a526aa6d5d14_4.principal = .yes ∧ e.competent check_a526aa6d5d14_4.principal check_a526aa6d5d14_4.act = .yes ∧
    partnerStatus check_a526aa6d5d14_4 e = .yes ∧ e.recorded check_a526aa6d5d14_4.act = .yes :=
  seen_iff check_a526aa6d5d14_4 e
example : tests check_a526aa6d5d14_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
