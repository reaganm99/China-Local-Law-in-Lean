import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第八条（节选）　殡仪服务中心（站）、殡仪馆、公墓、骨灰堂等殡葬设施的布局和设置，由市、自治县人民政府根据本地区实际需要提出规划，根据有关规定报上级人民政府审批。
明列事项的承办核对
-/
def check_8e4aec44149c_8 : Rule :=
  ⟨"殡仪服务中心（站）、殡仪馆、公墓、骨灰堂等殡葬设施的布局和设置", .matter, "市、自治县人民政府根据本地区实际需要提出规划，根据有关规定报上级人民政府审批"⟩
theorem rule_8e4aec44149c_8 (e : Evidence) :
    review check_8e4aec44149c_8 e = .recorded ↔ e.scope check_8e4aec44149c_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8e4aec44149c_8 e = .yes ∧ e.office check_8e4aec44149c_8.handling = .yes ∧
      e.action check_8e4aec44149c_8.handling = .yes :=
  recorded_iff check_8e4aec44149c_8 e
example : tests check_8e4aec44149c_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第三十八条（节选）　核减数额报自治县、区物业行政主管部门核准后，由市、自治县财政部门在住房保障资金专户中列支。
所列节点之后的承办核对
-/
def check_aebbb4524b01_38 : Rule :=
  ⟨"核减数额报自治县、区物业行政主管部门核准后", .later, "市、自治县财政部门在住房保障资金专户中列支"⟩
theorem rule_aebbb4524b01_38 (e : Evidence) :
    review check_aebbb4524b01_38 e = .recorded ↔ e.scope check_aebbb4524b01_38.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_aebbb4524b01_38 e = .yes ∧ e.office check_aebbb4524b01_38.handling = .yes ∧
      e.action check_aebbb4524b01_38.handling = .yes :=
  recorded_iff check_aebbb4524b01_38 e
example : tests check_aebbb4524b01_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

end LocalLaw.Supplement
