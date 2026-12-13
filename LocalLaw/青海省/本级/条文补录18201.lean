import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第一条（节选）　根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国公务员法》《中华人民共和国监察法》《中华人民共和国人民法院组织法》《中华人民共和国人民检察院组织法》等有关规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_68dd06430c95_1 : Rule :=
  ⟨"根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国公务员法》《中华人民共和国监察法》《中华人民共和国人民法院组织法》《中华人民共和国人民检察院组织法》等有关规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_68dd06430c95_1 (e : Evidence) :
    review check_68dd06430c95_1 e = .recorded ↔ e.scope check_68dd06430c95_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_68dd06430c95_1 e = .yes ∧ e.record check_68dd06430c95_1.action = .yes ∧
      e.follows check_68dd06430c95_1.basis check_68dd06430c95_1.action = .yes :=
  recorded_iff check_68dd06430c95_1 e
example : tests check_68dd06430c95_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《青海省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410175c235cda
原文节选
第一条（节选）　为了加强对地震安全性评价的管理，防御和减轻地震灾害，保护人民生命和财产安全，根据《中华人民共和国防震减灾法》《地震安全性评价管理条例》和有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_7fb85d647a08_1 : Rule :=
  ⟨"为了加强对地震安全性评价的管理，防御和减轻地震灾害，保护人民生命和财产安全，根据《中华人民共和国防震减灾法》《地震安全性评价管理条例》和有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_7fb85d647a08_1 (e : Evidence) :
    review check_7fb85d647a08_1 e = .recorded ↔ e.scope check_7fb85d647a08_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7fb85d647a08_1 e = .yes ∧ e.record check_7fb85d647a08_1.action = .yes ∧
      e.follows check_7fb85d647a08_1.basis check_7fb85d647a08_1.action = .yes :=
  recorded_iff check_7fb85d647a08_1 e
example : tests check_7fb85d647a08_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文节选
第一条（节选）　为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会的可持续发展，根据《中华人民共和国防震减灾法》等有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_53400582515a_1 : Rule :=
  ⟨"为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会的可持续发展，根据《中华人民共和国防震减灾法》等有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_53400582515a_1 (e : Evidence) :
    review check_53400582515a_1 e = .recorded ↔ e.scope check_53400582515a_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_53400582515a_1 e = .yes ∧ e.record check_53400582515a_1.action = .yes ∧
      e.follows check_53400582515a_1.basis check_53400582515a_1.action = .yes :=
  recorded_iff check_53400582515a_1 e
example : tests check_53400582515a_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
