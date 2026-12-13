import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《驻马店市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c
原文节选
第三十七条（节选）　市人民政府设立的各类开发区管理机构按照授权做好本辖区内的营商环境优化工作。
授权范围和办理记录
-/
def check_d031c4f9c2b2_37 : Rule :=
  ⟨"市人民政府设立的各类开发区管理机构", .authorization, "按照授权", "做好本辖区内的营商环境优化工作"⟩
theorem rule_d031c4f9c2b2_37 (e : Evidence) :
    review check_d031c4f9c2b2_37 e = .recorded ↔ e.scope check_d031c4f9c2b2_37.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d031c4f9c2b2_37 e = .yes ∧ e.record check_d031c4f9c2b2_37.action = .yes ∧
      e.follows check_d031c4f9c2b2_37.basis check_d031c4f9c2b2_37.action = .yes :=
  recorded_iff check_d031c4f9c2b2_37 e
example : tests check_d031c4f9c2b2_37 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
