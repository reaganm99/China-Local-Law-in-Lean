import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第十一条（节选）　省和州、县人民政府生态环境、水利、住房城乡建设、林业草原、渔业、文化和旅游等部门，依照各自的职责负责青海湖流域生态环境保护工作。
授权范围和办理记录
-/
def check_4ca40e61779d_11 : Rule :=
  ⟨"省和州、县人民政府生态环境、水利、住房城乡建设、林业草原、渔业、文化和旅游等部门，", .authorization, "依照各自的职责", "负责青海湖流域生态环境保护工作"⟩
theorem rule_4ca40e61779d_11 (e : Evidence) :
    review check_4ca40e61779d_11 e = .recorded ↔ e.scope check_4ca40e61779d_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4ca40e61779d_11 e = .yes ∧ e.record check_4ca40e61779d_11.action = .yes ∧
      e.follows check_4ca40e61779d_11.basis check_4ca40e61779d_11.action = .yes :=
  recorded_iff check_4ca40e61779d_11 e
example : tests check_4ca40e61779d_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第七十一条（节选）　常务委员会根据实际需要设立基层立法联系点，推动基层立法联系点与人大代表联络（活动）室等融合建设，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见和建议，支持基层立法联系点在地方立法中发挥作用。
所据情况和办理记录
-/
def check_e847b4816944_71 : Rule :=
  ⟨"常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，推动基层立法联系点与人大代表联络（活动）室等融合建设，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见和建议，支持基层立法联系点在地方立法中发挥作用"⟩
theorem rule_e847b4816944_71 (e : Evidence) :
    review check_e847b4816944_71 e = .recorded ↔ e.scope check_e847b4816944_71.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e847b4816944_71 e = .yes ∧ e.record check_e847b4816944_71.action = .yes ∧
      e.follows check_e847b4816944_71.basis check_e847b4816944_71.action = .yes :=
  recorded_iff check_e847b4816944_71 e
example : tests check_e847b4816944_71 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第七条（节选）　常务委员会主持省人民代表大会代表的选举，决定代表名额的分配，根据需要，通知有关选举单位补选省人民代表大会代表。
所据情况和办理记录
-/
def check_07c7abefa00e_7 : Rule :=
  ⟨"常务委员会主持省人民代表大会代表的选举，决定代表名额的分配，", .circumstance, "根据需要", "通知有关选举单位补选省人民代表大会代表"⟩
theorem rule_07c7abefa00e_7 (e : Evidence) :
    review check_07c7abefa00e_7 e = .recorded ↔ e.scope check_07c7abefa00e_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_07c7abefa00e_7 e = .yes ∧ e.record check_07c7abefa00e_7.action = .yes ∧
      e.follows check_07c7abefa00e_7.basis check_07c7abefa00e_7.action = .yes :=
  recorded_iff check_07c7abefa00e_7 e
example : tests check_07c7abefa00e_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第十八条（节选）　常务委员会根据工作需要，决定设立办事机构和工作机构。
所据情况和办理记录
-/
def check_07c7abefa00e_18 : Rule :=
  ⟨"常务委员会", .circumstance, "根据工作需要", "决定设立办事机构和工作机构"⟩
theorem rule_07c7abefa00e_18 (e : Evidence) :
    review check_07c7abefa00e_18 e = .recorded ↔ e.scope check_07c7abefa00e_18.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_07c7abefa00e_18 e = .yes ∧ e.record check_07c7abefa00e_18.action = .yes ∧
      e.follows check_07c7abefa00e_18.basis check_07c7abefa00e_18.action = .yes :=
  recorded_iff check_07c7abefa00e_18 e
example : tests check_07c7abefa00e_18 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第三十七条（节选）　常务委员会根据工作需要，组织代表和常务委员会组成人员进行视察、执法检查和调查工作。
所据情况和办理记录
-/
def check_07c7abefa00e_37 : Rule :=
  ⟨"常务委员会", .circumstance, "根据工作需要", "组织代表和常务委员会组成人员进行视察、执法检查和调查工作"⟩
