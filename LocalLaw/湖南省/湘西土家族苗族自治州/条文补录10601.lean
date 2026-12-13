import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《湘西土家族苗族自治州人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77b323c25f3
原文节选
第四十条（节选）　立法规划和立法计划在执行过程中需要作适当调整的，由常务委员会法制工作委员会根据专门委员会和有关方面的建议提出方案，报请主任会议决定。
明示前提的承办核对
-/
def check_01bc652ff294_40 : Rule :=
  ⟨"立法规划和立法计划在执行过程中需要作适当调整的", .ifCase, "常务委员会法制工作委员会根据专门委员会和有关方面的建议提出方案，报请主任会议决定"⟩
theorem rule_01bc652ff294_40 (e : Evidence) :
    review check_01bc652ff294_40 e = .recorded ↔ e.scope check_01bc652ff294_40.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_01bc652ff294_40 e = .yes ∧ e.office check_01bc652ff294_40.handling = .yes ∧
      e.action check_01bc652ff294_40.handling = .yes :=
  recorded_iff check_01bc652ff294_40 e
example : tests check_01bc652ff294_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
