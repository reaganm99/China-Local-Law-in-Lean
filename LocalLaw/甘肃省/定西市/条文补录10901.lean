import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第六条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点、聘请立法顾问等，深入听取基层群众和有关方面对法律、法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_fe4c05c628f2_6 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点、聘请立法顾问等，深入听取基层群众和有关方面对法律、法规草案和立法工作的意见"⟩
theorem rule_fe4c05c628f2_6 (e : Evidence) :
    review check_fe4c05c628f2_6 e = .recorded ↔ e.scope check_fe4c05c628f2_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_fe4c05c628f2_6 e = .yes ∧ e.record check_fe4c05c628f2_6.action = .yes ∧
      e.follows check_fe4c05c628f2_6.basis check_fe4c05c628f2_6.action = .yes :=
  recorded_iff check_fe4c05c628f2_6 e
example : tests check_fe4c05c628f2_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
