import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《抚顺市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e
原文节选
第二十四条（节选）　居（村）民委员会指导业主委员会、物业服务人、业主通过制定管理规约或者其他形式，约定本物业管理区域噪声污染防治要求，由业主共同遵守。
明列事项的承办核对
-/
def check_eddb072bf372_24 : Rule :=
  ⟨"居（村）民委员会指导业主委员会、物业服务人、业主通过制定管理规约或者其他形式，约定本物业管理区域噪声污染防治要求", .matter, "业主共同遵守"⟩
theorem rule_eddb072bf372_24 (e : Evidence) :
    review check_eddb072bf372_24 e = .recorded ↔ e.scope check_eddb072bf372_24.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_eddb072bf372_24 e = .yes ∧ e.office check_eddb072bf372_24.handling = .yes ∧
      e.action check_eddb072bf372_24.handling = .yes :=
  recorded_iff check_eddb072bf372_24 e
example : tests check_eddb072bf372_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文节选
第二十四条（节选）　殡仪馆、公墓、骨灰林、骨灰堂、殡仪服务站等殡仪设施的数量、布局，由市、县人民政府根据本地区实际需要提出统一规划方案，报省人民政府审批。
明列事项的承办核对
-/
def check_7540a8dd8169_24 : Rule :=
  ⟨"殡仪馆、公墓、骨灰林、骨灰堂、殡仪服务站等殡仪设施的数量、布局", .matter, "市、县人民政府根据本地区实际需要提出统一规划方案，报省人民政府审批"⟩
theorem rule_7540a8dd8169_24 (e : Evidence) :
    review check_7540a8dd8169_24 e = .recorded ↔ e.scope check_7540a8dd8169_24.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_7540a8dd8169_24 e = .yes ∧ e.office check_7540a8dd8169_24.handling = .yes ∧
      e.action check_7540a8dd8169_24.handling = .yes :=
  recorded_iff check_7540a8dd8169_24 e
example : tests check_7540a8dd8169_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
