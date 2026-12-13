import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第十二条（节选）　立法计划的项目一般从立法规划中选取，立法规划和立法计划在执行过程中需要作适当调整的，由自治州人民代表大会常务委员会法制工作机构根据有关工作机构和有关方面的建议，提出方案，报主任会议决定。
明示前提的承办核对
-/
def check_de809fdb6188_12 : Rule :=
  ⟨"立法计划的项目一般从立法规划中选取，立法规划和立法计划在执行过程中需要作适当调整的", .ifCase, "自治州人民代表大会常务委员会法制工作机构根据有关工作机构和有关方面的建议，提出方案，报主任会议决定"⟩
theorem rule_de809fdb6188_12 (e : Evidence) :
    review check_de809fdb6188_12 e = .recorded ↔ e.scope check_de809fdb6188_12.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_de809fdb6188_12 e = .yes ∧ e.office check_de809fdb6188_12.handling = .yes ∧
      e.action check_de809fdb6188_12.handling = .yes :=
  recorded_iff check_de809fdb6188_12 e
example : tests check_de809fdb6188_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