theorem rule_07c7abefa00e_37 (e : Evidence) :
    review check_07c7abefa00e_37 e = .recorded ↔ e.scope check_07c7abefa00e_37.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_07c7abefa00e_37 e = .yes ∧ e.record check_07c7abefa00e_37.action = .yes ∧
      e.follows check_07c7abefa00e_37.basis check_07c7abefa00e_37.action = .yes :=
  recorded_iff check_07c7abefa00e_37 e
example : tests check_07c7abefa00e_37 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第十二条（节选）　常务委员会举行会议的时候，召开全体会议和分组会议，根据需要召开联组会议。
所据情况和办理记录
-/
def check_e2000a668a9f_12 : Rule :=
  ⟨"常务委员会举行会议的时候，召开全体会议和分组会议，", .circumstance, "根据需要", "召开联组会议"⟩
theorem rule_e2000a668a9f_12 (e : Evidence) :
    review check_e2000a668a9f_12 e = .recorded ↔ e.scope check_e2000a668a9f_12.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e2000a668a9f_12 e = .yes ∧ e.record check_e2000a668a9f_12.action = .yes ∧
      e.follows check_e2000a668a9f_12.basis check_e2000a668a9f_12.action = .yes :=
  recorded_iff check_e2000a668a9f_12 e
example : tests check_e2000a668a9f_12 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第十八条（节选）　大会秘书处由秘书长和副秘书长若干人组成，根据需要设立若干工作机构。
所据情况和办理记录
-/
def check_b84ce2eb02a2_18 : Rule :=
  ⟨"大会秘书处由秘书长和副秘书长若干人组成，", .circumstance, "根据需要", "设立若干工作机构"⟩
theorem rule_b84ce2eb02a2_18 (e : Evidence) :
    review check_b84ce2eb02a2_18 e = .recorded ↔ e.scope check_b84ce2eb02a2_18.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b84ce2eb02a2_18 e = .yes ∧ e.record check_b84ce2eb02a2_18.action = .yes ∧
      e.follows check_b84ce2eb02a2_18.basis check_b84ce2eb02a2_18.action = .yes :=
  recorded_iff check_b84ce2eb02a2_18 e
example : tests check_b84ce2eb02a2_18 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第三十三条（节选）　地方性法规案的提出、审议，按照《青海省人民代表大会及其常务委员会立法条例》执行。
明示办理依据和办理记录
-/
def check_b84ce2eb02a2_33 : Rule :=
  ⟨"地方性法规案的提出、审议，", .standard, "按照《青海省人民代表大会及其常务委员会立法条例》", "执行"⟩
theorem rule_b84ce2eb02a2_33 (e : Evidence) :
    review check_b84ce2eb02a2_33 e = .recorded ↔ e.scope check_b84ce2eb02a2_33.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b84ce2eb02a2_33 e = .yes ∧ e.record check_b84ce2eb02a2_33.action = .yes ∧
      e.follows check_b84ce2eb02a2_33.basis check_b84ce2eb02a2_33.action = .yes :=
  recorded_iff check_b84ce2eb02a2_33 e
example : tests check_b84ce2eb02a2_33 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《青海省人民政府向省人大常委会报告国有资产管理情况的实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df814f744295
原文节选
第二十二条（节选）　省人大常委会要健全组织制度和工作制度，加强队伍能力建设，依照法定程序组织好相关工作。
明示办理依据和办理记录
-/
def check_cf03917619ca_22 : Rule :=
  ⟨"省人大常委会要健全组织制度和工作制度，加强队伍能力建设，", .standard, "依照法定程序", "组织好相关工作"⟩
