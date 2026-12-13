import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《包头市五当召保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190917c8696762b
原文节选
第二十一条（节选）　五当召停车场，按照保护规划设置，入区线路配置专用环保游览车和非机动游览车。
明示办理依据和办理记录
-/
def check_4028106d266e_21 : Rule :=
  ⟨"五当召停车场，", .standard, "按照保护规划", "设置，入区线路配置专用环保游览车和非机动游览车"⟩
theorem rule_4028106d266e_21 (e : Evidence) :
    review check_4028106d266e_21 e = .recorded ↔ e.scope check_4028106d266e_21.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4028106d266e_21 e = .yes ∧ e.record check_4028106d266e_21.action = .yes ∧
      e.follows check_4028106d266e_21.basis check_4028106d266e_21.action = .yes :=
  recorded_iff check_4028106d266e_21 e
example : tests check_4028106d266e_21 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第十三条（节选）　常务委员会法制工作机构根据立法建议项目论证情况，提出立法规划草案和立法计划草案。
所据情况和办理记录
-/
def check_3cb1c0258161_13 : Rule :=
  ⟨"常务委员会法制工作机构", .circumstance, "根据立法建议项目论证情况", "提出立法规划草案和立法计划草案"⟩
theorem rule_3cb1c0258161_13 (e : Evidence) :
    review check_3cb1c0258161_13 e = .recorded ↔ e.scope check_3cb1c0258161_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3cb1c0258161_13 e = .yes ∧ e.record check_3cb1c0258161_13.action = .yes ∧
      e.follows check_3cb1c0258161_13.basis check_3cb1c0258161_13.action = .yes :=
  recorded_iff check_3cb1c0258161_13 e
example : tests check_3cb1c0258161_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第五十五条（节选）　地方性法规解释草案经常务委员会会议审议，由市人民代表大会法制委员会根据常务委员会组成人员的审议意见进行统一审议，提出解释草案表决稿。
所据情况和办理记录
-/
def check_3cb1c0258161_55 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，由市人民代表大会法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行统一审议，提出解释草案表决稿"⟩
theorem rule_3cb1c0258161_55 (e : Evidence) :
    review check_3cb1c0258161_55 e = .recorded ↔ e.scope check_3cb1c0258161_55.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3cb1c0258161_55 e = .yes ∧ e.record check_3cb1c0258161_55.action = .yes ∧
      e.follows check_3cb1c0258161_55.basis check_3cb1c0258161_55.action = .yes :=
  recorded_iff check_3cb1c0258161_55 e
example : tests check_3cb1c0258161_55 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第六十七条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案、立法工作的意见。
所据情况和办理记录
-/
def check_3cb1c0258161_67 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案、立法工作的意见"⟩
theorem rule_3cb1c0258161_67 (e : Evidence) :
    review check_3cb1c0258161_67 e = .recorded ↔ e.scope check_3cb1c0258161_67.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3cb1c0258161_67 e = .yes ∧ e.record check_3cb1c0258161_67.action = .yes ∧
      e.follows check_3cb1c0258161_67.basis check_3cb1c0258161_67.action = .yes :=
  recorded_iff check_3cb1c0258161_67 e
example : tests check_3cb1c0258161_67 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第二十四条（节选）　大会秘书处根据工作需要设立若干办事机构，负责办理会议的各项具体事务。
所据情况和办理记录
-/
def check_d46332588422_24 : Rule :=
  ⟨"大会秘书处", .circumstance, "根据工作需要", "设立若干办事机构，负责办理会议的各项具体事务"⟩
theorem rule_d46332588422_24 (e : Evidence) :
    review check_d46332588422_24 e = .recorded ↔ e.scope check_d46332588422_24.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d46332588422_24 e = .yes ∧ e.record check_d46332588422_24.action = .yes ∧
      e.follows check_d46332588422_24.basis check_d46332588422_24.action = .yes :=
  recorded_iff check_d46332588422_24 e
example : tests check_d46332588422_24 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第十八条（节选）　镇人民政府根据镇总体规划的要求，组织编制镇的控制性详细规划，报旗县区人民政府审批。
明示办理依据和办理记录
-/
def check_4bcc27febdad_18 : Rule :=
  ⟨"镇人民政府", .standard, "根据镇总体规划的要求", "组织编制镇的控制性详细规划，报旗县区人民政府审批"⟩
theorem rule_4bcc27febdad_18 (e : Evidence) :
    review check_4bcc27febdad_18 e = .recorded ↔ e.scope check_4bcc27febdad_18.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4bcc27febdad_18 e = .yes ∧ e.record check_4bcc27febdad_18.action = .yes ∧
      e.follows check_4bcc27febdad_18.basis check_4bcc27febdad_18.action = .yes :=
  recorded_iff check_4bcc27febdad_18 e
example : tests check_4bcc27febdad_18 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文节选
第十一条（节选）　市、区人民政府城市绿化主管部门按照国土空间详细规划和城市绿地系统规划，编制城市绿地建设年度计划，并组织实施。
明示办理依据和办理记录
-/
def check_fb6ea4ccd338_11 : Rule :=
  ⟨"市、区人民政府城市绿化主管部门", .standard, "按照国土空间详细规划和城市绿地系统规划", "编制城市绿地建设年度计划，并组织实施"⟩
theorem rule_fb6ea4ccd338_11 (e : Evidence) :
    review check_fb6ea4ccd338_11 e = .recorded ↔ e.scope check_fb6ea4ccd338_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_fb6ea4ccd338_11 e = .yes ∧ e.record check_fb6ea4ccd338_11.action = .yes ∧
      e.follows check_fb6ea4ccd338_11.basis check_fb6ea4ccd338_11.action = .yes :=
  recorded_iff check_fb6ea4ccd338_11 e
example : tests check_fb6ea4ccd338_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《包头市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128737c3b3170
原文节选
第三十三条（节选）　南海子湿地自然保护区的保护按照《包头市南海子湿地自然保护区条例》执行。
明示办理依据和办理记录
-/
def check_3a11f916d54c_33 : Rule :=
  ⟨"南海子湿地自然保护区的保护", .standard, "按照《包头市南海子湿地自然保护区条例》", "执行"⟩
theorem rule_3a11f916d54c_33 (e : Evidence) :
    review check_3a11f916d54c_33 e = .recorded ↔ e.scope check_3a11f916d54c_33.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3a11f916d54c_33 e = .yes ∧ e.record check_3a11f916d54c_33.action = .yes ∧
      e.follows check_3a11f916d54c_33.basis check_3a11f916d54c_33.action = .yes :=
  recorded_iff check_3a11f916d54c_33 e
example : tests check_3a11f916d54c_33 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
