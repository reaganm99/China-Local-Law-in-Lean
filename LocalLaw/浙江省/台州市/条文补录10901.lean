import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第三条（节选）　市人民代表大会及其常务委员会依照法律规定的权限制定地方性法规。
授权范围和办理记录
-/
def check_53d701852949_3 : Rule :=
  ⟨"市人民代表大会及其常务委员会", .authorization, "依照法律规定的权限", "制定地方性法规"⟩
theorem rule_53d701852949_3 (e : Evidence) :
    review check_53d701852949_3 e = .recorded ↔ e.scope check_53d701852949_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_53d701852949_3 e = .yes ∧ e.record check_53d701852949_3.action = .yes ∧
      e.follows check_53d701852949_3.basis check_53d701852949_3.action = .yes :=
  recorded_iff check_53d701852949_3 e
example : tests check_53d701852949_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
