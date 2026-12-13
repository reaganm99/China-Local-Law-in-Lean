import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《云南省云龙水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13804417b2689
原文节选
第六条（节选）　一级保护区水体水质，按照国家《地表水环境质量标准》Ⅱ类水标准和国家《生活饮用水卫生标准》生活饮用水水源的水质要求进行保护。
明示办理依据和办理记录
-/
def check_59a511bca632_6 : Rule :=
  ⟨"一级保护区水体水质，", .standard, "按照国家《地表水环境质量标准》Ⅱ类水标准和国家《生活饮用水卫生标准》生活饮用水水源的水质要求", "进行保护"⟩
theorem rule_59a511bca632_6 (e : Evidence) :
    review check_59a511bca632_6 e = .recorded ↔ e.scope check_59a511bca632_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_59a511bca632_6 e = .yes ∧ e.record check_59a511bca632_6.action = .yes ∧
      e.follows check_59a511bca632_6.basis check_59a511bca632_6.action = .yes :=
  recorded_iff check_59a511bca632_6 e
example : tests check_59a511bca632_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省人才资源开发促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cba59d0bf6
原文节选
第十八条（节选）　引进人才从事专业技术工作及投资（包括技术入股）、兴办实业的，按照有关政策享受相关优惠待遇。
明示办理依据和办理记录
-/
def check_f96a3e24ac96_18 : Rule :=
  ⟨"引进人才从事专业技术工作及投资（包括技术入股）、兴办实业的，", .standard, "按照有关政策", "享受相关优惠待遇"⟩
theorem rule_f96a3e24ac96_18 (e : Evidence) :
    review check_f96a3e24ac96_18 e = .recorded ↔ e.scope check_f96a3e24ac96_18.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f96a3e24ac96_18 e = .yes ∧ e.record check_f96a3e24ac96_18.action = .yes ∧
      e.follows check_f96a3e24ac96_18.basis check_f96a3e24ac96_18.action = .yes :=
  recorded_iff check_f96a3e24ac96_18 e
example : tests check_f96a3e24ac96_18 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第二条（节选）　规范性文件的备案审查按照《云南省各级人民代表大会常务委员会规范性文件备案审查条例》执行。
明示办理依据和办理记录
-/
def check_97c3cc85b930_2 : Rule :=
  ⟨"规范性文件的备案审查", .standard, "按照《云南省各级人民代表大会常务委员会规范性文件备案审查条例》", "执行"⟩
theorem rule_97c3cc85b930_2 (e : Evidence) :
    review check_97c3cc85b930_2 e = .recorded ↔ e.scope check_97c3cc85b930_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_97c3cc85b930_2 e = .yes ∧ e.record check_97c3cc85b930_2.action = .yes ∧
      e.follows check_97c3cc85b930_2.basis check_97c3cc85b930_2.action = .yes :=
  recorded_iff check_97c3cc85b930_2 e
example : tests check_97c3cc85b930_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第十条（节选）　省人民代表大会及其常务委员会依照宪法、法律规定的权限制定地方性法规。
授权范围和办理记录
-/
def check_97c3cc85b930_10 : Rule :=
  ⟨"省人民代表大会及其常务委员会", .authorization, "依照宪法、法律规定的权限", "制定地方性法规"⟩
theorem rule_97c3cc85b930_10 (e : Evidence) :
    review check_97c3cc85b930_10 e = .recorded ↔ e.scope check_97c3cc85b930_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_97c3cc85b930_10 e = .yes ∧ e.record check_97c3cc85b930_10.action = .yes ∧
      e.follows check_97c3cc85b930_10.basis check_97c3cc85b930_10.action = .yes :=
  recorded_iff check_97c3cc85b930_10 e
example : tests check_97c3cc85b930_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第六十六条（节选）　常务委员会根据维护法制统一的原则和改革发展的需要组织开展有关法规的清理。
所据情况和办理记录
-/
def check_97c3cc85b930_66 : Rule :=
  ⟨"常务委员会", .circumstance, "根据维护法制统一的原则和改革发展的需要", "组织开展有关法规的清理"⟩
theorem rule_97c3cc85b930_66 (e : Evidence) :
    review check_97c3cc85b930_66 e = .recorded ↔ e.scope check_97c3cc85b930_66.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_97c3cc85b930_66 e = .yes ∧ e.record check_97c3cc85b930_66.action = .yes ∧
      e.follows check_97c3cc85b930_66.basis check_97c3cc85b930_66.action = .yes :=
  recorded_iff check_97c3cc85b930_66 e
