import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《恩施土家族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d
原文节选
第七条（节选）　州人民代表大会依照本州民族的政治、经济和文化特点，制定自治条例和单行条例。
所据情况和办理记录
-/
def check_e974b325f56d_7 : Rule :=
  ⟨"州人民代表大会", .circumstance, "依照本州民族的政治、经济和文化特点", "制定自治条例和单行条例"⟩
theorem rule_e974b325f56d_7 (e : Evidence) :
    review check_e974b325f56d_7 e = .recorded ↔ e.scope check_e974b325f56d_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e974b325f56d_7 e = .yes ∧ e.record check_e974b325f56d_7.action = .yes ∧
      e.follows check_e974b325f56d_7.basis check_e974b325f56d_7.action = .yes :=
  recorded_iff check_e974b325f56d_7 e
example : tests check_e974b325f56d_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
