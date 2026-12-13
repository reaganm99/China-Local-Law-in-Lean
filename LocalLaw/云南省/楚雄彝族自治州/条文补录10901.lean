import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《楚雄彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d
原文节选
第五条（节选）　自治州人民代表大会依照自治州民族的政治、经济和文化的特点，制定自治条例和单行条例。
所据情况和办理记录
-/
def check_8758a9f61eb9_5 : Rule :=
  ⟨"自治州人民代表大会", .circumstance, "依照自治州民族的政治、经济和文化的特点", "制定自治条例和单行条例"⟩
theorem rule_8758a9f61eb9_5 (e : Evidence) :
    review check_8758a9f61eb9_5 e = .recorded ↔ e.scope check_8758a9f61eb9_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8758a9f61eb9_5 e = .yes ∧ e.record check_8758a9f61eb9_5.action = .yes ∧
      e.follows check_8758a9f61eb9_5.basis check_8758a9f61eb9_5.action = .yes :=
  recorded_iff check_8758a9f61eb9_5 e
example : tests check_8758a9f61eb9_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《楚雄彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d
原文节选
第五十条（节选）　常务委员会根据实际需要设立基层立法联系点并建立健全管理制度。
所据情况和办理记录
-/
def check_8758a9f61eb9_50 : Rule :=
  ⟨"常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点并建立健全管理制度"⟩
theorem rule_8758a9f61eb9_50 (e : Evidence) :
    review check_8758a9f61eb9_50 e = .recorded ↔ e.scope check_8758a9f61eb9_50.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8758a9f61eb9_50 e = .yes ∧ e.record check_8758a9f61eb9_50.action = .yes ∧
      e.follows check_8758a9f61eb9_50.basis check_8758a9f61eb9_50.action = .yes :=
  recorded_iff check_8758a9f61eb9_50 e
example : tests check_8758a9f61eb9_50 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《楚雄彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d
原文节选
第五十八条（节选）　常务委员会根据维护法制统一的原则和改革发展的需要组织开展有关法规的清理。
所据情况和办理记录
-/
def check_8758a9f61eb9_58 : Rule :=
  ⟨"常务委员会", .circumstance, "根据维护法制统一的原则和改革发展的需要", "组织开展有关法规的清理"⟩
theorem rule_8758a9f61eb9_58 (e : Evidence) :
    review check_8758a9f61eb9_58 e = .recorded ↔ e.scope check_8758a9f61eb9_58.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8758a9f61eb9_58 e = .yes ∧ e.record check_8758a9f61eb9_58.action = .yes ∧
      e.follows check_8758a9f61eb9_58.basis check_8758a9f61eb9_58.action = .yes :=
  recorded_iff check_8758a9f61eb9_58 e
example : tests check_8758a9f61eb9_58 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