theorem rule_cf03917619ca_22 (e : Evidence) :
    review check_cf03917619ca_22 e = .recorded ↔ e.scope check_cf03917619ca_22.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_cf03917619ca_22 e = .yes ∧ e.record check_cf03917619ca_22.action = .yes ∧
      e.follows check_cf03917619ca_22.basis check_cf03917619ca_22.action = .yes :=
  recorded_iff check_cf03917619ca_22 e
example : tests check_cf03917619ca_22 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《青海省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863e6a922e3
原文节选
第九条（节选）　省农业机械管理部门根据农业机械使用者的投诉和农牧业生产的实际需要，组织对涉及人身安全、农产品质量安全和环境保护的农业机械产品，进行适用性、安全性、可靠性和售后服务状况调查，并公布调查结果。
所据情况和办理记录
-/
def check_1da674b2f354_9 : Rule :=
  ⟨"省农业机械管理部门", .circumstance, "根据农业机械使用者的投诉和农牧业生产的实际需要", "组织对涉及人身安全、农产品质量安全和环境保护的农业机械产品，进行适用性、安全性、可靠性和售后服务状况调查，并公布调查结果"⟩
theorem rule_1da674b2f354_9 (e : Evidence) :
    review check_1da674b2f354_9 e = .recorded ↔ e.scope check_1da674b2f354_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1da674b2f354_9 e = .yes ∧ e.record check_1da674b2f354_9.action = .yes ∧
      e.follows check_1da674b2f354_9.basis check_1da674b2f354_9.action = .yes :=
  recorded_iff check_1da674b2f354_9 e
example : tests check_1da674b2f354_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《青海省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863e6a922e3
原文节选
第十三条（节选）　省农业机械管理部门会同财政、经济、发展改革和科技等部门，根据国家规定和推进农业机械化的实际需要，确定、公布并定期调整省人民政府支持推广的先进适用的农业机械产品目录。
所据情况和办理记录
-/
def check_1da674b2f354_13 : Rule :=
  ⟨"省农业机械管理部门会同财政、经济、发展改革和科技等部门，", .circumstance, "根据国家规定和推进农业机械化的实际需要", "确定、公布并定期调整省人民政府支持推广的先进适用的农业机械产品目录"⟩
theorem rule_1da674b2f354_13 (e : Evidence) :
    review check_1da674b2f354_13 e = .recorded ↔ e.scope check_1da674b2f354_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1da674b2f354_13 e = .yes ∧ e.record check_1da674b2f354_13.action = .yes ∧
      e.follows check_1da674b2f354_13.basis check_1da674b2f354_13.action = .yes :=
  recorded_iff check_1da674b2f354_13 e
example : tests check_1da674b2f354_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《青海省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741063653960fa
原文节选
第二条（节选）　对国家机关、事业单位、社会团体和职业介绍机构、职业技能培训机构、职业技能考核鉴定机构进行劳动保障监察，依照本条例执行。
明示办理依据和办理记录
-/
def check_8f6298c8bfef_2 : Rule :=
  ⟨"对国家机关、事业单位、社会团体和职业介绍机构、职业技能培训机构、职业技能考核鉴定机构进行劳动保障监察，", .standard, "依照本条例", "执行"⟩
theorem rule_8f6298c8bfef_2 (e : Evidence) :
    review check_8f6298c8bfef_2 e = .recorded ↔ e.scope check_8f6298c8bfef_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8f6298c8bfef_2 e = .yes ∧ e.record check_8f6298c8bfef_2.action = .yes ∧
      e.follows check_8f6298c8bfef_2.basis check_8f6298c8bfef_2.action = .yes :=
  recorded_iff check_8f6298c8bfef_2 e
example : tests check_8f6298c8bfef_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文节选
第五条（节选）　县级以上人民代表大会专门委员会、常务委员会工作机构（以下称相关专工委）依据各自职责，负责对有关规范性文件开展同步审查等工作。
授权范围和办理记录
-/
def check_b29b9a103b77_5 : Rule :=
  ⟨"县级以上人民代表大会专门委员会、常务委员会工作机构（以下称相关专工委）", .authorization, "依据各自职责", "负责对有关规范性文件开展同步审查等工作"⟩
