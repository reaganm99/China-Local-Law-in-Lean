import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第五条（节选）　根据森林资源保护发展的需要，建立省、市（州）、县（市、区）、乡（镇）、村（社区）五级林长制。
所据情况和办理记录
-/
def check_f705b04fed9c_5 : Rule :=
  ⟨"", .circumstance, "根据森林资源保护发展的需要", "建立省、市（州）、县（市、区）、乡（镇）、村（社区）五级林长制"⟩
theorem rule_f705b04fed9c_5 (e : Evidence) :
    review check_f705b04fed9c_5 e = .recorded ↔ e.scope check_f705b04fed9c_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f705b04fed9c_5 e = .yes ∧ e.record check_f705b04fed9c_5.action = .yes ∧
      e.follows check_f705b04fed9c_5.basis check_f705b04fed9c_5.action = .yes :=
  recorded_iff check_f705b04fed9c_5 e
example : tests check_f705b04fed9c_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
