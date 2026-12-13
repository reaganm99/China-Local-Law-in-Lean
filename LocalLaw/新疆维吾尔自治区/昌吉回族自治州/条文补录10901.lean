import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第六十六条（节选）　对地方性法规、自治条例和单行条例和其他规范性文件，制定机关根据维护法制统一的原则和改革发展的需要进行清理。
所据情况和办理记录
-/
def check_5618bb46c001_66 : Rule :=
  ⟨"对地方性法规、自治条例和单行条例和其他规范性文件，制定机关", .circumstance, "根据维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_5618bb46c001_66 (e : Evidence) :
    review check_5618bb46c001_66 e = .recorded ↔ e.scope check_5618bb46c001_66.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5618bb46c001_66 e = .yes ∧ e.record check_5618bb46c001_66.action = .yes ∧
      e.follows check_5618bb46c001_66.basis check_5618bb46c001_66.action = .yes :=
  recorded_iff check_5618bb46c001_66 e
example : tests check_5618bb46c001_66 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
