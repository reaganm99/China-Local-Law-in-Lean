import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《三门峡市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d509beb270c7b
原文节选
第三十四条（节选）　三门峡经济开发区管理委员会、三门峡市城乡一体化示范区管理委员会根据市人民政府的授权，做好本辖区内山体保护工作。
授权范围和办理记录
-/
def check_1f33dbecf7bf_34 : Rule :=
  ⟨"三门峡经济开发区管理委员会、三门峡市城乡一体化示范区管理委员会", .authorization, "根据市人民政府的授权", "做好本辖区内山体保护工作"⟩
theorem rule_1f33dbecf7bf_34 (e : Evidence) :
    review check_1f33dbecf7bf_34 e = .recorded ↔ e.scope check_1f33dbecf7bf_34.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1f33dbecf7bf_34 e = .yes ∧ e.record check_1f33dbecf7bf_34.action = .yes ∧
      e.follows check_1f33dbecf7bf_34.basis check_1f33dbecf7bf_34.action = .yes :=
  recorded_iff check_1f33dbecf7bf_34 e
example : tests check_1f33dbecf7bf_34 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
