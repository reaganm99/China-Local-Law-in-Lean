import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第二十九条（节选）　城市道路照明设施，由管理单位确保其亮灯率、设备完好率达到国家规定标准，做到整洁美观、使用安全。
明列事项的承办核对
-/
def check_049b5ff1637b_29 : Rule :=
  ⟨"城市道路照明设施", .matter, "管理单位确保其亮灯率、设备完好率达到国家规定标准，做到整洁美观、使用安全"⟩
theorem rule_049b5ff1637b_29 (e : Evidence) :
    review check_049b5ff1637b_29 e = .recorded ↔ e.scope check_049b5ff1637b_29.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_049b5ff1637b_29 e = .yes ∧ e.office check_049b5ff1637b_29.handling = .yes ∧
      e.action check_049b5ff1637b_29.handling = .yes :=
  recorded_iff check_049b5ff1637b_29 e
example : tests check_049b5ff1637b_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
