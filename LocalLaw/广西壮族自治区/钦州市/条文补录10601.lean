import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《钦州市青年水闸东西干渠管理利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa05f7a10697
原文节选
第十七条（节选）　本条例施行前，在青年水闸东西干渠管理范围、保护范围内已建成的与青年水闸东西干渠管理利用专项规划不相符合的建筑物、构筑物和其他设施，由市、区人民政府组织相关主管部门按照青年水闸东西干渠管理利用专项规划的要求依法进行迁移、改造、拆除或者征收，并依法予以补偿。
明列事项的承办核对
-/
def check_47ceeebc13d5_17 : Rule :=
  ⟨"本条例施行前，在青年水闸东西干渠管理范围、保护范围内已建成的与青年水闸东西干渠管理利用专项规划不相符合的建筑物、构筑物和其他设施", .matter, "市、区人民政府组织相关主管部门按照青年水闸东西干渠管理利用专项规划的要求依法进行迁移、改造、拆除或者征收，并依法予以补偿"⟩
theorem rule_47ceeebc13d5_17 (e : Evidence) :
    review check_47ceeebc13d5_17 e = .recorded ↔ e.scope check_47ceeebc13d5_17.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_47ceeebc13d5_17 e = .yes ∧ e.office check_47ceeebc13d5_17.handling = .yes ∧
      e.action check_47ceeebc13d5_17.handling = .yes :=
  recorded_iff check_47ceeebc13d5_17 e
example : tests check_47ceeebc13d5_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
