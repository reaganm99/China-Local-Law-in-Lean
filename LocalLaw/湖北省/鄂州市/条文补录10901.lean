import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《鄂州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df5053c47e5
原文节选
第四条（节选）　乡镇人民政府、街道办事处按照法律法规规定和上级人民政府的要求开展扬尘污染防治工作。
明示办理依据和办理记录
-/
def check_07c1cb5ad336_4 : Rule :=
  ⟨"乡镇人民政府、街道办事处", .standard, "按照法律法规规定和上级人民政府的要求", "开展扬尘污染防治工作"⟩
theorem rule_07c1cb5ad336_4 (e : Evidence) :
    review check_07c1cb5ad336_4 e = .recorded ↔ e.scope check_07c1cb5ad336_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_07c1cb5ad336_4 e = .yes ∧ e.record check_07c1cb5ad336_4.action = .yes ∧
      e.follows check_07c1cb5ad336_4.basis check_07c1cb5ad336_4.action = .yes :=
  recorded_iff check_07c1cb5ad336_4 e
example : tests check_07c1cb5ad336_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
