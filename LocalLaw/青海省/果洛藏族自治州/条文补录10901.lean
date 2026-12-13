import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文节选
第十条（节选）　自治州人民代表大会依照本州民族的政治、经济和文化特点，制定自治条例和单行条例。
所据情况和办理记录
-/
def check_07667c5b673a_10 : Rule :=
  ⟨"自治州人民代表大会", .circumstance, "依照本州民族的政治、经济和文化特点", "制定自治条例和单行条例"⟩
theorem rule_07667c5b673a_10 (e : Evidence) :
    review check_07667c5b673a_10 e = .recorded ↔ e.scope check_07667c5b673a_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_07667c5b673a_10 e = .yes ∧ e.record check_07667c5b673a_10.action = .yes ∧
      e.follows check_07667c5b673a_10.basis check_07667c5b673a_10.action = .yes :=
  recorded_iff check_07667c5b673a_10 e
example : tests check_07667c5b673a_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文节选
第六十四条（节选）　常务委员会根据实际需要设立基层立法联系点，推动基层立法联系点与人大代表联络（活动）室等融合建设，深入听取基层群众和有关方面对自治条例和单行条例草案、地方性法规草案和立法工作的意见建议，支持基层立法联系点在地方立法中发挥作用。
所据情况和办理记录
-/
def check_07667c5b673a_64 : Rule :=
  ⟨"常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，推动基层立法联系点与人大代表联络（活动）室等融合建设，深入听取基层群众和有关方面对自治条例和单行条例草案、地方性法规草案和立法工作的意见建议，支持基层立法联系点在地方立法中发挥作用"⟩
theorem rule_07667c5b673a_64 (e : Evidence) :
    review check_07667c5b673a_64 e = .recorded ↔ e.scope check_07667c5b673a_64.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_07667c5b673a_64 e = .yes ∧ e.record check_07667c5b673a_64.action = .yes ∧
      e.follows check_07667c5b673a_64.basis check_07667c5b673a_64.action = .yes :=
  recorded_iff check_07667c5b673a_64 e
example : tests check_07667c5b673a_64 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