example : tests check_97c3cc85b930_66 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省人民代表大会常务委员会经济工作监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d230c6119b
原文节选
第三条（节选）　省人大及其常委会有关专门委员会、工作委员会根据省人大常委会或者主任会议的决定，对省人民政府及其有关部门经济工作进行监督。
明示办理依据和办理记录
-/
def check_45e8c844b237_3 : Rule :=
  ⟨"省人大及其常委会有关专门委员会、工作委员会", .standard, "根据省人大常委会或者主任会议的决定", "对省人民政府及其有关部门经济工作进行监督"⟩
theorem rule_45e8c844b237_3 (e : Evidence) :
    review check_45e8c844b237_3 e = .recorded ↔ e.scope check_45e8c844b237_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_45e8c844b237_3 e = .yes ∧ e.record check_45e8c844b237_3.action = .yes ∧
      e.follows check_45e8c844b237_3.basis check_45e8c844b237_3.action = .yes :=
  recorded_iff check_45e8c844b237_3 e
example : tests check_45e8c844b237_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第十二条（节选）　常务委员会举行会议时，召开全体会议和分组会议，根据需要召开联组会议。
所据情况和办理记录
-/
def check_3160e2171dd0_12 : Rule :=
  ⟨"常务委员会举行会议时，召开全体会议和分组会议，", .circumstance, "根据需要", "召开联组会议"⟩
theorem rule_3160e2171dd0_12 (e : Evidence) :
    review check_3160e2171dd0_12 e = .recorded ↔ e.scope check_3160e2171dd0_12.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3160e2171dd0_12 e = .yes ∧ e.record check_3160e2171dd0_12.action = .yes ∧
      e.follows check_3160e2171dd0_12.basis check_3160e2171dd0_12.action = .yes :=
  recorded_iff check_3160e2171dd0_12 e
example : tests check_3160e2171dd0_12 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b882a384700a
原文节选
第三十条（节选）　省人民政府根据本条例制定实施办法。
明示办理依据和办理记录
-/
def check_b22d08aeb300_30 : Rule :=
  ⟨"省人民政府", .standard, "根据本条例", "制定实施办法"⟩
theorem rule_b22d08aeb300_30 (e : Evidence) :
    review check_b22d08aeb300_30 e = .recorded ↔ e.scope check_b22d08aeb300_30.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b22d08aeb300_30 e = .yes ∧ e.record check_b22d08aeb300_30.action = .yes ∧
      e.follows check_b22d08aeb300_30.basis check_b22d08aeb300_30.action = .yes :=
  recorded_iff check_b22d08aeb300_30 e
example : tests check_b22d08aeb300_30 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162d442a33155
原文节选
第三十一条（节选）　科技成果完成单位未规定、也未与科技人员约定奖励、报酬方式和数额的，按照《中华人民共和国促进科技成果转化法》的规定执行。
明示办理依据和办理记录
-/
def check_063ba18f75c9_31 : Rule :=
  ⟨"科技成果完成单位未规定、也未与科技人员约定奖励、报酬方式和数额的，", .standard, "按照《中华人民共和国促进科技成果转化法》的规定", "执行"⟩
theorem rule_063ba18f75c9_31 (e : Evidence) :
    review check_063ba18f75c9_31 e = .recorded ↔ e.scope check_063ba18f75c9_31.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_063ba18f75c9_31 e = .yes ∧ e.record check_063ba18f75c9_31.action = .yes ∧
      e.follows check_063ba18f75c9_31.basis check_063ba18f75c9_31.action = .yes :=
  recorded_iff check_063ba18f75c9_31 e
example : tests check_063ba18f75c9_31 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第六十四条（节选）　补选的代表候选人名单经过选民讨论、协商，分别由县级人大常委会主任会议、乡级人大主席团根据较多数选民的意见，确定正式代表候选人名单。
所据情况和办理记录
-/
def check_dbd3652ddcc7_64 : Rule :=
  ⟨"补选的代表候选人名单经过选民讨论、协商，分别由县级人大常委会主任会议、乡级人大主席团", .circumstance, "根据较多数选民的意见", "确定正式代表候选人名单"⟩
theorem rule_dbd3652ddcc7_64 (e : Evidence) :
    review check_dbd3652ddcc7_64 e = .recorded ↔ e.scope check_dbd3652ddcc7_64.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_dbd3652ddcc7_64 e = .yes ∧ e.record check_dbd3652ddcc7_64.action = .yes ∧
      e.follows check_dbd3652ddcc7_64.basis check_dbd3652ddcc7_64.action = .yes :=
  recorded_iff check_dbd3652ddcc7_64 e
