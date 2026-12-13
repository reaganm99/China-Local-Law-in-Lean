import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第六十四条（节选）　对地方性法规、自治条例、单行条例和其他规范性文件，制定机关根据维护法制统一的原则和改革发展的需要进行清理。
所据情况和办理记录
-/
def check_f8464127ec6a_64 : Rule :=
  ⟨"对地方性法规、自治条例、单行条例和其他规范性文件，制定机关", .circumstance, "根据维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_f8464127ec6a_64 (e : Evidence) :
    review check_f8464127ec6a_64 e = .recorded ↔ e.scope check_f8464127ec6a_64.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f8464127ec6a_64 e = .yes ∧ e.record check_f8464127ec6a_64.action = .yes ∧
      e.follows check_f8464127ec6a_64.basis check_f8464127ec6a_64.action = .yes :=
  recorded_iff check_f8464127ec6a_64 e
example : tests check_f8464127ec6a_64 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第八条（节选）　代表小组会议推选小组召集人，小组召集人负责主持代表小组会议，按照会议日程安排，组织代表讨论和审议。
明示办理依据和办理记录
-/
def check_073362df1073_8 : Rule :=
  ⟨"代表小组会议推选小组召集人，小组召集人负责主持代表小组会议，", .standard, "按照会议日程安排", "组织代表讨论和审议"⟩
theorem rule_073362df1073_8 (e : Evidence) :
    review check_073362df1073_8 e = .recorded ↔ e.scope check_073362df1073_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_073362df1073_8 e = .yes ∧ e.record check_073362df1073_8.action = .yes ∧
      e.follows check_073362df1073_8.basis check_073362df1073_8.action = .yes :=
  recorded_iff check_073362df1073_8 e
example : tests check_073362df1073_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第十七条（节选）　秘书处根据需要设立若干工作机构。
所据情况和办理记录
-/
def check_073362df1073_17 : Rule :=
  ⟨"秘书处", .circumstance, "根据需要", "设立若干工作机构"⟩
theorem rule_073362df1073_17 (e : Evidence) :
    review check_073362df1073_17 e = .recorded ↔ e.scope check_073362df1073_17.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_073362df1073_17 e = .yes ∧ e.record check_073362df1073_17.action = .yes ∧
      e.follows check_073362df1073_17.basis check_073362df1073_17.action = .yes :=
  recorded_iff check_073362df1073_17 e
example : tests check_073362df1073_17 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
