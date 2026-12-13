import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第七十二条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_6a4070e826e5_72 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见"⟩
theorem rule_6a4070e826e5_72 (e : Evidence) :
    review check_6a4070e826e5_72 e = .recorded ↔ e.scope check_6a4070e826e5_72.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6a4070e826e5_72 e = .yes ∧ e.record check_6a4070e826e5_72.action = .yes ∧
      e.follows check_6a4070e826e5_72.basis check_6a4070e826e5_72.action = .yes :=
  recorded_iff check_6a4070e826e5_72 e
example : tests check_6a4070e826e5_72 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第十二条（节选）　常务委员会举行会议时，召开全体会议，根据需要召开分组会议、联组会议。
所据情况和办理记录
-/
def check_10f051256158_12 : Rule :=
  ⟨"常务委员会举行会议时，召开全体会议，", .circumstance, "根据需要", "召开分组会议、联组会议"⟩
theorem rule_10f051256158_12 (e : Evidence) :
    review check_10f051256158_12 e = .recorded ↔ e.scope check_10f051256158_12.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_10f051256158_12 e = .yes ∧ e.record check_10f051256158_12.action = .yes ∧
      e.follows check_10f051256158_12.basis check_10f051256158_12.action = .yes :=
  recorded_iff check_10f051256158_12 e
example : tests check_10f051256158_12 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
