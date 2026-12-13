import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《朝阳市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710fb5acd513f3
原文节选
第二十五条（节选）　树木价值的计算标准，由市城市绿化行政主管部门组织有资质的相关单位，根据树种、树龄、规格、生长状况、养护管理、实际投入等因素确定。
明列事项的承办核对
-/
def check_b64c880e607e_25 : Rule :=
  ⟨"树木价值的计算标准", .matter, "市城市绿化行政主管部门组织有资质的相关单位，根据树种、树龄、规格、生长状况、养护管理、实际投入等因素确定"⟩
theorem rule_b64c880e607e_25 (e : Evidence) :
    review check_b64c880e607e_25 e = .recorded ↔ e.scope check_b64c880e607e_25.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b64c880e607e_25 e = .yes ∧ e.office check_b64c880e607e_25.handling = .yes ∧
      e.action check_b64c880e607e_25.handling = .yes :=
  recorded_iff check_b64c880e607e_25 e
example : tests check_b64c880e607e_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
