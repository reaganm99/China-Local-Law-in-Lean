import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第二十一条（节选）　市人民政府发展改革部门会同有关部门，根据经济社会发展需求以及区域环境资源承载能力等条件，实行煤炭消费总量控制，并组织落实煤炭消费削减任务。
明示办理依据和办理记录
-/
def check_a1c784951de7_21 : Rule :=
  ⟨"市人民政府发展改革部门会同有关部门，", .standard, "根据经济社会发展需求以及区域环境资源承载能力等条件", "实行煤炭消费总量控制，并组织落实煤炭消费削减任务"⟩
theorem rule_a1c784951de7_21 (e : Evidence) :
    review check_a1c784951de7_21 e = .recorded ↔ e.scope check_a1c784951de7_21.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a1c784951de7_21 e = .yes ∧ e.record check_a1c784951de7_21.action = .yes ∧
      e.follows check_a1c784951de7_21.basis check_a1c784951de7_21.action = .yes :=
  recorded_iff check_a1c784951de7_21 e
example : tests check_a1c784951de7_21 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第三十条（节选）　市、县级人民政府绿化主管部门、水行政部门按职责对市政河道和河道沿线、公共用地的裸露地面及其他城镇裸露地面按照规划组织实施绿化或者透水铺装。
明示办理依据和办理记录
-/
def check_a1c784951de7_30 : Rule :=
  ⟨"市、县级人民政府绿化主管部门、水行政部门按职责对市政河道和河道沿线、公共用地的裸露地面及其他城镇裸露地面", .standard, "按照规划", "组织实施绿化或者透水铺装"⟩
theorem rule_a1c784951de7_30 (e : Evidence) :
    review check_a1c784951de7_30 e = .recorded ↔ e.scope check_a1c784951de7_30.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a1c784951de7_30 e = .yes ∧ e.record check_a1c784951de7_30.action = .yes ∧
      e.follows check_a1c784951de7_30.basis check_a1c784951de7_30.action = .yes :=
  recorded_iff check_a1c784951de7_30 e
example : tests check_a1c784951de7_30 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《保定市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600
原文节选
第十八条（节选）　办理时限由市热线工作机构会同有关部门依据相关法律、法规、规章、政策规定和行业标准确定。
明示办理依据和办理记录
-/
def check_4ef4e43f5313_18 : Rule :=
  ⟨"办理时限由市热线工作机构会同有关部门", .standard, "依据相关法律、法规、规章、政策规定和行业标准", "确定"⟩
theorem rule_4ef4e43f5313_18 (e : Evidence) :
    review check_4ef4e43f5313_18 e = .recorded ↔ e.scope check_4ef4e43f5313_18.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4ef4e43f5313_18 e = .yes ∧ e.record check_4ef4e43f5313_18.action = .yes ∧
      e.follows check_4ef4e43f5313_18.basis check_4ef4e43f5313_18.action = .yes :=
  recorded_iff check_4ef4e43f5313_18 e
example : tests check_4ef4e43f5313_18 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
