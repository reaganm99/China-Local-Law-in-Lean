import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第二十条（节选）　城镇公共供水管网覆盖范围内的自备水井，由有管辖权的水行政主管部门限期封闭。
明列事项的承办核对
-/
def check_50b22565abb8_20 : Rule :=
  ⟨"城镇公共供水管网覆盖范围内的自备水井", .matter, "有管辖权的水行政主管部门限期封闭"⟩
theorem rule_50b22565abb8_20 (e : Evidence) :
    review check_50b22565abb8_20 e = .recorded ↔ e.scope check_50b22565abb8_20.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_50b22565abb8_20 e = .yes ∧ e.office check_50b22565abb8_20.handling = .yes ∧
      e.action check_50b22565abb8_20.handling = .yes :=
  recorded_iff check_50b22565abb8_20 e
example : tests check_50b22565abb8_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
