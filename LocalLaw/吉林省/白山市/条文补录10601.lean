import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《白山市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708545046e1125
原文节选
第八条（节选）　经协商不能达成一致的，由市城市管理行政执法部门指定管辖。
明示前提的承办核对
-/
def check_081176c8c6fd_8 : Rule :=
  ⟨"经协商不能达成一致的", .ifCase, "市城市管理行政执法部门指定管辖"⟩
theorem rule_081176c8c6fd_8 (e : Evidence) :
    review check_081176c8c6fd_8 e = .recorded ↔ e.scope check_081176c8c6fd_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_081176c8c6fd_8 e = .yes ∧ e.office check_081176c8c6fd_8.handling = .yes ∧
      e.action check_081176c8c6fd_8.handling = .yes :=
  recorded_iff check_081176c8c6fd_8 e
example : tests check_081176c8c6fd_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
