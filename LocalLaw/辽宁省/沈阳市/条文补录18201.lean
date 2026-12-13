import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《沈阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d51e513e
原文节选
第一条（节选）　根据《辽宁省养犬管理规定》，结合本市实际，制定本条例。
地方制定条款中的本地实际
-/
def check_c11c48ceb4c5_1 : Rule :=
  ⟨"根据《辽宁省养犬管理规定》，", .circumstance, "结合本市实际", "制定本条例"⟩
theorem rule_c11c48ceb4c5_1 (e : Evidence) :
    review check_c11c48ceb4c5_1 e = .recorded ↔ e.scope check_c11c48ceb4c5_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c11c48ceb4c5_1 e = .yes ∧ e.record check_c11c48ceb4c5_1.action = .yes ∧
      e.follows check_c11c48ceb4c5_1.basis check_c11c48ceb4c5_1.action = .yes :=
  recorded_iff check_c11c48ceb4c5_1 e
example : tests check_c11c48ceb4c5_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《沈阳市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21c8a31719ca
原文节选
第一条（节选）　根据《中华人民共和国残疾人保障法》和《辽宁省实施〈中华人民共和国残疾人保障法〉办法》等法律、法规的规定，结合本市实际，制定本条例。
地方制定条款中的本地实际
-/
def check_b8507bae058c_1 : Rule :=
  ⟨"根据《中华人民共和国残疾人保障法》和《辽宁省实施〈中华人民共和国残疾人保障法〉办法》等法律、法规的规定，", .circumstance, "结合本市实际", "制定本条例"⟩
theorem rule_b8507bae058c_1 (e : Evidence) :
    review check_b8507bae058c_1 e = .recorded ↔ e.scope check_b8507bae058c_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b8507bae058c_1 e = .yes ∧ e.record check_b8507bae058c_1.action = .yes ∧
      e.follows check_b8507bae058c_1.basis check_b8507bae058c_1.action = .yes :=
  recorded_iff check_b8507bae058c_1 e
example : tests check_b8507bae058c_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
原文节选
第一条（节选）　根据《中华人民共和国气象法》等法律、法规的规定，结合本市实际，制定本条例。
地方制定条款中的本地实际
-/
def check_1a042d6476bf_1 : Rule :=
  ⟨"根据《中华人民共和国气象法》等法律、法规的规定，", .circumstance, "结合本市实际", "制定本条例"⟩
theorem rule_1a042d6476bf_1 (e : Evidence) :
    review check_1a042d6476bf_1 e = .recorded ↔ e.scope check_1a042d6476bf_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1a042d6476bf_1 e = .yes ∧ e.record check_1a042d6476bf_1.action = .yes ∧
      e.follows check_1a042d6476bf_1.basis check_1a042d6476bf_1.action = .yes :=
  recorded_iff check_1a042d6476bf_1 e
example : tests check_1a042d6476bf_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