example : tests check_dbd3652ddcc7_64 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第六十五条（节选）　补选县乡两级人大代表的日期、主持补选工作的负责人员，分别由县级人大常委会主任会议、乡级人大主席团根据具体情况确定。
所据情况和办理记录
-/
def check_dbd3652ddcc7_65 : Rule :=
  ⟨"补选县乡两级人大代表的日期、主持补选工作的负责人员，分别由县级人大常委会主任会议、乡级人大主席团", .circumstance, "根据具体情况", "确定"⟩
theorem rule_dbd3652ddcc7_65 (e : Evidence) :
    review check_dbd3652ddcc7_65 e = .recorded ↔ e.scope check_dbd3652ddcc7_65.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_dbd3652ddcc7_65 e = .yes ∧ e.record check_dbd3652ddcc7_65.action = .yes ∧
      e.follows check_dbd3652ddcc7_65.basis check_dbd3652ddcc7_65.action = .yes :=
  recorded_iff check_dbd3652ddcc7_65 e
example : tests check_dbd3652ddcc7_65 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第五条（节选）　县级以上人民代表大会常务委员会坚持有件必备、有备必审、有错必纠，依照法定权限和程序开展规范性文件备案审查工作。
明示办理依据和办理记录
-/
def check_82e591382a37_5 : Rule :=
  ⟨"县级以上人民代表大会常务委员会坚持有件必备、有备必审、有错必纠，", .standard, "依照法定权限和程序", "开展规范性文件备案审查工作"⟩
theorem rule_82e591382a37_5 (e : Evidence) :
    review check_82e591382a37_5 e = .recorded ↔ e.scope check_82e591382a37_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_82e591382a37_5 e = .yes ∧ e.record check_82e591382a37_5.action = .yes ∧
      e.follows check_82e591382a37_5.basis check_82e591382a37_5.action = .yes :=
  recorded_iff check_82e591382a37_5 e
example : tests check_82e591382a37_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第六条（节选）　县级以上人民代表大会专门委员会、常务委员会其他工作机构（以下称相关专工委）依据各自职责，负责有关规范性文件的同步审查等工作。
授权范围和办理记录
-/
def check_82e591382a37_6 : Rule :=
  ⟨"县级以上人民代表大会专门委员会、常务委员会其他工作机构（以下称相关专工委）", .authorization, "依据各自职责", "负责有关规范性文件的同步审查等工作"⟩
theorem rule_82e591382a37_6 (e : Evidence) :
    review check_82e591382a37_6 e = .recorded ↔ e.scope check_82e591382a37_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_82e591382a37_6 e = .yes ∧ e.record check_82e591382a37_6.action = .yes ∧
      e.follows check_82e591382a37_6.basis check_82e591382a37_6.action = .yes :=
  recorded_iff check_82e591382a37_6 e
example : tests check_82e591382a37_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文节选
第十条（节选）　跨州（市）域城镇体系规划（包括城市群规划）由省人民政府城乡规划主管部门根据省人民政府的决定和省域城镇体系规划具体负责编制，报省人民政府审批。
明示办理依据和办理记录
-/
def check_bba0e05a6b9b_10 : Rule :=
  ⟨"跨州（市）域城镇体系规划（包括城市群规划）由省人民政府城乡规划主管部门", .standard, "根据省人民政府的决定和省域城镇体系规划", "具体负责编制，报省人民政府审批"⟩
theorem rule_bba0e05a6b9b_10 (e : Evidence) :
    review check_bba0e05a6b9b_10 e = .recorded ↔ e.scope check_bba0e05a6b9b_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_bba0e05a6b9b_10 e = .yes ∧ e.record check_bba0e05a6b9b_10.action = .yes ∧
      e.follows check_bba0e05a6b9b_10.basis check_bba0e05a6b9b_10.action = .yes :=
  recorded_iff check_bba0e05a6b9b_10 e
example : tests check_bba0e05a6b9b_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第四条（节选）　省、州（市）人民政府根据本行政区域内大气环境质量制定大气污染防治规划，明确重点任务，采取有效措施，控制或者逐步削减大气污染物的排放量，使大气环境质量达到规定标准并逐步改善。
明示办理依据和办理记录
-/
def check_7174976d2d29_4 : Rule :=
  ⟨"省、州（市）人民政府", .standard, "根据本行政区域内大气环境质量制定大气污染防治规划", "明确重点任务，采取有效措施，控制或者逐步削减大气污染物的排放量，使大气环境质量达到规定标准并逐步改善"⟩
