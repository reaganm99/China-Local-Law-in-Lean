import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《怀化市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0b20a03e3379b
原文节选
第三十三条（节选）　经济开发区、高新技术产业开发区、工业园区（工业集中区）管理委员会按照管理权限对本区域内的扬尘污染防治实施监督管理。
授权范围和办理记录
-/
def check_0abd37a36a3b_33 : Rule :=
  ⟨"经济开发区、高新技术产业开发区、工业园区（工业集中区）管理委员会", .authorization, "按照管理权限", "对本区域内的扬尘污染防治实施监督管理"⟩
theorem rule_0abd37a36a3b_33 (e : Evidence) :
    review check_0abd37a36a3b_33 e = .recorded ↔ e.scope check_0abd37a36a3b_33.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0abd37a36a3b_33 e = .yes ∧ e.record check_0abd37a36a3b_33.action = .yes ∧
      e.follows check_0abd37a36a3b_33.basis check_0abd37a36a3b_33.action = .yes :=
  recorded_iff check_0abd37a36a3b_33 e
example : tests check_0abd37a36a3b_33 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
