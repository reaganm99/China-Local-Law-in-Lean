import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《湖南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc866017bc02d337d0484
原文节选
第一条（节选）　根据《中华人民共和国防洪法》（以下简称《防洪法》）和其他有关法律、法规的规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_ec2268f15ef2_1 : Rule :=
  ⟨"根据《中华人民共和国防洪法》（以下简称《防洪法》）和其他有关法律、法规的规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_ec2268f15ef2_1 (e : Evidence) :
    review check_ec2268f15ef2_1 e = .recorded ↔ e.scope check_ec2268f15ef2_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ec2268f15ef2_1 e = .yes ∧ e.record check_ec2268f15ef2_1.action = .yes ∧
      e.follows check_ec2268f15ef2_1.basis check_ec2268f15ef2_1.action = .yes :=
  recorded_iff check_ec2268f15ef2_1 e
example : tests check_ec2268f15ef2_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287958d936a2
原文节选
第一条（节选）　根据《中华人民共和国防震减灾法》和有关法律、法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_119536dbe657_1 : Rule :=
  ⟨"根据《中华人民共和国防震减灾法》和有关法律、法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_119536dbe657_1 (e : Evidence) :
    review check_119536dbe657_1 e = .recorded ↔ e.scope check_119536dbe657_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_119536dbe657_1 e = .yes ∧ e.record check_119536dbe657_1.action = .yes ∧
      e.follows check_119536dbe657_1.basis check_119536dbe657_1.action = .yes :=
  recorded_iff check_119536dbe657_1 e
example : tests check_119536dbe657_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