theorem rule_b29b9a103b77_5 (e : Evidence) :
    review check_b29b9a103b77_5 e = .recorded ↔ e.scope check_b29b9a103b77_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b29b9a103b77_5 e = .yes ∧ e.record check_b29b9a103b77_5.action = .yes ∧
      e.follows check_b29b9a103b77_5.basis check_b29b9a103b77_5.action = .yes :=
  recorded_iff check_b29b9a103b77_5 e
example : tests check_b29b9a103b77_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《青海省地方病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ecf344f29
原文节选
第四条（节选）　乡级人民政府根据上级人民政府及卫生行政管理部门的安排，开展地方病防治工作。
明示办理依据和办理记录
-/
def check_1a5f89e11c3b_4 : Rule :=
  ⟨"乡级人民政府", .standard, "根据上级人民政府及卫生行政管理部门的安排", "开展地方病防治工作"⟩
theorem rule_1a5f89e11c3b_4 (e : Evidence) :
    review check_1a5f89e11c3b_4 e = .recorded ↔ e.scope check_1a5f89e11c3b_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1a5f89e11c3b_4 e = .yes ∧ e.record check_1a5f89e11c3b_4.action = .yes ∧
      e.follows check_1a5f89e11c3b_4.basis check_1a5f89e11c3b_4.action = .yes :=
  recorded_iff check_1a5f89e11c3b_4 e
example : tests check_1a5f89e11c3b_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《青海省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104a82a65fbf
原文节选
第八条（节选）　产品质量监督检查以监督抽查为主，根据需要进行专项检查、定期检查、跟踪检查和日常检查。
所据情况和办理记录
-/
def check_21f017c20b8f_8 : Rule :=
  ⟨"产品质量监督检查以监督抽查为主，", .circumstance, "根据需要", "进行专项检查、定期检查、跟踪检查和日常检查"⟩
theorem rule_21f017c20b8f_8 (e : Evidence) :
    review check_21f017c20b8f_8 e = .recorded ↔ e.scope check_21f017c20b8f_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_21f017c20b8f_8 e = .yes ∧ e.record check_21f017c20b8f_8.action = .yes ∧
      e.follows check_21f017c20b8f_8.basis check_21f017c20b8f_8.action = .yes :=
  recorded_iff check_21f017c20b8f_8 e
example : tests check_21f017c20b8f_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第三十九条（节选）　代表依法执行代表职务，根据需要给予往返的旅费和必要的物质上的便利或者补贴。
所据情况和办理记录
-/
def check_934efe060df5_39 : Rule :=
  ⟨"代表依法执行代表职务，", .circumstance, "根据需要", "给予往返的旅费和必要的物质上的便利或者补贴"⟩
theorem rule_934efe060df5_39 (e : Evidence) :
    review check_934efe060df5_39 e = .recorded ↔ e.scope check_934efe060df5_39.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_934efe060df5_39 e = .yes ∧ e.record check_934efe060df5_39.action = .yes ∧
      e.follows check_934efe060df5_39.basis check_934efe060df5_39.action = .yes :=
  recorded_iff check_934efe060df5_39 e
example : tests check_934efe060df5_39 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第四条（节选）　县级以上人民政府有关部门按照职责分工，负责与本部门有关的测绘工作。
授权范围和办理记录
-/
def check_21a7bf31c675_4 : Rule :=
  ⟨"县级以上人民政府有关部门", .authorization, "按照职责分工", "负责与本部门有关的测绘工作"⟩
theorem rule_21a7bf31c675_4 (e : Evidence) :
    review check_21a7bf31c675_4 e = .recorded ↔ e.scope check_21a7bf31c675_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_21a7bf31c675_4 e = .yes ∧ e.record check_21a7bf31c675_4.action = .yes ∧
      e.follows check_21a7bf31c675_4.basis check_21a7bf31c675_4.action = .yes :=
  recorded_iff check_21a7bf31c675_4 e
