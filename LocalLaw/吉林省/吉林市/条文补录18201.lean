import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《吉林市防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c1c0b2c42f7
原文节选
第一条（节选）　为防治洪水，防御、减轻洪涝灾害，保障人民生命财产安全和经济建设顺利进行，根据《中华人民共和国防洪法》《中华人民共和国防汛条例》《吉林省防汛条例》等有关法律、法规，结合本市实际，制定本条例。
地方制定条款中的本地实际
-/
def check_79a6d7b4b86b_1 : Rule :=
  ⟨"为防治洪水，防御、减轻洪涝灾害，保障人民生命财产安全和经济建设顺利进行，根据《中华人民共和国防洪法》《中华人民共和国防汛条例》《吉林省防汛条例》等有关法律、法规，", .circumstance, "结合本市实际", "制定本条例"⟩
theorem rule_79a6d7b4b86b_1 (e : Evidence) :
    review check_79a6d7b4b86b_1 e = .recorded ↔ e.scope check_79a6d7b4b86b_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_79a6d7b4b86b_1 e = .yes ∧ e.record check_79a6d7b4b86b_1.action = .yes ∧
      e.follows check_79a6d7b4b86b_1.basis check_79a6d7b4b86b_1.action = .yes :=
  recorded_iff check_79a6d7b4b86b_1 e
example : tests check_79a6d7b4b86b_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
