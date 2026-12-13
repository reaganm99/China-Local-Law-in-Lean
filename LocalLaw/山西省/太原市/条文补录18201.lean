import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第一条（节选）　根据《中华人民共和国城乡规划法》和有关法律、法规的规定，结合本市实际，制定本条例。
地方制定条款中的本地实际
-/
def check_177735afc76c_1 : Rule :=
  ⟨"根据《中华人民共和国城乡规划法》和有关法律、法规的规定，", .circumstance, "结合本市实际", "制定本条例"⟩
theorem rule_177735afc76c_1 (e : Evidence) :
    review check_177735afc76c_1 e = .recorded ↔ e.scope check_177735afc76c_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_177735afc76c_1 e = .yes ∧ e.record check_177735afc76c_1.action = .yes ∧
      e.follows check_177735afc76c_1.basis check_177735afc76c_1.action = .yes :=
  recorded_iff check_177735afc76c_1 e
example : tests check_177735afc76c_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《太原市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128713cad2f54
原文节选
第一条（节选）　根据国务院《城市道路管理条例》和有关法律、法规的规定，结合本市实际，制定本条例。
地方制定条款中的本地实际
-/
def check_4875b17260ec_1 : Rule :=
  ⟨"根据国务院《城市道路管理条例》和有关法律、法规的规定，", .circumstance, "结合本市实际", "制定本条例"⟩
theorem rule_4875b17260ec_1 (e : Evidence) :
    review check_4875b17260ec_1 e = .recorded ↔ e.scope check_4875b17260ec_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4875b17260ec_1 e = .yes ∧ e.record check_4875b17260ec_1.action = .yes ∧
      e.follows check_4875b17260ec_1.basis check_4875b17260ec_1.action = .yes :=
  recorded_iff check_4875b17260ec_1 e
example : tests check_4875b17260ec_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《太原市文物保护和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870b3b72ecc
原文节选
第一条（节选）　根据《中华人民共和国文物保护法》，结合本市实际，制定本办法。
地方制定条款中的本地实际
-/
def check_b305528cc6c1_1 : Rule :=
  ⟨"根据《中华人民共和国文物保护法》，", .circumstance, "结合本市实际", "制定本办法"⟩
theorem rule_b305528cc6c1_1 (e : Evidence) :
    review check_b305528cc6c1_1 e = .recorded ↔ e.scope check_b305528cc6c1_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b305528cc6c1_1 e = .yes ∧ e.record check_b305528cc6c1_1.action = .yes ∧
      e.follows check_b305528cc6c1_1.basis check_b305528cc6c1_1.action = .yes :=
  recorded_iff check_b305528cc6c1_1 e
example : tests check_b305528cc6c1_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