theorem rule_7174976d2d29_4 (e : Evidence) :
    review check_7174976d2d29_4 e = .recorded ↔ e.scope check_7174976d2d29_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7174976d2d29_4 e = .yes ∧ e.record check_7174976d2d29_4.action = .yes ∧
      e.follows check_7174976d2d29_4.basis check_7174976d2d29_4.action = .yes :=
  recorded_iff check_7174976d2d29_4 e
example : tests check_7174976d2d29_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第二十九条（节选）　县级以上的各级人民代表大会代表根据本级人民代表大会或者本级人民代表大会常务委员会的决定，参加关于特定问题的调查委员会。
明示办理依据和办理记录
-/
def check_45c62a798ac7_29 : Rule :=
  ⟨"县级以上的各级人民代表大会代表", .standard, "根据本级人民代表大会或者本级人民代表大会常务委员会的决定", "参加关于特定问题的调查委员会"⟩
theorem rule_45c62a798ac7_29 (e : Evidence) :
    review check_45c62a798ac7_29 e = .recorded ↔ e.scope check_45c62a798ac7_29.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_45c62a798ac7_29 e = .yes ∧ e.record check_45c62a798ac7_29.action = .yes ∧
      e.follows check_45c62a798ac7_29.basis check_45c62a798ac7_29.action = .yes :=
  recorded_iff check_45c62a798ac7_29 e
example : tests check_45c62a798ac7_29 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第四十条（节选）　代表在本级人民代表大会会议期间和闭会期间，对各方面工作提出的建议、批评和意见，依照《云南省县级以上地方各级人民代表大会代表建议、批评和意见处理办法》处理。
明示办理依据和办理记录
-/
def check_45c62a798ac7_40 : Rule :=
  ⟨"代表在本级人民代表大会会议期间和闭会期间，对各方面工作提出的建议、批评和意见，", .standard, "依照《云南省县级以上地方各级人民代表大会代表建议、批评和意见处理办法》", "处理"⟩
theorem rule_45c62a798ac7_40 (e : Evidence) :
    review check_45c62a798ac7_40 e = .recorded ↔ e.scope check_45c62a798ac7_40.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_45c62a798ac7_40 e = .yes ∧ e.record check_45c62a798ac7_40.action = .yes ∧
      e.follows check_45c62a798ac7_40.basis check_45c62a798ac7_40.action = .yes :=
  recorded_iff check_45c62a798ac7_40 e
example : tests check_45c62a798ac7_40 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fb45a030d0
原文节选
第四条（节选）　县级以上人民政府农业、林业、水利等行政部门（以下统称农业技术推广行政部门）按照各自职责，负责本行政区域内的农业技术推广工作。
授权范围和办理记录
-/
def check_793b1d32662b_4 : Rule :=
  ⟨"县级以上人民政府农业、林业、水利等行政部门（以下统称农业技术推广行政部门）", .authorization, "按照各自职责", "负责本行政区域内的农业技术推广工作"⟩
theorem rule_793b1d32662b_4 (e : Evidence) :
    review check_793b1d32662b_4 e = .recorded ↔ e.scope check_793b1d32662b_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_793b1d32662b_4 e = .yes ∧ e.record check_793b1d32662b_4.action = .yes ∧
      e.follows check_793b1d32662b_4.basis check_793b1d32662b_4.action = .yes :=
  recorded_iff check_793b1d32662b_4 e
example : tests check_793b1d32662b_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第四十三条（节选）　常务委员会开展规范性文件备案审查工作，根据监督法、全国人民代表大会常务委员会的有关决定和《云南省各级人民代表大会常务委员会规范性文件备案审查条例》等法律、法规的规定执行。
明示办理依据和办理记录
-/
def check_3bc990566fe4_43 : Rule :=
  ⟨"常务委员会开展规范性文件备案审查工作，", .standard, "根据监督法、全国人民代表大会常务委员会的有关决定和《云南省各级人民代表大会常务委员会规范性文件备案审查条例》等法律、法规的规定", "执行"⟩
theorem rule_3bc990566fe4_43 (e : Evidence) :
    review check_3bc990566fe4_43 e = .recorded ↔ e.scope check_3bc990566fe4_43.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3bc990566fe4_43 e = .yes ∧ e.record check_3bc990566fe4_43.action = .yes ∧
      e.follows check_3bc990566fe4_43.basis check_3bc990566fe4_43.action = .yes :=
  recorded_iff check_3bc990566fe4_43 e
