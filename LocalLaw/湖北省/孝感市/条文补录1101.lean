import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第八条（节选）　市人民代表大会及其常务委员会应当加强市人民代表大会专门委员会（以下简称专门委员会）和常务委员会工作机构的立法能力建设，推进立法人才队伍正规化、专业化、职业化。
并列两项任务
-/
def check_94b268257578_8 : Rule := ⟨"市人民代表大会及其常务委员会", "加强市人民代表大会专门委员会（以下简称专门委员会）和常务委员会工作机构的立法能力建设", "推进立法人才队伍正规化、专业化、职业化", []⟩
theorem rule_94b268257578_8 (x : Record) :
    review check_94b268257578_8 x = .missing ↔ gap check_94b268257578_8 x :=
  missing_iff check_94b268257578_8 x
example : tests check_94b268257578_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当制定老旧住宅小区物业改造规划和年度实施计划，完善公共配套设施设备，改善老旧住宅小区的综合环境和物业服务。
并列三项任务
-/
def check_da7643d3e17b_35 : Rule := ⟨"市、县（市、区）人民政府", "制定老旧住宅小区物业改造规划和年度实施计划", "完善公共配套设施设备", ["改善老旧住宅小区的综合环境和物业服务"]⟩
theorem rule_da7643d3e17b_35 (x : Record) :
    review check_da7643d3e17b_35 x = .missing ↔ gap check_da7643d3e17b_35 x :=
  missing_iff check_da7643d3e17b_35 x
example : tests check_da7643d3e17b_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《孝感市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6
原文节选
第七条（节选）　市、区人民政府应当加大对公共停车场建设的用地供给和资金投入，制定相关优惠政策支持社会资本投资建设公共停车场。
并列两项任务
-/
def check_eda5b6702c72_7 : Rule := ⟨"市、区人民政府", "加大对公共停车场建设的用地供给和资金投入", "制定相关优惠政策支持社会资本投资建设公共停车场", []⟩
theorem rule_eda5b6702c72_7 (x : Record) :
    review check_eda5b6702c72_7 x = .missing ↔ gap check_eda5b6702c72_7 x :=
  missing_iff check_eda5b6702c72_7 x
example : tests check_eda5b6702c72_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《孝感市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6
原文节选
第二十三条（节选）　市场监督管理部门应当加强对停车场停车服务收费的监督检查，依法查处违规收费行为。
并列两项任务
-/
def check_eda5b6702c72_23 : Rule := ⟨"市场监督管理部门", "加强对停车场停车服务收费的监督检查", "依法查处违规收费行为", []⟩
theorem rule_eda5b6702c72_23 (x : Record) :
    review check_eda5b6702c72_23 x = .missing ↔ gap check_eda5b6702c72_23 x :=
  missing_iff check_eda5b6702c72_23 x
example : tests check_eda5b6702c72_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《孝感市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对农村公路养护管理工作的领导，统筹研究和协调解决农村公路养护管理工作中的重大问题。
并列两项任务
-/
def check_755d4a1cd18f_4 : Rule := ⟨"市、县（市、区）人民政府", "加强对农村公路养护管理工作的领导", "统筹研究和协调解决农村公路养护管理工作中的重大问题", []⟩
theorem rule_755d4a1cd18f_4 (x : Record) :
    review check_755d4a1cd18f_4 x = .missing ↔ gap check_755d4a1cd18f_4 x :=
  missing_iff check_755d4a1cd18f_4 x
example : tests check_755d4a1cd18f_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《孝感市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59
原文节选
第二十条（节选）　市、县（市、区）人民政府应当加强农村公路养护管理信息化建设，运用物联网、大数据等信息技术，推进农村公路养护管理数字化、智慧化。
并列三项任务
-/
def check_755d4a1cd18f_20 : Rule := ⟨"市、县（市、区）人民政府", "加强农村公路养护管理信息化建设", "运用物联网、大数据等信息技术", ["推进农村公路养护管理数字化、智慧化"]⟩
theorem rule_755d4a1cd18f_20 (x : Record) :
    review check_755d4a1cd18f_20 x = .missing ↔ gap check_755d4a1cd18f_20 x :=
  missing_iff check_755d4a1cd18f_20 x
