import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《马鞍山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd34c6edd
原文节选
第一条（节选）　根据《中华人民共和国立法法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》，结合本市实际，制定本规定。
地方制定条款中的本地实际
-/
def check_314279e63fed_1 : Rule :=
  ⟨"根据《中华人民共和国立法法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》，", .circumstance, "结合本市实际", "制定本规定"⟩
theorem rule_314279e63fed_1 (e : Evidence) :
    review check_314279e63fed_1 e = .recorded ↔ e.scope check_314279e63fed_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_314279e63fed_1 e = .yes ∧ e.record check_314279e63fed_1.action = .yes ∧
      e.follows check_314279e63fed_1.basis check_314279e63fed_1.action = .yes :=
  recorded_iff check_314279e63fed_1 e
example : tests check_314279e63fed_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