example : tests check_3bc990566fe4_43 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第十三条（节选）　机关、团体、企业事业单位以及其他组织和乡（镇）人民政府、街道办事处，根据县级人民政府的安排和要求，办理本单位、本辖区的征兵工作。
明示办理依据和办理记录
-/
def check_4cf538d97d2c_13 : Rule :=
  ⟨"机关、团体、企业事业单位以及其他组织和乡（镇）人民政府、街道办事处，", .standard, "根据县级人民政府的安排和要求", "办理本单位、本辖区的征兵工作"⟩
theorem rule_4cf538d97d2c_13 (e : Evidence) :
    review check_4cf538d97d2c_13 e = .recorded ↔ e.scope check_4cf538d97d2c_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4cf538d97d2c_13 e = .yes ∧ e.record check_4cf538d97d2c_13.action = .yes ∧
      e.follows check_4cf538d97d2c_13.basis check_4cf538d97d2c_13.action = .yes :=
  recorded_iff check_4cf538d97d2c_13 e
example : tests check_4cf538d97d2c_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省昭通渔洞水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13454a8ba7f22
原文节选
第六条（节选）　水库水质按照国家《地表水环境质量标准》的Ⅱ类标准和国家《生活饮用水卫生标准》的生活饮用水源卫生标准执行。
明示办理依据和办理记录
-/
def check_bd7f344690f6_6 : Rule :=
  ⟨"水库水质", .standard, "按照国家《地表水环境质量标准》的Ⅱ类标准和国家《生活饮用水卫生标准》的生活饮用水源卫生标准", "执行"⟩
theorem rule_bd7f344690f6_6 (e : Evidence) :
    review check_bd7f344690f6_6 e = .recorded ↔ e.scope check_bd7f344690f6_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_bd7f344690f6_6 e = .yes ∧ e.record check_bd7f344690f6_6.action = .yes ∧
      e.follows check_bd7f344690f6_6.basis check_bd7f344690f6_6.action = .yes :=
  recorded_iff check_bd7f344690f6_6 e
example : tests check_bd7f344690f6_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文节选
第十一条（节选）　省、州（市）、县（市、区）人民代表大会及其常务委员会、人民法院、人民检察院分别按照《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国人民法院组织法》、《中华人民共和国人民检察院组织法》及其他有关法律、法规的规定设立机构。
明示办理依据和办理记录
-/
def check_9e3bf129cc3b_11 : Rule :=
  ⟨"省、州（市）、县（市、区）人民代表大会及其常务委员会、人民法院、人民检察院分别", .standard, "按照《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国人民法院组织法》、《中华人民共和国人民检察院组织法》及其他有关法律、法规的规定", "设立机构"⟩
theorem rule_9e3bf129cc3b_11 (e : Evidence) :
    review check_9e3bf129cc3b_11 e = .recorded ↔ e.scope check_9e3bf129cc3b_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9e3bf129cc3b_11 e = .yes ∧ e.record check_9e3bf129cc3b_11.action = .yes ∧
      e.follows check_9e3bf129cc3b_11.basis check_9e3bf129cc3b_11.action = .yes :=
  recorded_iff check_9e3bf129cc3b_11 e
example : tests check_9e3bf129cc3b_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文节选
第五十三条（节选）　机场净空保护区域，是指为保障民用航空器起飞和降落安全，根据净空障碍物限制面要求划定一定的空间范围。
明示办理依据和办理记录
-/
def check_bbc689f75d0d_53 : Rule :=
  ⟨"机场净空保护区域，是指为保障民用航空器起飞和降落安全，", .standard, "根据净空障碍物限制面要求", "划定一定的空间范围"⟩
theorem rule_bbc689f75d0d_53 (e : Evidence) :
    review check_bbc689f75d0d_53 e = .recorded ↔ e.scope check_bbc689f75d0d_53.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_bbc689f75d0d_53 e = .yes ∧ e.record check_bbc689f75d0d_53.action = .yes ∧
      e.follows check_bbc689f75d0d_53.basis check_bbc689f75d0d_53.action = .yes :=
  recorded_iff check_bbc689f75d0d_53 e
example : tests check_bbc689f75d0d_53 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文节选
第五十四条（节选）　省人民政府根据本条例，制定实施办法。
明示办理依据和办理记录
-/
def check_bbc689f75d0d_54 : Rule :=
  ⟨"省人民政府", .standard, "根据本条例", "制定实施办法"⟩
