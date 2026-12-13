import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《湘西土家族苗族自治州气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef
原文节选
第一条（节选）　【立法目的】为了加强气象灾害的防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全，根据《中华人民共和国气象法》、《中华人民共和国突发事件应对法》、国务院《气象灾害防御条例》等法律法规，结合本州实际，制定本条例。
地方制定条款中的本地实际
-/
def check_3245bf218c37_1 : Rule :=
  ⟨"【立法目的】为了加强气象灾害的防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全，根据《中华人民共和国气象法》、《中华人民共和国突发事件应对法》、国务院《气象灾害防御条例》等法律法规，", .circumstance, "结合本州实际", "制定本条例"⟩
theorem rule_3245bf218c37_1 (e : Evidence) :
    review check_3245bf218c37_1 e = .recorded ↔ e.scope check_3245bf218c37_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3245bf218c37_1 e = .yes ∧ e.record check_3245bf218c37_1.action = .yes ∧
      e.follows check_3245bf218c37_1.basis check_3245bf218c37_1.action = .yes :=
  recorded_iff check_3245bf218c37_1 e
example : tests check_3245bf218c37_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
