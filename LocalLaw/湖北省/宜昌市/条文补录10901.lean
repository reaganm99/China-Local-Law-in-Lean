import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文节选
第八条（节选）　常务委员会工作机构根据市人民代表大会专门委员会（以下简称专门委员会）、市人民政府法制工作机构以及有关方面的立法建议，统一研究、协调论证，提出立法规划草案和立法计划草案，提请常务委员会主任会议审议通过。
所据情况和办理记录
-/
def check_661ebb005e7d_8 : Rule :=
  ⟨"常务委员会工作机构", .circumstance, "根据市人民代表大会专门委员会（以下简称专门委员会）、市人民政府法制工作机构以及有关方面的立法建议", "统一研究、协调论证，提出立法规划草案和立法计划草案，提请常务委员会主任会议审议通过"⟩
theorem rule_661ebb005e7d_8 (e : Evidence) :
    review check_661ebb005e7d_8 e = .recorded ↔ e.scope check_661ebb005e7d_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_661ebb005e7d_8 e = .yes ∧ e.record check_661ebb005e7d_8.action = .yes ∧
      e.follows check_661ebb005e7d_8.basis check_661ebb005e7d_8.action = .yes :=
  recorded_iff check_661ebb005e7d_8 e
example : tests check_661ebb005e7d_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
