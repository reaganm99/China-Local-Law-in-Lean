import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第六十四条（节选）　常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_3ff67212623f_64 : Rule :=
  ⟨"常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见"⟩
theorem rule_3ff67212623f_64 (e : Evidence) :
    review check_3ff67212623f_64 e = .recorded ↔ e.scope check_3ff67212623f_64.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3ff67212623f_64 e = .yes ∧ e.record check_3ff67212623f_64.action = .yes ∧
      e.follows check_3ff67212623f_64.basis check_3ff67212623f_64.action = .yes :=
  recorded_iff check_3ff67212623f_64 e
example : tests check_3ff67212623f_64 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第六十六条（节选）　对本市地方性法规、市人民政府规章和其他规范性文件，制定机关根据维护法制统一的原则和改革发展的需要进行清理。
所据情况和办理记录
-/
def check_3ff67212623f_66 : Rule :=
  ⟨"对本市地方性法规、市人民政府规章和其他规范性文件，制定机关", .circumstance, "根据维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_3ff67212623f_66 (e : Evidence) :
    review check_3ff67212623f_66 e = .recorded ↔ e.scope check_3ff67212623f_66.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3ff67212623f_66 e = .yes ∧ e.record check_3ff67212623f_66.action = .yes ∧
      e.follows check_3ff67212623f_66.basis check_3ff67212623f_66.action = .yes :=
  recorded_iff check_3ff67212623f_66 e
example : tests check_3ff67212623f_66 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第六十七条（节选）　常务委员会对市人民政府规章的备案审查依照《四川省各级人民代表大会常务委员会规范性文件备案审查条例》处理。
明示办理依据和办理记录
-/
def check_3ff67212623f_67 : Rule :=
  ⟨"常务委员会对市人民政府规章的备案审查", .standard, "依照《四川省各级人民代表大会常务委员会规范性文件备案审查条例》", "处理"⟩
theorem rule_3ff67212623f_67 (e : Evidence) :
    review check_3ff67212623f_67 e = .recorded ↔ e.scope check_3ff67212623f_67.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3ff67212623f_67 e = .yes ∧ e.record check_3ff67212623f_67.action = .yes ∧
      e.follows check_3ff67212623f_67.basis check_3ff67212623f_67.action = .yes :=
  recorded_iff check_3ff67212623f_67 e
example : tests check_3ff67212623f_67 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
