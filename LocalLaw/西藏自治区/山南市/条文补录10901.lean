import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文节选
第十条（节选）　市、县（区、市）人民政府自然资源主管部门根据国土空间总体规划的要求，依法编制国土空间详细规划，报本级人民政府批准。
明示办理依据和办理记录
-/
def check_45e070625b82_10 : Rule :=
  ⟨"市、县（区、市）人民政府自然资源主管部门", .standard, "根据国土空间总体规划的要求", "依法编制国土空间详细规划，报本级人民政府批准"⟩
theorem rule_45e070625b82_10 (e : Evidence) :
    review check_45e070625b82_10 e = .recorded ↔ e.scope check_45e070625b82_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_45e070625b82_10 e = .yes ∧ e.record check_45e070625b82_10.action = .yes ∧
      e.follows check_45e070625b82_10.basis check_45e070625b82_10.action = .yes :=
  recorded_iff check_45e070625b82_10 e
example : tests check_45e070625b82_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
