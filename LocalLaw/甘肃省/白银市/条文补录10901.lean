import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第四条（节选）　市人民代表大会及其常务委员会根据实际需要设立基层立法联系点、聘请立法顾问、设立立法研究咨询基地等，深入听取基层群众和有关方面对法律法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_e4ca6d605263_4 : Rule :=
  ⟨"市人民代表大会及其常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点、聘请立法顾问、设立立法研究咨询基地等，深入听取基层群众和有关方面对法律法规草案和立法工作的意见"⟩
theorem rule_e4ca6d605263_4 (e : Evidence) :
    review check_e4ca6d605263_4 e = .recorded ↔ e.scope check_e4ca6d605263_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e4ca6d605263_4 e = .yes ∧ e.record check_e4ca6d605263_4.action = .yes ∧
      e.follows check_e4ca6d605263_4.basis check_e4ca6d605263_4.action = .yes :=
  recorded_iff check_e4ca6d605263_4 e
example : tests check_e4ca6d605263_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《白银市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b
原文节选
第十四条（节选）　具体范围由市、县（区）人民政府根据实际划定和调整，并向社会公布。
所据情况和办理记录
-/
def check_c6cc90aee13c_14 : Rule :=
  ⟨"具体范围由市、县（区）人民政府", .circumstance, "根据实际", "划定和调整，并向社会公布"⟩
theorem rule_c6cc90aee13c_14 (e : Evidence) :
    review check_c6cc90aee13c_14 e = .recorded ↔ e.scope check_c6cc90aee13c_14.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c6cc90aee13c_14 e = .yes ∧ e.record check_c6cc90aee13c_14.action = .yes ∧
      e.follows check_c6cc90aee13c_14.basis check_c6cc90aee13c_14.action = .yes :=
  recorded_iff check_c6cc90aee13c_14 e
example : tests check_c6cc90aee13c_14 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