example : tests check_755d4a1cd18f_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《孝感市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59
原文节选
第二十三条（节选）　市、县（市、区）人民政府及其有关部门应当加大对农村公路超限行为的治理力度，组织实施经常性的监督检查。
并列两项任务
-/
def check_755d4a1cd18f_23 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加大对农村公路超限行为的治理力度", "组织实施经常性的监督检查", []⟩
theorem rule_755d4a1cd18f_23 (x : Record) :
    review check_755d4a1cd18f_23 x = .missing ↔ gap check_755d4a1cd18f_23 x :=
  missing_iff check_755d4a1cd18f_23 x
example : tests check_755d4a1cd18f_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第五十一条（节选）　市、县（市、区）人民政府应当建立城乡规划督察制度及规划管理联席会议制度，健全规划管理执法协调联动机制和信息共享机制，加强对制定和实施城乡规划情况的监督检查。
并列三项任务
-/
def check_1e8de67a4b4a_51 : Rule := ⟨"市、县（市、区）人民政府", "建立城乡规划督察制度及规划管理联席会议制度", "健全规划管理执法协调联动机制和信息共享机制", ["加强对制定和实施城乡规划情况的监督检查"]⟩
theorem rule_1e8de67a4b4a_51 (x : Record) :
    review check_1e8de67a4b4a_51 x = .missing ↔ gap check_1e8de67a4b4a_51 x :=
  missing_iff check_1e8de67a4b4a_51 x
example : tests check_1e8de67a4b4a_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第六条（节选）　市、县（市、区）人民政府应当加强对城市综合管理工作的组织领导，协调解决城市综合管理工作中的重大问题。
并列两项任务
-/
def check_43dd72750018_6 : Rule := ⟨"市、县（市、区）人民政府", "加强对城市综合管理工作的组织领导", "协调解决城市综合管理工作中的重大问题", []⟩
theorem rule_43dd72750018_6 (x : Record) :
    review check_43dd72750018_6 x = .missing ↔ gap check_43dd72750018_6 x :=
  missing_iff check_43dd72750018_6 x
example : tests check_43dd72750018_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第四十八条（节选）　市、县（市、区）人民政府应当健全城市管理应急响应机制，做好应急避难场所、设施设备管理和应急物资储备，加强专业应急救援队伍建设，提高城市防灾减灾能力。
并列四项任务
-/
def check_43dd72750018_48 : Rule := ⟨"市、县（市、区）人民政府", "健全城市管理应急响应机制", "做好应急避难场所、设施设备管理和应急物资储备", ["加强专业应急救援队伍建设", "提高城市防灾减灾能力"]⟩
theorem rule_43dd72750018_48 (x : Record) :
    review check_43dd72750018_48 x = .missing ↔ gap check_43dd72750018_48 x :=
  missing_iff check_43dd72750018_48 x
example : tests check_43dd72750018_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第二十七条（节选）　市、县（市、区）人民政府农业农村等主管部门应当加强对府澴河流域水产养殖的监督管理，指导开展循环水、洁水养殖和水产环境治理，鼓励和支持水产生态健康养殖。
并列三项任务
-/
def check_8876d6ab3c17_27 : Rule := ⟨"市、县（市、区）人民政府农业农村等主管部门", "加强对府澴河流域水产养殖的监督管理", "指导开展循环水、洁水养殖和水产环境治理", ["鼓励和支持水产生态健康养殖"]⟩
theorem rule_8876d6ab3c17_27 (x : Record) :
    review check_8876d6ab3c17_27 x = .missing ↔ gap check_8876d6ab3c17_27 x :=
  missing_iff check_8876d6ab3c17_27 x
example : tests check_8876d6ab3c17_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第二十九条（节选）　市、县（市、区）人民政府及其有关部门应当建立健全城乡生活垃圾分类投放、收集、运输和处理体系，实行城乡生活垃圾减量化、资源化、无害化处理。
并列两项任务
-/
def check_8876d6ab3c17_29 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "建立健全城乡生活垃圾分类投放、收集、运输和处理体系", "实行城乡生活垃圾减量化、资源化、无害化处理", []⟩
theorem rule_8876d6ab3c17_29 (x : Record) :
    review check_8876d6ab3c17_29 x = .missing ↔ gap check_8876d6ab3c17_29 x :=
  missing_iff check_8876d6ab3c17_29 x
