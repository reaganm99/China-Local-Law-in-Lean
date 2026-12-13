import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第五十四条（节选）　市、东海县人民政府依照本条例制定促进东海水晶产业发展的配套办法。
明示办理依据和办理记录
-/
def check_8bf48785989b_54 : Rule :=
  ⟨"市、东海县人民政府", .standard, "依照本条例", "制定促进东海水晶产业发展的配套办法"⟩
theorem rule_8bf48785989b_54 (e : Evidence) :
    review check_8bf48785989b_54 e = .recorded ↔ e.scope check_8bf48785989b_54.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8bf48785989b_54 e = .yes ∧ e.record check_8bf48785989b_54.action = .yes ∧
      e.follows check_8bf48785989b_54.basis check_8bf48785989b_54.action = .yes :=
  recorded_iff check_8bf48785989b_54 e
example : tests check_8bf48785989b_54 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
