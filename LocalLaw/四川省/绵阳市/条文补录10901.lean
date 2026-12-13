import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第六十三条（节选）　对本市地方性法规、地方政府规章和其他规范性文件，制定机关根据维护法制统一的原则和改革发展的需要进行清理。
所据情况和办理记录
-/
def check_72594047bd5b_63 : Rule :=
  ⟨"对本市地方性法规、地方政府规章和其他规范性文件，制定机关", .circumstance, "根据维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_72594047bd5b_63 (e : Evidence) :
    review check_72594047bd5b_63 e = .recorded ↔ e.scope check_72594047bd5b_63.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_72594047bd5b_63 e = .yes ∧ e.record check_72594047bd5b_63.action = .yes ∧
      e.follows check_72594047bd5b_63.basis check_72594047bd5b_63.action = .yes :=
  recorded_iff check_72594047bd5b_63 e
example : tests check_72594047bd5b_63 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第六十四条（节选）　市人民代表大会常务委员会对市人民政府规章的备案审查依照《四川省各级人民代表大会常务委员会规范性文件备案审查条例》处理。
明示办理依据和办理记录
-/
def check_72594047bd5b_64 : Rule :=
  ⟨"市人民代表大会常务委员会对市人民政府规章的备案审查", .standard, "依照《四川省各级人民代表大会常务委员会规范性文件备案审查条例》", "处理"⟩
theorem rule_72594047bd5b_64 (e : Evidence) :
    review check_72594047bd5b_64 e = .recorded ↔ e.scope check_72594047bd5b_64.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_72594047bd5b_64 e = .yes ∧ e.record check_72594047bd5b_64.action = .yes ∧
      e.follows check_72594047bd5b_64.basis check_72594047bd5b_64.action = .yes :=
  recorded_iff check_72594047bd5b_64 e
example : tests check_72594047bd5b_64 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