example : tests check_21a7bf31c675_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文节选
第二十一条（节选）　招标代理机构接受委托，按照委托合同的要求依法组织建设工程招标发包活动。
明示办理依据和办理记录
-/
def check_37664d9b87a1_21 : Rule :=
  ⟨"招标代理机构接受委托，", .standard, "按照委托合同的要求", "依法组织建设工程招标发包活动"⟩
theorem rule_37664d9b87a1_21 (e : Evidence) :
    review check_37664d9b87a1_21 e = .recorded ↔ e.scope check_37664d9b87a1_21.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_37664d9b87a1_21 e = .yes ∧ e.record check_37664d9b87a1_21.action = .yes ∧
      e.follows check_37664d9b87a1_21.basis check_37664d9b87a1_21.action = .yes :=
  recorded_iff check_37664d9b87a1_21 e
example : tests check_37664d9b87a1_21 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《青海省清洁能源产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963d5b9ddc3f8c
原文节选
第十条（节选）　市（州）、县级人民政府根据本地实际，编制本行政区域清洁能源产业发展相关规划。
所据情况和办理记录
-/
def check_949359fca10f_10 : Rule :=
  ⟨"市（州）、县级人民政府", .circumstance, "根据本地实际", "编制本行政区域清洁能源产业发展相关规划"⟩
theorem rule_949359fca10f_10 (e : Evidence) :
    review check_949359fca10f_10 e = .recorded ↔ e.scope check_949359fca10f_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_949359fca10f_10 e = .yes ∧ e.record check_949359fca10f_10.action = .yes ∧
      e.follows check_949359fca10f_10.basis check_949359fca10f_10.action = .yes :=
  recorded_iff check_949359fca10f_10 e
example : tests check_949359fca10f_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第十八条（节选）　县级以上人民政府生态环境主管部门和其他负有生态环境保护监督管理职责的部门根据污染防治和生态环境保护需要，建立健全长江、黄河、澜沧江和青海湖流域、柴达木、祁连山等区域协作机制，推行环境污染联防联控。
所据情况和办理记录
-/
def check_d11045ed66cf_18 : Rule :=
  ⟨"县级以上人民政府生态环境主管部门和其他负有生态环境保护监督管理职责的部门", .circumstance, "根据污染防治和生态环境保护需要", "建立健全长江、黄河、澜沧江和青海湖流域、柴达木、祁连山等区域协作机制，推行环境污染联防联控"⟩
theorem rule_d11045ed66cf_18 (e : Evidence) :
    review check_d11045ed66cf_18 e = .recorded ↔ e.scope check_d11045ed66cf_18.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d11045ed66cf_18 e = .yes ∧ e.record check_d11045ed66cf_18.action = .yes ∧
      e.follows check_d11045ed66cf_18.basis check_d11045ed66cf_18.action = .yes :=
  recorded_iff check_d11045ed66cf_18 e
example : tests check_d11045ed66cf_18 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第十六条（节选）　根据群众意愿和当地实际情况，实行农牧户或者联合承包、租赁、拍卖使用权或者股份合作等方式。
所据情况和办理记录
-/
def check_485e4db4bdc5_16 : Rule :=
  ⟨"", .circumstance, "根据群众意愿和当地实际情况", "实行农牧户或者联合承包、租赁、拍卖使用权或者股份合作等方式"⟩
theorem rule_485e4db4bdc5_16 (e : Evidence) :
    review check_485e4db4bdc5_16 e = .recorded ↔ e.scope check_485e4db4bdc5_16.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_485e4db4bdc5_16 e = .yes ∧ e.record check_485e4db4bdc5_16.action = .yes ∧
      e.follows check_485e4db4bdc5_16.basis check_485e4db4bdc5_16.action = .yes :=
  recorded_iff check_485e4db4bdc5_16 e