theorem rule_bbc689f75d0d_54 (e : Evidence) :
    review check_bbc689f75d0d_54 e = .recorded ↔ e.scope check_bbc689f75d0d_54.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_bbc689f75d0d_54 e = .yes ∧ e.record check_bbc689f75d0d_54.action = .yes ∧
      e.follows check_bbc689f75d0d_54.basis check_bbc689f75d0d_54.action = .yes :=
  recorded_iff check_bbc689f75d0d_54 e
example : tests check_bbc689f75d0d_54 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aaf0858334c
原文节选
第十一条（节选）　县级以上气象主管机构所属的气象台（站）和有关部门所属的气象台（站）按照职责承担气候资源探测任务。
授权范围和办理记录
-/
def check_4ee527aa9bcb_11 : Rule :=
  ⟨"县级以上气象主管机构所属的气象台（站）和有关部门所属的气象台（站）", .authorization, "按照职责", "承担气候资源探测任务"⟩
theorem rule_4ee527aa9bcb_11 (e : Evidence) :
    review check_4ee527aa9bcb_11 e = .recorded ↔ e.scope check_4ee527aa9bcb_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4ee527aa9bcb_11 e = .yes ∧ e.record check_4ee527aa9bcb_11.action = .yes ∧
      e.follows check_4ee527aa9bcb_11.basis check_4ee527aa9bcb_11.action = .yes :=
  recorded_iff check_4ee527aa9bcb_11 e
example : tests check_4ee527aa9bcb_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c6a07d4530af
原文节选
第二十二条（节选）　省人民政府及其有关部门根据湿地保护规划和湿地保护需要，依法将湿地纳入国家公园、自然保护区或者自然公园。
所据情况和办理记录
-/
def check_bef07a7c59a9_22 : Rule :=
  ⟨"省人民政府及其有关部门", .circumstance, "根据湿地保护规划和湿地保护需要", "依法将湿地纳入国家公园、自然保护区或者自然公园"⟩
theorem rule_bef07a7c59a9_22 (e : Evidence) :
    review check_bef07a7c59a9_22 e = .recorded ↔ e.scope check_bef07a7c59a9_22.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_bef07a7c59a9_22 e = .yes ∧ e.record check_bef07a7c59a9_22.action = .yes ∧
      e.follows check_bef07a7c59a9_22.basis check_bef07a7c59a9_22.action = .yes :=
  recorded_iff check_bef07a7c59a9_22 e
example : tests check_bef07a7c59a9_22 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第二十九条（节选）　湖滨生态红线内的入湖河道管理范围按照生态保护核心区的保护要求进行管控。
明示办理依据和办理记录
-/
def check_d6c95ee6fdca_29 : Rule :=
  ⟨"湖滨生态红线内的入湖河道管理范围", .standard, "按照生态保护核心区的保护要求", "进行管控"⟩
theorem rule_d6c95ee6fdca_29 (e : Evidence) :
    review check_d6c95ee6fdca_29 e = .recorded ↔ e.scope check_d6c95ee6fdca_29.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d6c95ee6fdca_29 e = .yes ∧ e.record check_d6c95ee6fdca_29.action = .yes ∧
      e.follows check_d6c95ee6fdca_29.basis check_d6c95ee6fdca_29.action = .yes :=
  recorded_iff check_d6c95ee6fdca_29 e
example : tests check_d6c95ee6fdca_29 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文节选
第八条（节选）　牛栏江流域水体水质按照《地表水环境质量标准》Ⅲ类水质标准进行保护。
明示办理依据和办理记录
-/
def check_2acda9c27ecf_8 : Rule :=
  ⟨"牛栏江流域水体水质", .standard, "按照《地表水环境质量标准》Ⅲ类水质标准", "进行保护"⟩
theorem rule_2acda9c27ecf_8 (e : Evidence) :
    review check_2acda9c27ecf_8 e = .recorded ↔ e.scope check_2acda9c27ecf_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2acda9c27ecf_8 e = .yes ∧ e.record check_2acda9c27ecf_8.action = .yes ∧
      e.follows check_2acda9c27ecf_8.basis check_2acda9c27ecf_8.action = .yes :=
  recorded_iff check_2acda9c27ecf_8 e
example : tests check_2acda9c27ecf_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第十四条（节选）　市场信用信息提供单位依照法律、法规规定或者约定向公共信用信息机构提供信用信息，并对所提供信用信息的合法性、真实性、准确性负责。
明示办理依据和办理记录
-/
def check_646339c1cae0_14 : Rule :=
  ⟨"市场信用信息提供单位", .standard, "依照法律、法规规定或者约定", "向公共信用信息机构提供信用信息，并对所提供信用信息的合法性、真实性、准确性负责"⟩
