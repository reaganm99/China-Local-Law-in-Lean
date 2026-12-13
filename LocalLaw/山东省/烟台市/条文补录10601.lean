import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《烟台市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c
原文节选
第二十七条（节选）　山体修复治理工程验收合格后，由市、县（市、区）人民政府指定的单位或者山体权属单位等负责管理和维护。
所列节点之后的承办核对
-/
def check_7fc810291c8b_27 : Rule :=
  ⟨"山体修复治理工程验收合格后", .later, "市、县（市、区）人民政府指定的单位或者山体权属单位等负责管理和维护"⟩
theorem rule_7fc810291c8b_27 (e : Evidence) :
    review check_7fc810291c8b_27 e = .recorded ↔ e.scope check_7fc810291c8b_27.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_7fc810291c8b_27 e = .yes ∧ e.office check_7fc810291c8b_27.handling = .yes ∧
      e.action check_7fc810291c8b_27.handling = .yes :=
  recorded_iff check_7fc810291c8b_27 e
example : tests check_7fc810291c8b_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

end LocalLaw.Supplement
