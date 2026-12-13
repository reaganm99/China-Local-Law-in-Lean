import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
原文节选
第五十二条（节选）　常务委员会根据维护法制统一的原则和改革发展的需要组织开展有关地方性法规的清理。
所据情况和办理记录
-/
def check_9585e9b28bbf_52 : Rule :=
  ⟨"常务委员会", .circumstance, "根据维护法制统一的原则和改革发展的需要", "组织开展有关地方性法规的清理"⟩
theorem rule_9585e9b28bbf_52 (e : Evidence) :
    review check_9585e9b28bbf_52 e = .recorded ↔ e.scope check_9585e9b28bbf_52.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9585e9b28bbf_52 e = .yes ∧ e.record check_9585e9b28bbf_52.action = .yes ∧
      e.follows check_9585e9b28bbf_52.basis check_9585e9b28bbf_52.action = .yes :=
  recorded_iff check_9585e9b28bbf_52 e
example : tests check_9585e9b28bbf_52 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