theorem rule_646339c1cae0_14 (e : Evidence) :
    review check_646339c1cae0_14 e = .recorded ↔ e.scope check_646339c1cae0_14.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_646339c1cae0_14 e = .yes ∧ e.record check_646339c1cae0_14.action = .yes ∧
      e.follows check_646339c1cae0_14.basis check_646339c1cae0_14.action = .yes :=
  recorded_iff check_646339c1cae0_14 e
example : tests check_646339c1cae0_14 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第八条（节选）　县级以上红十字会会员代表大会、理事会、常务理事会、执行委员会、监事会根据《中华人民共和国红十字会法》和中国红十字会章程履行职责。
明示办理依据和办理记录
-/
def check_73c3d006b287_8 : Rule :=
  ⟨"县级以上红十字会会员代表大会、理事会、常务理事会、执行委员会、监事会", .standard, "根据《中华人民共和国红十字会法》和中国红十字会章程", "履行职责"⟩
theorem rule_73c3d006b287_8 (e : Evidence) :
    review check_73c3d006b287_8 e = .recorded ↔ e.scope check_73c3d006b287_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_73c3d006b287_8 e = .yes ∧ e.record check_73c3d006b287_8.action = .yes ∧
      e.follows check_73c3d006b287_8.basis check_73c3d006b287_8.action = .yes :=
  recorded_iff check_73c3d006b287_8 e
example : tests check_73c3d006b287_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46aafa036ecb
原文节选
第五条（节选）　县级以上人民政府各部门、企业事业单位和其他组织，根据统计任务的需要设立统计机构或者配备统计人员，并指定统计负责人，负责组织协调本系统、本部门、本单位的统计工作。
所据情况和办理记录
-/
def check_db7f0d5d78cf_5 : Rule :=
  ⟨"县级以上人民政府各部门、企业事业单位和其他组织，", .circumstance, "根据统计任务的需要", "设立统计机构或者配备统计人员，并指定统计负责人，负责组织协调本系统、本部门、本单位的统计工作"⟩
theorem rule_db7f0d5d78cf_5 (e : Evidence) :
    review check_db7f0d5d78cf_5 e = .recorded ↔ e.scope check_db7f0d5d78cf_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_db7f0d5d78cf_5 e = .yes ∧ e.record check_db7f0d5d78cf_5.action = .yes ∧
      e.follows check_db7f0d5d78cf_5.basis check_db7f0d5d78cf_5.action = .yes :=
  recorded_iff check_db7f0d5d78cf_5 e
example : tests check_db7f0d5d78cf_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文节选
第三十四条（节选）　省总工会会同省级有关部门依照本条例制定职工代表大会操作规范。
明示办理依据和办理记录
-/
def check_70e25de10976_34 : Rule :=
  ⟨"省总工会会同省级有关部门", .standard, "依照本条例", "制定职工代表大会操作规范"⟩
theorem rule_70e25de10976_34 (e : Evidence) :
    review check_70e25de10976_34 e = .recorded ↔ e.scope check_70e25de10976_34.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_70e25de10976_34 e = .yes ∧ e.record check_70e25de10976_34.action = .yes ∧
      e.follows check_70e25de10976_34.basis check_70e25de10976_34.action = .yes :=
  recorded_iff check_70e25de10976_34 e
example : tests check_70e25de10976_34 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文节选
第三十一条（节选）　用人单位根据本单位生产经营发展的需要，对职工实施职业教育和职业技能培训。
所据情况和办理记录
-/
def check_64f566872831_31 : Rule :=
  ⟨"用人单位", .circumstance, "根据本单位生产经营发展的需要", "对职工实施职业教育和职业技能培训"⟩
theorem rule_64f566872831_31 (e : Evidence) :
    review check_64f566872831_31 e = .recorded ↔ e.scope check_64f566872831_31.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_64f566872831_31 e = .yes ∧ e.record check_64f566872831_31.action = .yes ∧
      e.follows check_64f566872831_31.basis check_64f566872831_31.action = .yes :=
  recorded_iff check_64f566872831_31 e
example : tests check_64f566872831_31 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfbacd1e9c
原文节选
第三十条（节选）　省人民政府根据本条例，制定实施办法。
明示办理依据和办理记录
-/
def check_61bb90e5f8bb_30 : Rule :=
  ⟨"省人民政府", .standard, "根据本条例", "制定实施办法"⟩
