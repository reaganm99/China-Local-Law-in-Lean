import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《阜阳市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9610d28bf
原文节选
第一条（节选）　根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《安徽省人民代表大会及其常务委员会立法条例》，结合本市实际，制定本规定。
地方制定条款中的本地实际
-/
def check_e41234da860d_1 : Rule :=
  ⟨"根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《安徽省人民代表大会及其常务委员会立法条例》，", .circumstance, "结合本市实际", "制定本规定"⟩
theorem rule_e41234da860d_1 (e : Evidence) :
    review check_e41234da860d_1 e = .recorded ↔ e.scope check_e41234da860d_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e41234da860d_1 e = .yes ∧ e.record check_e41234da860d_1.action = .yes ∧
      e.follows check_e41234da860d_1.basis check_e41234da860d_1.action = .yes :=
  recorded_iff check_e41234da860d_1 e
example : tests check_e41234da860d_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
