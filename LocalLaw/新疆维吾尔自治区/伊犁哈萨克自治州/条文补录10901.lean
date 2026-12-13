import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第四十七条（节选）　对地方性法规、自治条例、单行条例和其他规范性文件，制定机关根据维护法制统一的原则和改革发展的需要进行清理。
所据情况和办理记录
-/
def check_de809fdb6188_47 : Rule :=
  ⟨"对地方性法规、自治条例、单行条例和其他规范性文件，制定机关", .circumstance, "根据维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_de809fdb6188_47 (e : Evidence) :
    review check_de809fdb6188_47 e = .recorded ↔ e.scope check_de809fdb6188_47.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_de809fdb6188_47 e = .yes ∧ e.record check_de809fdb6188_47.action = .yes ∧
      e.follows check_de809fdb6188_47.basis check_de809fdb6188_47.action = .yes :=
  recorded_iff check_de809fdb6188_47 e
example : tests check_de809fdb6188_47 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第十六条（节选）　秘书处由秘书长、副秘书长组成，根据需要设立若干工作组。
所据情况和办理记录
-/
def check_e565cc57b887_16 : Rule :=
  ⟨"秘书处由秘书长、副秘书长组成，", .circumstance, "根据需要", "设立若干工作组"⟩
theorem rule_e565cc57b887_16 (e : Evidence) :
    review check_e565cc57b887_16 e = .recorded ↔ e.scope check_e565cc57b887_16.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e565cc57b887_16 e = .yes ∧ e.record check_e565cc57b887_16.action = .yes ∧
      e.follows check_e565cc57b887_16.basis check_e565cc57b887_16.action = .yes :=
  recorded_iff check_e565cc57b887_16 e
example : tests check_e565cc57b887_16 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
