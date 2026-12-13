import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第二十二条（节选）　精神障碍者无民事行为能力或者限制民事行为能力的，由其监护人依法代理行使本条例规定的相关权利。
明示前提的承办核对
-/
def check_37398e1d1bef_22 : Rule :=
  ⟨"精神障碍者无民事行为能力或者限制民事行为能力的", .ifCase, "其监护人依法代理行使本条例规定的相关权利"⟩
theorem rule_37398e1d1bef_22 (e : Evidence) :
    review check_37398e1d1bef_22 e = .recorded ↔ e.scope check_37398e1d1bef_22.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_37398e1d1bef_22 e = .yes ∧ e.office check_37398e1d1bef_22.handling = .yes ∧
      e.action check_37398e1d1bef_22.handling = .yes :=
  recorded_iff check_37398e1d1bef_22 e
example : tests check_37398e1d1bef_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
