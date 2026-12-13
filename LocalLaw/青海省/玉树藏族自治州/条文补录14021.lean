import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第三十七条（节选）　在城镇新建、改建、扩建加气站、加油站和充电桩，由所在地县（市）人民政府业务主管部门选址定点，出具选址意见后报自治州人民政府相关部门审核许可。
明列事项的承办核对
-/
def check_925c3ed63582_37 : Rule :=
  ⟨"在城镇新建、改建、扩建加气站、加油站和充电桩", .matter, "所在地县（市）人民政府业务主管部门选址定点，出具选址意见后报自治州人民政府相关部门审核许可"⟩
theorem rule_925c3ed63582_37 (e : Evidence) :
    review check_925c3ed63582_37 e = .recorded ↔ e.scope check_925c3ed63582_37.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_925c3ed63582_37 e = .yes ∧ e.office check_925c3ed63582_37.handling = .yes ∧
      e.action check_925c3ed63582_37.handling = .yes :=
  recorded_iff check_925c3ed63582_37 e
example : tests check_925c3ed63582_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
