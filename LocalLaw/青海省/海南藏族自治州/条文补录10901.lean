import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第六十二条（节选）　常务委员会根据实际需要设立基层立法联系点，推动基层立法联系点与人大代表联络（活动）室等融合建设，深入听取基层群众和有关方面对法规草案和立法工作的意见和建议，支持基层立法联系点在立法中发挥作用。
所据情况和办理记录
-/
def check_ce90999cf0a1_62 : Rule :=
  ⟨"常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，推动基层立法联系点与人大代表联络（活动）室等融合建设，深入听取基层群众和有关方面对法规草案和立法工作的意见和建议，支持基层立法联系点在立法中发挥作用"⟩
theorem rule_ce90999cf0a1_62 (e : Evidence) :
    review check_ce90999cf0a1_62 e = .recorded ↔ e.scope check_ce90999cf0a1_62.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ce90999cf0a1_62 e = .yes ∧ e.record check_ce90999cf0a1_62.action = .yes ∧
      e.follows check_ce90999cf0a1_62.basis check_ce90999cf0a1_62.action = .yes :=
  recorded_iff check_ce90999cf0a1_62 e
example : tests check_ce90999cf0a1_62 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