example : tests check_8876d6ab3c17_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当统筹府澴河流域山水林田湖草系统保护工作，建立健全府澴河流域生态保护长效机制，组织实施小流域综合治理，提升流域生态环境质量。
并列四项任务
-/
def check_8876d6ab3c17_32 : Rule := ⟨"市、县（市、区）人民政府", "统筹府澴河流域山水林田湖草系统保护工作", "建立健全府澴河流域生态保护长效机制", ["组织实施小流域综合治理", "提升流域生态环境质量"]⟩
theorem rule_8876d6ab3c17_32 (x : Record) :
    review check_8876d6ab3c17_32 x = .missing ↔ gap check_8876d6ab3c17_32 x :=
  missing_iff check_8876d6ab3c17_32 x
example : tests check_8876d6ab3c17_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《孝感市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae28738675b7
原文节选
第三十条（节选）　市、县（市、区）人民政府应当建立健全道德模范、身边好人、见义勇为人员、优秀志愿者等先进人物的举荐、评选、帮扶礼遇等制度，宣传褒扬文明行为。
并列两项任务
-/
def check_f8042fac423a_30 : Rule := ⟨"市、县（市、区）人民政府", "建立健全道德模范、身边好人、见义勇为人员、优秀志愿者等先进人物的举荐、评选、帮扶礼遇等制度", "宣传褒扬文明行为", []⟩
theorem rule_f8042fac423a_30 (x : Record) :
    review check_f8042fac423a_30 x = .missing ↔ gap check_f8042fac423a_30 x :=
  missing_iff check_f8042fac423a_30 x
example : tests check_f8042fac423a_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《孝感市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936a885247a75
原文节选
第十四条（节选）　司法行政部门应当引导人民调解组织、基层法律服务所、律师事务所等，参与加装电梯异议调处工作。
并列两项任务
-/
def check_20238084f8b0_14 : Rule := ⟨"司法行政部门", "引导人民调解组织、基层法律服务所、律师事务所等", "参与加装电梯异议调处工作", []⟩
theorem rule_20238084f8b0_14 (x : Record) :
    review check_20238084f8b0_14 x = .missing ↔ gap check_20238084f8b0_14 x :=
  missing_iff check_20238084f8b0_14 x
example : tests check_20238084f8b0_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《孝感市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936a885247a75
原文节选
第十七条（节选）　市、县（市、区）人民政府及其有关部门应当协调供水、排水、燃气、电力、通信等相关管线单位，做好加装电梯涉及的管线迁改等工作。
并列两项任务
-/
def check_20238084f8b0_17 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "协调供水、排水、燃气、电力、通信等相关管线单位", "做好加装电梯涉及的管线迁改等工作", []⟩
theorem rule_20238084f8b0_17 (x : Record) :
    review check_20238084f8b0_17 x = .missing ↔ gap check_20238084f8b0_17 x :=
  missing_iff check_20238084f8b0_17 x
example : tests check_20238084f8b0_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《孝感市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936a885247a75
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当制定既有住宅加装电梯年度计划和工作方案，组织编制相关工作指引和技术规范，并安排专项资金用于既有住宅加装电梯建设、维护保养等事项的补助。
并列三项任务
-/
def check_20238084f8b0_22 : Rule := ⟨"市、县（市、区）人民政府", "制定既有住宅加装电梯年度计划和工作方案", "组织编制相关工作指引和技术规范", ["并安排专项资金用于既有住宅加装电梯建设、维护保养等事项的补助"]⟩
theorem rule_20238084f8b0_22 (x : Record) :
    review check_20238084f8b0_22 x = .missing ↔ gap check_20238084f8b0_22 x :=
  missing_iff check_20238084f8b0_22 x
example : tests check_20238084f8b0_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《孝感市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936a885247a75
原文节选
第二十七条（节选）　县（市、区）人民政府应当建立既有住宅加装电梯工作投诉举报制度，收集有关意见建议，并督促有关部门及时处理。
并列三项任务
-/
def check_20238084f8b0_27 : Rule := ⟨"县（市、区）人民政府", "建立既有住宅加装电梯工作投诉举报制度", "收集有关意见建议", ["并督促有关部门及时处理"]⟩
theorem rule_20238084f8b0_27 (x : Record) :
    review check_20238084f8b0_27 x = .missing ↔ gap check_20238084f8b0_27 x :=
  missing_iff check_20238084f8b0_27 x
