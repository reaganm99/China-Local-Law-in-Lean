import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《温州市荣誉市民条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce3cd5b409bc
原文节选
第十五条（节选）　市人民政府根据本条例制定实施细则。
明示办理依据和办理记录
-/
def check_3539a86ca16b_15 : Rule :=
  ⟨"市人民政府", .standard, "根据本条例", "制定实施细则"⟩
theorem rule_3539a86ca16b_15 (e : Evidence) :
    review check_3539a86ca16b_15 e = .recorded ↔ e.scope check_3539a86ca16b_15.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3539a86ca16b_15 e = .yes ∧ e.record check_3539a86ca16b_15.action = .yes ∧
      e.follows check_3539a86ca16b_15.basis check_3539a86ca16b_15.action = .yes :=
  recorded_iff check_3539a86ca16b_15 e
example : tests check_3539a86ca16b_15 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
