import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第七条（节选）　开发区、园区、港区等功能区的管理机构按照市或者县（市、区）人民政府规定的职责，负责本辖区内饮用水安全保护工作。
授权范围和办理记录
-/
def check_10e8fa9cbdc0_7 : Rule :=
  ⟨"开发区、园区、港区等功能区的管理机构", .authorization, "按照市或者县（市、区）人民政府规定的职责", "负责本辖区内饮用水安全保护工作"⟩
theorem rule_10e8fa9cbdc0_7 (e : Evidence) :
    review check_10e8fa9cbdc0_7 e = .recorded ↔ e.scope check_10e8fa9cbdc0_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_10e8fa9cbdc0_7 e = .yes ∧ e.record check_10e8fa9cbdc0_7.action = .yes ∧
      e.follows check_10e8fa9cbdc0_7.basis check_10e8fa9cbdc0_7.action = .yes :=
  recorded_iff check_10e8fa9cbdc0_7 e
example : tests check_10e8fa9cbdc0_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
