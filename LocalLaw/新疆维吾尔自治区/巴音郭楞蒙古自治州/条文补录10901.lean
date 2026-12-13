import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第十五条（节选）　常务委员会根据本行政区域内具体情况和实际需要，编制立法规划和年度立法计划。
所据情况和办理记录
-/
def check_995ca5643240_15 : Rule :=
  ⟨"常务委员会", .circumstance, "根据本行政区域内具体情况和实际需要", "编制立法规划和年度立法计划"⟩
theorem rule_995ca5643240_15 (e : Evidence) :
    review check_995ca5643240_15 e = .recorded ↔ e.scope check_995ca5643240_15.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_995ca5643240_15 e = .yes ∧ e.record check_995ca5643240_15.action = .yes ∧
      e.follows check_995ca5643240_15.basis check_995ca5643240_15.action = .yes :=
  recorded_iff check_995ca5643240_15 e
example : tests check_995ca5643240_15 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第七十条（节选）　对地方性法规、自治条例、单行条例和其他规范性文件，制定机关根据维护法制统一的原则和改革发展的需要进行清理。
所据情况和办理记录
-/
def check_995ca5643240_70 : Rule :=
  ⟨"对地方性法规、自治条例、单行条例和其他规范性文件，制定机关", .circumstance, "根据维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_995ca5643240_70 (e : Evidence) :
    review check_995ca5643240_70 e = .recorded ↔ e.scope check_995ca5643240_70.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_995ca5643240_70 e = .yes ∧ e.record check_995ca5643240_70.action = .yes ∧
      e.follows check_995ca5643240_70.basis check_995ca5643240_70.action = .yes :=
  recorded_iff check_995ca5643240_70 e
example : tests check_995ca5643240_70 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第十六条（节选）　秘书处根据需要设立若干工作机构。
所据情况和办理记录
-/
def check_ff1f610a09ca_16 : Rule :=
  ⟨"秘书处", .circumstance, "根据需要", "设立若干工作机构"⟩
theorem rule_ff1f610a09ca_16 (e : Evidence) :
    review check_ff1f610a09ca_16 e = .recorded ↔ e.scope check_ff1f610a09ca_16.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ff1f610a09ca_16 e = .yes ∧ e.record check_ff1f610a09ca_16.action = .yes ∧
      e.follows check_ff1f610a09ca_16.basis check_ff1f610a09ca_16.action = .yes :=
  recorded_iff check_ff1f610a09ca_16 e
example : tests check_ff1f610a09ca_16 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
