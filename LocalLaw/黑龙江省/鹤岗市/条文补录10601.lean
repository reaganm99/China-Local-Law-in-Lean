import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第十三条（节选）　独立工矿区规划，由所在地市、县人民政府组织编制，并纳入城市、镇总体规划。
明列事项的承办核对
-/
def check_f83da281729f_13 : Rule :=
  ⟨"独立工矿区规划", .matter, "所在地市、县人民政府组织编制，并纳入城市、镇总体规划"⟩
theorem rule_f83da281729f_13 (e : Evidence) :
    review check_f83da281729f_13 e = .recorded ↔ e.scope check_f83da281729f_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f83da281729f_13 e = .yes ∧ e.office check_f83da281729f_13.handling = .yes ∧
      e.action check_f83da281729f_13.handling = .yes :=
  recorded_iff check_f83da281729f_13 e
example : tests check_f83da281729f_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
