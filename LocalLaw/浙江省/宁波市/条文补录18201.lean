import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《宁波市农村绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16
原文节选
第一条（节选）　根据《中华人民共和国森林法》、《中华人民共和国森林法实施条例》及其他有关法律、法规，结合本市实际，制定本条例。
地方制定条款中的本地实际
-/
def check_c6b6ef9adba5_1 : Rule :=
  ⟨"根据《中华人民共和国森林法》、《中华人民共和国森林法实施条例》及其他有关法律、法规，", .circumstance, "结合本市实际", "制定本条例"⟩
theorem rule_c6b6ef9adba5_1 (e : Evidence) :
    review check_c6b6ef9adba5_1 e = .recorded ↔ e.scope check_c6b6ef9adba5_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c6b6ef9adba5_1 e = .yes ∧ e.record check_c6b6ef9adba5_1.action = .yes ∧
      e.follows check_c6b6ef9adba5_1.basis check_c6b6ef9adba5_1.action = .yes :=
  recorded_iff check_c6b6ef9adba5_1 e
example : tests check_c6b6ef9adba5_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宁波市防洪条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f42cb482527
原文节选
第一条（节选）　根据《中华人民共和国防洪法》和有关法律、法规，结合本市实际，制定本条例。
地方制定条款中的本地实际
-/
def check_80df588a594a_1 : Rule :=
  ⟨"根据《中华人民共和国防洪法》和有关法律、法规，", .circumstance, "结合本市实际", "制定本条例"⟩
theorem rule_80df588a594a_1 (e : Evidence) :
    review check_80df588a594a_1 e = .recorded ↔ e.scope check_80df588a594a_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_80df588a594a_1 e = .yes ∧ e.record check_80df588a594a_1.action = .yes ∧
      e.follows check_80df588a594a_1.basis check_80df588a594a_1.action = .yes :=
  recorded_iff check_80df588a594a_1 e
example : tests check_80df588a594a_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