theorem rule_61bb90e5f8bb_30 (e : Evidence) :
    review check_61bb90e5f8bb_30 e = .recorded ↔ e.scope check_61bb90e5f8bb_30.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_61bb90e5f8bb_30 e = .yes ∧ e.record check_61bb90e5f8bb_30.action = .yes ∧
      e.follows check_61bb90e5f8bb_30.basis check_61bb90e5f8bb_30.action = .yes :=
  recorded_iff check_61bb90e5f8bb_30 e
example : tests check_61bb90e5f8bb_30 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文节选
第四十三条（节选）　省人民政府根据本条例，制定实施办法。
明示办理依据和办理记录
-/
def check_a9c82b6ba4c4_43 : Rule :=
  ⟨"省人民政府", .standard, "根据本条例", "制定实施办法"⟩
theorem rule_a9c82b6ba4c4_43 (e : Evidence) :
    review check_a9c82b6ba4c4_43 e = .recorded ↔ e.scope check_a9c82b6ba4c4_43.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a9c82b6ba4c4_43 e = .yes ∧ e.record check_a9c82b6ba4c4_43.action = .yes ∧
      e.follows check_a9c82b6ba4c4_43.basis check_a9c82b6ba4c4_43.action = .yes :=
  recorded_iff check_a9c82b6ba4c4_43 e
example : tests check_a9c82b6ba4c4_43 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省补选省、自治州、设区的市人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761ecdb187afa
原文节选
第四条（节选）　代表资格终止后，出缺的名额应由原选举单位按照结构要求进行补选。
明示办理依据和办理记录
-/
def check_e154f41831cd_4 : Rule :=
  ⟨"代表资格终止后，出缺的名额应由原选举单位", .standard, "按照结构要求", "进行补选"⟩
theorem rule_e154f41831cd_4 (e : Evidence) :
    review check_e154f41831cd_4 e = .recorded ↔ e.scope check_e154f41831cd_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e154f41831cd_4 e = .yes ∧ e.record check_e154f41831cd_4.action = .yes ∧
      e.follows check_e154f41831cd_4.basis check_e154f41831cd_4.action = .yes :=
  recorded_iff check_e154f41831cd_4 e
example : tests check_e154f41831cd_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第八条（节选）　阳宗海保护实行河（湖）长制，河（湖）长制的设置、职责和工作机制，按照有关规定执行。
明示办理依据和办理记录
-/
def check_a6c1c93fcfac_8 : Rule :=
  ⟨"阳宗海保护实行河（湖）长制，河（湖）长制的设置、职责和工作机制，", .standard, "按照有关规定", "执行"⟩
theorem rule_a6c1c93fcfac_8 (e : Evidence) :
    review check_a6c1c93fcfac_8 e = .recorded ↔ e.scope check_a6c1c93fcfac_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a6c1c93fcfac_8 e = .yes ∧ e.record check_a6c1c93fcfac_8.action = .yes ∧
      e.follows check_a6c1c93fcfac_8.basis check_a6c1c93fcfac_8.action = .yes :=
  recorded_iff check_a6c1c93fcfac_8 e
example : tests check_a6c1c93fcfac_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9bce318a3
原文节选
第四条（节选）　县级以上人民政府劳动保障行政部门按照属地管理为主的原则，负责集体合同的监督管理。
明示办理依据和办理记录
-/
def check_400fe869816a_4 : Rule :=
  ⟨"县级以上人民政府劳动保障行政部门", .standard, "按照属地管理为主的原则", "负责集体合同的监督管理"⟩
theorem rule_400fe869816a_4 (e : Evidence) :
    review check_400fe869816a_4 e = .recorded ↔ e.scope check_400fe869816a_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_400fe869816a_4 e = .yes ∧ e.record check_400fe869816a_4.action = .yes ∧
      e.follows check_400fe869816a_4.basis check_400fe869816a_4.action = .yes :=
  recorded_iff check_400fe869816a_4 e
example : tests check_400fe869816a_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9bce318a3
原文节选
第二十九条（节选）　实行企业化管理的事业单位签订集体合同依照本条例执行。
明示办理依据和办理记录
-/
def check_400fe869816a_29 : Rule :=
  ⟨"实行企业化管理的事业单位签订集体合同", .standard, "依照本条例", "执行"⟩
theorem rule_400fe869816a_29 (e : Evidence) :
    review check_400fe869816a_29 e = .recorded ↔ e.scope check_400fe869816a_29.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_400fe869816a_29 e = .yes ∧ e.record check_400fe869816a_29.action = .yes ∧
      e.follows check_400fe869816a_29.basis check_400fe869816a_29.action = .yes :=
  recorded_iff check_400fe869816a_29 e
example : tests check_400fe869816a_29 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