example : tests check_20238084f8b0_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《孝感市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb19320145069
原文节选
第二十六条（节选）　市、县（市、区）人民政府及其有关部门应当加强海绵城市建设技术管理，鼓励开展业务培训、行业交流等活动，推广海绵城市建设经验。
并列三项任务
-/
def check_f565945dc484_26 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强海绵城市建设技术管理", "鼓励开展业务培训、行业交流等活动", ["推广海绵城市建设经验"]⟩
theorem rule_f565945dc484_26 (x : Record) :
    review check_f565945dc484_26 x = .missing ↔ gap check_f565945dc484_26 x :=
  missing_iff check_f565945dc484_26 x
example : tests check_f565945dc484_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《孝感市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0329eb79026b9
原文节选
第六条（节选）　市、县（市、区）人民政府应当制定饮用水水源保护生态保护补偿办法，明确补偿方式、范围、对象和标准等。
并列两项任务
-/
def check_0e4efea901d2_6 : Rule := ⟨"市、县（市、区）人民政府", "制定饮用水水源保护生态保护补偿办法", "明确补偿方式、范围、对象和标准等", []⟩
theorem rule_0e4efea901d2_6 (x : Record) :
    review check_0e4efea901d2_6 x = .missing ↔ gap check_0e4efea901d2_6 x :=
  missing_iff check_0e4efea901d2_6 x
example : tests check_0e4efea901d2_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《孝感市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0329eb79026b9
原文节选
第二十一条（节选）　水利、自然资源等主管部门应当加强对饮用水水源保护区以及周边水土保持林、水源涵养林、防护林、自然植被、湿地的保护和管理，提高水体自净能力。
并列两项任务
-/
def check_0e4efea901d2_21 : Rule := ⟨"水利、自然资源等主管部门", "加强对饮用水水源保护区以及周边水土保持林、水源涵养林、防护林、自然植被、湿地的保护和管理", "提高水体自净能力", []⟩
theorem rule_0e4efea901d2_21 (x : Record) :
    review check_0e4efea901d2_21 x = .missing ↔ gap check_0e4efea901d2_21 x :=
  missing_iff check_0e4efea901d2_21 x
example : tests check_0e4efea901d2_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《孝感市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0329eb79026b9
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当建立饮用水水源保护联席会议制度，研究解决饮用水水源保护有关重大问题。
并列两项任务
-/
def check_0e4efea901d2_23 : Rule := ⟨"市、县（市、区）人民政府", "建立饮用水水源保护联席会议制度", "研究解决饮用水水源保护有关重大问题", []⟩
theorem rule_0e4efea901d2_23 (x : Record) :
    review check_0e4efea901d2_23 x = .missing ↔ gap check_0e4efea901d2_23 x :=
  missing_iff check_0e4efea901d2_23 x
example : tests check_0e4efea901d2_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《孝感市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0329eb79026b9
原文节选
第二十四条（节选）　实行排污许可重点管理的企业事业单位和其他生产经营者、供水单位应当制定饮用水安全突发事件应急预案，做好应急准备和演练工作。
并列两项任务
-/
def check_0e4efea901d2_24 : Rule := ⟨"实行排污许可重点管理的企业事业单位和其他生产经营者、供水单位", "制定饮用水安全突发事件应急预案", "做好应急准备和演练工作", []⟩
theorem rule_0e4efea901d2_24 (x : Record) :
    review check_0e4efea901d2_24 x = .missing ↔ gap check_0e4efea901d2_24 x :=
  missing_iff check_0e4efea901d2_24 x
example : tests check_0e4efea901d2_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《孝感麻糖米酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a532861662542
原文节选
第二十二条（节选）　市、县（市、区）人民政府及其有关部门应当发挥财税政策、专项资金、产业基金的引导作用，支持孝感麻糖米酒产业发展。
并列两项任务
-/
def check_7a7881f19f3e_22 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "发挥财税政策、专项资金、产业基金的引导作用", "支持孝感麻糖米酒产业发展", []⟩
theorem rule_7a7881f19f3e_22 (x : Record) :
    review check_7a7881f19f3e_22 x = .missing ↔ gap check_7a7881f19f3e_22 x :=
  missing_iff check_7a7881f19f3e_22 x
example : tests check_7a7881f19f3e_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
