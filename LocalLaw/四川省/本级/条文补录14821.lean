import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第七条（节选）　在天然林保护管理工作中作出显著成绩的单位或个人，由县级以上人民政府或有关部门给予表彰奖励。
明列事项的承办核对
-/
def check_0b15e21c1158_7 : Rule :=
  ⟨"在天然林保护管理工作中作出显著成绩的单位或个人", .matter, "县级以上人民政府或有关部门给予表彰奖励"⟩
theorem rule_0b15e21c1158_7 (e : Evidence) :
    review check_0b15e21c1158_7 e = .recorded ↔ e.scope check_0b15e21c1158_7.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0b15e21c1158_7 e = .yes ∧ e.office check_0b15e21c1158_7.handling = .yes ∧
      e.action check_0b15e21c1158_7.handling = .yes :=
  recorded_iff check_0b15e21c1158_7 e
example : tests check_0b15e21c1158_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
