import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第四十四条（节选）　常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对法规草案的意见。
所据情况和办理记录
-/
def check_4bf95396d49a_44 : Rule :=
  ⟨"常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对法规草案的意见"⟩
theorem rule_4bf95396d49a_44 (e : Evidence) :
    review check_4bf95396d49a_44 e = .recorded ↔ e.scope check_4bf95396d49a_44.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4bf95396d49a_44 e = .yes ∧ e.record check_4bf95396d49a_44.action = .yes ∧
      e.follows check_4bf95396d49a_44.basis check_4bf95396d49a_44.action = .yes :=
  recorded_iff check_4bf95396d49a_44 e
example : tests check_4bf95396d49a_44 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文节选
第八条（节选）　珠海港各港区规划由港口主管部门依据国家批准的珠海港港口总体规划组织编制，并按规定报批准机关批准。
明示办理依据和办理记录
-/
def check_4ad8bd349c7e_8 : Rule :=
  ⟨"珠海港各港区规划由港口主管部门", .standard, "依据国家批准的珠海港港口总体规划", "组织编制，并按规定报批准机关批准"⟩
theorem rule_4ad8bd349c7e_8 (e : Evidence) :
    review check_4ad8bd349c7e_8 e = .recorded ↔ e.scope check_4ad8bd349c7e_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4ad8bd349c7e_8 e = .yes ∧ e.record check_4ad8bd349c7e_8.action = .yes ∧
      e.follows check_4ad8bd349c7e_8.basis check_4ad8bd349c7e_8.action = .yes :=
  recorded_iff check_4ad8bd349c7e_8 e
example : tests check_4ad8bd349c7e_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
