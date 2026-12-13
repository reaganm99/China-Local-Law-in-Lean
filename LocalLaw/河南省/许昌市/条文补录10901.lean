import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《许昌市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d50970d660be6
原文节选
第二十六条（节选）　市城乡一体化示范区、经济技术开发区、东城区管委会，按照市人民政府规定的职责权限，负责辖区内的科技创新促进工作。
授权范围和办理记录
-/
def check_feeca2d03bf8_26 : Rule :=
  ⟨"市城乡一体化示范区、经济技术开发区、东城区管委会，", .authorization, "按照市人民政府规定的职责权限", "负责辖区内的科技创新促进工作"⟩
theorem rule_feeca2d03bf8_26 (e : Evidence) :
    review check_feeca2d03bf8_26 e = .recorded ↔ e.scope check_feeca2d03bf8_26.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_feeca2d03bf8_26 e = .yes ∧ e.record check_feeca2d03bf8_26.action = .yes ∧
      e.follows check_feeca2d03bf8_26.basis check_feeca2d03bf8_26.action = .yes :=
  recorded_iff check_feeca2d03bf8_26 e
example : tests check_feeca2d03bf8_26 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
