import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《江西省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7bc22312a4
原文节选
第五条（节选）　对认真执行《会计法》和本办法，忠于职守，坚持原则，做出显著成绩的会计人员，由县级以上人民政府、财政部门或者其所在单位给予奖励。
明列事项的承办核对
-/
def check_306f0468118d_5 : Rule :=
  ⟨"对认真执行《会计法》和本办法，忠于职守，坚持原则，做出显著成绩的会计人员", .matter, "县级以上人民政府、财政部门或者其所在单位给予奖励"⟩
theorem rule_306f0468118d_5 (e : Evidence) :
    review check_306f0468118d_5 e = .recorded ↔ e.scope check_306f0468118d_5.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_306f0468118d_5 e = .yes ∧ e.office check_306f0468118d_5.handling = .yes ∧
      e.action check_306f0468118d_5.handling = .yes :=
  recorded_iff check_306f0468118d_5 e
example : tests check_306f0468118d_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