example : tests check_485e4db4bdc5_16 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第二十七条（节选）　县级人民政府根据实际需要，划定绿化管护责任区，实行管护责任制，巩固绿化成果。
所据情况和办理记录
-/
def check_485e4db4bdc5_27 : Rule :=
  ⟨"县级人民政府", .circumstance, "根据实际需要", "划定绿化管护责任区，实行管护责任制，巩固绿化成果"⟩
theorem rule_485e4db4bdc5_27 (e : Evidence) :
    review check_485e4db4bdc5_27 e = .recorded ↔ e.scope check_485e4db4bdc5_27.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_485e4db4bdc5_27 e = .yes ∧ e.record check_485e4db4bdc5_27.action = .yes ∧
      e.follows check_485e4db4bdc5_27.basis check_485e4db4bdc5_27.action = .yes :=
  recorded_iff check_485e4db4bdc5_27 e
example : tests check_485e4db4bdc5_27 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《青海省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f100545d21ea
原文节选
第十七条（节选）　负有扶养义务的组织或者个人按照遗赠扶养协议履行约定的义务，享有受遗赠的权利。
明示办理依据和办理记录
-/
def check_c62b7ada4f1a_17 : Rule :=
  ⟨"负有扶养义务的组织或者个人", .standard, "按照遗赠扶养协议", "履行约定的义务，享有受遗赠的权利"⟩
theorem rule_c62b7ada4f1a_17 (e : Evidence) :
    review check_c62b7ada4f1a_17 e = .recorded ↔ e.scope check_c62b7ada4f1a_17.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c62b7ada4f1a_17 e = .yes ∧ e.record check_c62b7ada4f1a_17.action = .yes ∧
      e.follows check_c62b7ada4f1a_17.basis check_c62b7ada4f1a_17.action = .yes :=
  recorded_iff check_c62b7ada4f1a_17 e
example : tests check_c62b7ada4f1a_17 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文节选
第八条（节选）　文学艺术界联合会、科学技术协会和有关行业协会、学会等组织按照各自章程，配合相关部门做好非物质文化遗产保护、保存工作。
明示办理依据和办理记录
-/
def check_5c83bb455641_8 : Rule :=
  ⟨"文学艺术界联合会、科学技术协会和有关行业协会、学会等组织", .standard, "按照各自章程", "配合相关部门做好非物质文化遗产保护、保存工作"⟩
theorem rule_5c83bb455641_8 (e : Evidence) :
    review check_5c83bb455641_8 e = .recorded ↔ e.scope check_5c83bb455641_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5c83bb455641_8 e = .yes ∧ e.record check_5c83bb455641_8.action = .yes ∧
      e.follows check_5c83bb455641_8.basis check_5c83bb455641_8.action = .yes :=
  recorded_iff check_5c83bb455641_8 e
example : tests check_5c83bb455641_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文节选
第二十四条（节选）　县级以上人民政府文化和旅游主管部门根据专家评审委员会评审意见和公示结果，拟订本级代表性项目名录，报本级人民政府批准、公布，并报上一级人民政府文化和旅游主管部门备案。
所据情况和办理记录
-/
def check_5c83bb455641_24 : Rule :=
  ⟨"县级以上人民政府文化和旅游主管部门", .circumstance, "根据专家评审委员会评审意见和公示结果", "拟订本级代表性项目名录，报本级人民政府批准、公布，并报上一级人民政府文化和旅游主管部门备案"⟩
theorem rule_5c83bb455641_24 (e : Evidence) :
    review check_5c83bb455641_24 e = .recorded ↔ e.scope check_5c83bb455641_24.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5c83bb455641_24 e = .yes ∧ e.record check_5c83bb455641_24.action = .yes ∧
      e.follows check_5c83bb455641_24.basis check_5c83bb455641_24.action = .yes :=
  recorded_iff check_5c83bb455641_24 e
example : tests check_5c83bb455641_24 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
