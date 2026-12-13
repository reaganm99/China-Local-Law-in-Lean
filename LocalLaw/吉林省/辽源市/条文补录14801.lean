import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文节选
第五条（节选）　市、县级人民政府畜牧主管部门和市容环境卫生主管部门，按照各自的职责，负责与养犬管理有关的其他工作。
授权范围和办理记录
-/
def check_3d12b3eb342e_5 : Rule :=
  ⟨"市、县级人民政府畜牧主管部门和市容环境卫生主管部门，", .authorization, "按照各自的职责", "负责与养犬管理有关的其他工作"⟩
theorem rule_3d12b3eb342e_5 (e : Evidence) :
    review check_3d12b3eb342e_5 e = .recorded ↔ e.scope check_3d12b3eb342e_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3d12b3eb342e_5 e = .yes ∧ e.record check_3d12b3eb342e_5.action = .yes ∧
      e.follows check_3d12b3eb342e_5.basis check_3d12b3eb342e_5.action = .yes :=
  recorded_iff check_3d12b3eb342e_5 e
example : tests check_3d12b3eb342e_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
