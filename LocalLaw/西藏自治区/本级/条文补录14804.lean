import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第五十八条（节选）　县级以上人民政府及其民政部门根据需要设立未成年人救助保护机构、儿童福利机构，负责收留、抚养由民政部门监护的未成年人。
所据情况和办理记录
-/
def check_4bf38e4a815f_58 : Rule :=
  ⟨"县级以上人民政府及其民政部门", .circumstance, "根据需要", "设立未成年人救助保护机构、儿童福利机构，负责收留、抚养由民政部门监护的未成年人"⟩
theorem rule_4bf38e4a815f_58 (e : Evidence) :
    review check_4bf38e4a815f_58 e = .recorded ↔ e.scope check_4bf38e4a815f_58.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4bf38e4a815f_58 e = .yes ∧ e.record check_4bf38e4a815f_58.action = .yes ∧
      e.follows check_4bf38e4a815f_58.basis check_4bf38e4a815f_58.action = .yes :=
  recorded_iff check_4bf38e4a815f_58 e
example : tests check_4bf38e4a815f_58 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
