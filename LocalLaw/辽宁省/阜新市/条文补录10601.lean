import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《阜新市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b4ab87395ef1
原文节选
第二十一条（节选）　对同一市场主体开展行政执法检查时，由同级司法行政部门明确一个牵头部门组织实施，实行多部门联动，减少重复检查、多头检查，做到无事不扰企。
所列场合的承办核对
-/
def check_be9b4bb2d1ff_21 : Rule :=
  ⟨"对同一市场主体开展行政执法检查时", .atOccasion, "同级司法行政部门明确一个牵头部门组织实施，实行多部门联动，减少重复检查、多头检查，做到无事不扰企"⟩
theorem rule_be9b4bb2d1ff_21 (e : Evidence) :
    review check_be9b4bb2d1ff_21 e = .recorded ↔ e.scope check_be9b4bb2d1ff_21.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_be9b4bb2d1ff_21 e = .yes ∧ e.office check_be9b4bb2d1ff_21.handling = .yes ∧
      e.action check_be9b4bb2d1ff_21.handling = .yes :=
  recorded_iff check_be9b4bb2d1ff_21 e
example : tests check_be9b4bb2d1ff_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .recorded, .differentStage, .pending] := by rfl

end LocalLaw.Supplement
