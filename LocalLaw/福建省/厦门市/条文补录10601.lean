import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第十七条（节选）　市政行政主管部门管理的市政工程设施，由其委托或者招标确定的市政专业养护、维修单位负责养护、维修。
明列事项的承办核对
-/
def check_18b1a9e58074_17 : Rule :=
  ⟨"市政行政主管部门管理的市政工程设施", .matter, "其委托或者招标确定的市政专业养护、维修单位负责养护、维修"⟩
theorem rule_18b1a9e58074_17 (e : Evidence) :
    review check_18b1a9e58074_17 e = .recorded ↔ e.scope check_18b1a9e58074_17.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_18b1a9e58074_17 e = .yes ∧ e.office check_18b1a9e58074_17.handling = .yes ∧
      e.action check_18b1a9e58074_17.handling = .yes :=
  recorded_iff check_18b1a9e58074_17 e
example : tests check_18b1a9e58074_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第二十三条（节选）　社会保障性住房的分配房源、分配方案及分配结果，由市住房保障行政管理部门及时通过报纸、网站向社会公布，接受监督。
明列事项的承办核对
-/
def check_8714938a5e45_23 : Rule :=
  ⟨"社会保障性住房的分配房源、分配方案及分配结果", .matter, "市住房保障行政管理部门及时通过报纸、网站向社会公布，接受监督"⟩
theorem rule_8714938a5e45_23 (e : Evidence) :
    review check_8714938a5e45_23 e = .recorded ↔ e.scope check_8714938a5e45_23.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8714938a5e45_23 e = .yes ∧ e.office check_8714938a5e45_23.handling = .yes ∧
      e.action check_8714938a5e45_23.handling = .yes :=
  recorded_iff check_8714938a5e45_23 e
example : tests check_8714938a5e45_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
