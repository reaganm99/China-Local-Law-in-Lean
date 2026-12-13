import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文节选
第十五条（节选）　一个物业管理区域在同一县级行政区划两个以上街道办事处、乡镇人民政府辖区内的，由县级人民政府指定一个街道办事处、乡镇人民政府履行本条例第八条规定的职责。
明示前提的承办核对
-/
def check_f884e4c798b8_15 : Rule :=
  ⟨"一个物业管理区域在同一县级行政区划两个以上街道办事处、乡镇人民政府辖区内的", .ifCase, "县级人民政府指定一个街道办事处、乡镇人民政府履行本条例第八条规定的职责"⟩
theorem rule_f884e4c798b8_15 (e : Evidence) :
    review check_f884e4c798b8_15 e = .recorded ↔ e.scope check_f884e4c798b8_15.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f884e4c798b8_15 e = .yes ∧ e.office check_f884e4c798b8_15.handling = .yes ∧
      e.action check_f884e4c798b8_15.handling = .yes :=
  recorded_iff check_f884e4c798b8_15 e
example : tests check_f884e4c798b8_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文节选
第四十六条（节选）　首次专项维修资金，由业主在办理物业权属登记时向所在地县级人民政府物业管理行政主管部门交存。
明列事项的承办核对
-/
def check_f884e4c798b8_46 : Rule :=
  ⟨"首次专项维修资金", .matter, "业主在办理物业权属登记时向所在地县级人民政府物业管理行政主管部门交存"⟩
theorem rule_f884e4c798b8_46 (e : Evidence) :
    review check_f884e4c798b8_46 e = .recorded ↔ e.scope check_f884e4c798b8_46.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f884e4c798b8_46 e = .yes ∧ e.office check_f884e4c798b8_46.handling = .yes ∧
      e.action check_f884e4c798b8_46.handling = .yes :=
  recorded_iff check_f884e4c798b8_46 e
example : tests check_f884e4c798b8_46 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
