import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第五十二条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点，加强市人民代表大会常务委员会主任会议组成人员、市人民代表大会专门委员会与基层立法联系点的联系与指导，深入听取基层群众和有关方面对地方性法规草案和地方立法工作的意见。
所据情况和办理记录
-/
def check_deea71102baa_52 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，加强市人民代表大会常务委员会主任会议组成人员、市人民代表大会专门委员会与基层立法联系点的联系与指导，深入听取基层群众和有关方面对地方性法规草案和地方立法工作的意见"⟩
theorem rule_deea71102baa_52 (e : Evidence) :
    review check_deea71102baa_52 e = .recorded ↔ e.scope check_deea71102baa_52.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_deea71102baa_52 e = .yes ∧ e.record check_deea71102baa_52.action = .yes ∧
      e.follows check_deea71102baa_52.basis check_deea71102baa_52.action = .yes :=
  recorded_iff check_deea71102baa_52 e
example : tests check_deea71102baa_52 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
