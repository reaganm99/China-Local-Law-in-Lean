import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文节选
第三条（节选）　自治州人民代表大会依照本州民族的政治、经济和文化特点，制定自治条例、单行条例。
所据情况和办理记录
-/
def check_33bf3bc0a0e0_3 : Rule :=
  ⟨"自治州人民代表大会", .circumstance, "依照本州民族的政治、经济和文化特点", "制定自治条例、单行条例"⟩
theorem rule_33bf3bc0a0e0_3 (e : Evidence) :
    review check_33bf3bc0a0e0_3 e = .recorded ↔ e.scope check_33bf3bc0a0e0_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_33bf3bc0a0e0_3 e = .yes ∧ e.record check_33bf3bc0a0e0_3.action = .yes ∧
      e.follows check_33bf3bc0a0e0_3.basis check_33bf3bc0a0e0_3.action = .yes :=
  recorded_iff check_33bf3bc0a0e0_3 e
example : tests check_33bf3bc0a0e0_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
