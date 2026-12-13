import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《贵港市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b683d03a42a2d
原文节选
第四条（节选）　开发区、工业园区按照管理权限负责扬尘污染防治工作。
授权范围和办理记录
-/
def check_796a87682c36_4 : Rule :=
  ⟨"开发区、工业园区", .authorization, "按照管理权限", "负责扬尘污染防治工作"⟩
theorem rule_796a87682c36_4 (e : Evidence) :
    review check_796a87682c36_4 e = .recorded ↔ e.scope check_796a87682c36_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_796a87682c36_4 e = .yes ∧ e.record check_796a87682c36_4.action = .yes ∧
      e.follows check_796a87682c36_4.basis check_796a87682c36_4.action = .yes :=
  recorded_iff check_796a87682c36_4 e
example : tests check_796a87682c36_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
