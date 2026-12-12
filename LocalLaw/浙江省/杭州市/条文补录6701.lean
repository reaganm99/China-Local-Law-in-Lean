import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《杭州城市大脑赋能城市治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937e0e2b16b7
原文节选
第十三条（节选）　公共管理和服务机构、企业等应当遵循合法、正当、必要、适度的原则，
同一记录办理事项核对
-/
def check_83e7f351f0e9_13 : Rule :=
  ⟨"公共管理和服务机构、企业等应当", false, .actFollow, "合法、正当、必要、适度的原则"⟩
theorem rule_83e7f351f0e9_13 (e : Evidence) :
    review check_83e7f351f0e9_13 e = .matched ↔ backed check_83e7f351f0e9_13 e :=
  matched_iff check_83e7f351f0e9_13 e
example : tests check_83e7f351f0e9_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第三十一条（节选）　根据需要并征得纠纷当事人同意也可以公开进行，
同一记录可选事项核对
-/
def check_dffff1f9936f_31 : Rule :=
  ⟨"根据需要并征得纠纷当事人同意也可以", true, .actDisclose, "进行"⟩
theorem rule_dffff1f9936f_31 (e : Evidence) :
    review check_dffff1f9936f_31 e = .matched ↔ backed check_dffff1f9936f_31 e :=
  matched_iff check_dffff1f9936f_31 e
example : tests check_dffff1f9936f_31 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文节选
第十三条（节选）　企业利润增长或者劳动生产率提高的，职工方可以提出增长工资的协商要求。
同一记录可选事项核对
-/
def check_e54f0ca5cc62_13 : Rule :=
  ⟨"企业利润增长或者劳动生产率提高的，职工方可以", true, .actPropose, "增长工资的协商要求"⟩
theorem rule_e54f0ca5cc62_13 (e : Evidence) :
    review check_e54f0ca5cc62_13 e = .matched ↔ backed check_e54f0ca5cc62_13 e :=
  matched_iff check_e54f0ca5cc62_13 e
example : tests check_e54f0ca5cc62_13 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文节选
第十四条（节选）　企业确因生产经营状况发生重大变化难以履行工资专项集体合同的，企业方可以提出工资调整方案，
同一记录可选事项核对
-/
def check_e54f0ca5cc62_14 : Rule :=
  ⟨"企业确因生产经营状况发生重大变化难以履行工资专项集体合同的，企业方可以", true, .actPropose, "工资调整方案"⟩
theorem rule_e54f0ca5cc62_14 (e : Evidence) :
    review check_e54f0ca5cc62_14 e = .matched ↔ backed check_e54f0ca5cc62_14 e :=
  matched_iff check_e54f0ca5cc62_14 e
example : tests check_e54f0ca5cc62_14 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文节选
第三十五条（节选）　行业、区域工资专项集体合同签订后，行业、区域内的企业可以开展本企业工资集体协商，
同一记录可选事项核对
-/
def check_e54f0ca5cc62_35 : Rule :=
  ⟨"行业、区域工资专项集体合同签订后，行业、区域内的企业可以", true, .actCarryOut, "本企业工资集体协商"⟩
theorem rule_e54f0ca5cc62_35 (e : Evidence) :
    review check_e54f0ca5cc62_35 e = .matched ↔ backed check_e54f0ca5cc62_35 e :=
  matched_iff check_e54f0ca5cc62_35 e
example : tests check_e54f0ca5cc62_35 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《杭州市促进具身智能机器人产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdb255083187
原文节选
第四十五条（节选）　从事具身智能机器人研发、生产、应用及服务活动的单位和个人，应当建立全流程数据安全管理与个人信息保护制度，
同一记录办理事项核对
-/
def check_abe2750c26eb_45 : Rule :=
  ⟨"从事具身智能机器人研发、生产、应用及服务活动的单位和个人，应当", false, .actBuild, "全流程数据安全管理与个人信息保护制度"⟩
theorem rule_abe2750c26eb_45 (e : Evidence) :
    review check_abe2750c26eb_45 e = .matched ↔ backed check_abe2750c26eb_45 e :=
  matched_iff check_abe2750c26eb_45 e
example : tests check_abe2750c26eb_45 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文节选
第十二条（节选）　公路管理机构或者收费公路经营企业应当完善现有公路的管理用房、标志标线、信息化设备等附属设施。
同一记录办理事项核对
-/
def check_a731c7e7d414_12 : Rule :=
  ⟨"公路管理机构或者收费公路经营企业应当", false, .actImprove, "现有公路的管理用房、标志标线、信息化设备等附属设施"⟩
theorem rule_a731c7e7d414_12 (e : Evidence) :
    review check_a731c7e7d414_12 e = .matched ↔ backed check_a731c7e7d414_12 e :=
  matched_iff check_a731c7e7d414_12 e
example : tests check_a731c7e7d414_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文节选
第二十一条（节选）　公路过江隧道应当划定保护区，
同一记录办理事项核对
-/
def check_a731c7e7d414_21 : Rule :=
  ⟨"公路过江隧道应当", false, .actDemarcate, "保护区"⟩
theorem rule_a731c7e7d414_21 (e : Evidence) :
    review check_a731c7e7d414_21 e = .matched ↔ backed check_a731c7e7d414_21 e :=
  matched_iff check_a731c7e7d414_21 e
example : tests check_a731c7e7d414_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文节选
第二十七条（节选）　对穿越、跨越公路的各类道路、管线、设施进行改造、维修，并改变其与公路之间原有净高、净宽的，建设单位应当告知公路管理机构并负责相关标志标牌的更新，
同一记录办理事项核对
-/
def check_a731c7e7d414_27 : Rule :=
  ⟨"对穿越、跨越公路的各类道路、管线、设施进行改造、维修，并改变其与公路之间原有净高、净宽的，建设单位应当", false, .actInform, "公路管理机构并负责相关标志标牌的更新"⟩
theorem rule_a731c7e7d414_27 (e : Evidence) :
    review check_a731c7e7d414_27 e = .matched ↔ backed check_a731c7e7d414_27 e :=
  matched_iff check_a731c7e7d414_27 e
example : tests check_a731c7e7d414_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第八条（节选）　市和区、县（市）人民政府及其有关部门应当组织开展历史文化名城保护的宣传教育，
同一记录办理事项核对
-/
def check_f480ea87c881_8 : Rule :=
  ⟨"市和区、县（市）人民政府及其有关部门应当", false, .actOrganizeWork, "历史文化名城保护的宣传教育"⟩
theorem rule_f480ea87c881_8 (e : Evidence) :
    review check_f480ea87c881_8 e = .matched ↔ backed check_f480ea87c881_8 e :=
  matched_iff check_f480ea87c881_8 e
example : tests check_f480ea87c881_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文节选
第三十七条（节选）　征收住宅房屋，房屋征收部门应当支付搬迁费。
同一记录办理事项核对
-/
def check_054605e2efb7_37 : Rule :=
  ⟨"征收住宅房屋，房屋征收部门应当", false, .actRemit, "搬迁费"⟩
theorem rule_054605e2efb7_37 (e : Evidence) :
    review check_054605e2efb7_37 e = .matched ↔ backed check_054605e2efb7_37 e :=
  matched_iff check_054605e2efb7_37 e
example : tests check_054605e2efb7_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第十七条（节选）　学前教育应当遵循学龄前儿童身心发展规律，
同一记录办理事项核对
-/
def check_6414920be96c_17 : Rule :=
  ⟨"学前教育应当", false, .actFollow, "学龄前儿童身心发展规律"⟩
theorem rule_6414920be96c_17 (e : Evidence) :
    review check_6414920be96c_17 e = .matched ↔ backed check_6414920be96c_17 e :=
  matched_iff check_6414920be96c_17 e
example : tests check_6414920be96c_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第三十六条（节选）　市和区、县（市）教育行政部门应当落实学前教育专职工作人员和教研员，
同一记录办理事项核对
-/
def check_6414920be96c_36 : Rule :=
  ⟨"市和区、县（市）教育行政部门应当", false, .actImplement, "学前教育专职工作人员和教研员"⟩
theorem rule_6414920be96c_36 (e : Evidence) :
    review check_6414920be96c_36 e = .matched ↔ backed check_6414920be96c_36 e :=
  matched_iff check_6414920be96c_36 e
example : tests check_6414920be96c_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第三十七条（节选）　市和区、县（市）人民政府及其有关部门应当完善政策措施，
同一记录办理事项核对
-/
def check_eb661f87f076_37 : Rule :=
  ⟨"市和区、县（市）人民政府及其有关部门应当", false, .actImprove, "政策措施"⟩
theorem rule_eb661f87f076_37 (e : Evidence) :
    review check_eb661f87f076_37 e = .matched ↔ backed check_eb661f87f076_37 e :=
  matched_iff check_eb661f87f076_37 e
example : tests check_eb661f87f076_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第六条（节选）　旅游区（点）所在地的乡（镇）人民政府或者街道办事处，应当配合有关部门做好本辖区内旅游资源保护利用、旅游产业促进、旅游安全监督、旅游秩序维护、旅游纠纷处理和文明旅游宣传等工作。
同一记录办理事项核对
-/
def check_03816d55ea45_6 : Rule :=
  ⟨"旅游区（点）所在地的乡（镇）人民政府或者街道办事处，应当", false, .actAssist, "有关部门做好本辖区内旅游资源保护利用、旅游产业促进、旅游安全监督、旅游秩序维护、旅游纠纷处理和文明旅游宣传等工作"⟩
theorem rule_03816d55ea45_6 (e : Evidence) :
    review check_03816d55ea45_6 e = .matched ↔ backed check_03816d55ea45_6 e :=
  matched_iff check_03816d55ea45_6 e
example : tests check_03816d55ea45_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文节选
第六条（节选）　市、区、县（市）人民政府应当安排民用建筑节能资金，
同一记录办理事项核对
-/
def check_847d4b1e5572_6 : Rule :=
  ⟨"市、区、县（市）人民政府应当", false, .actArrange, "民用建筑节能资金"⟩
theorem rule_847d4b1e5572_6 (e : Evidence) :
    review check_847d4b1e5572_6 e = .matched ↔ backed check_847d4b1e5572_6 e :=
  matched_iff check_847d4b1e5572_6 e
example : tests check_847d4b1e5572_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文节选
第十五条（节选）　建筑面积超过一千平方米的新建民用建筑建设项目，建设单位完成编制初步设计文件后，应当组织对初步设计文件进行节能评估，
同一记录办理事项核对
-/
def check_847d4b1e5572_15 : Rule :=
  ⟨"建筑面积超过一千平方米的新建民用建筑建设项目，建设单位完成编制初步设计文件后，应当", false, .actOrganize, "对初步设计文件进行节能评估"⟩
theorem rule_847d4b1e5572_15 (e : Evidence) :
    review check_847d4b1e5572_15 e = .matched ↔ backed check_847d4b1e5572_15 e :=
  matched_iff check_847d4b1e5572_15 e
example : tests check_847d4b1e5572_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文节选
第三十五条（节选）　水路运输活动的经营者和水上活动的经营者、管理者或者组织者应当制定具体应急预案，
同一记录办理事项核对
-/
def check_c5fc6d525c75_35 : Rule :=
  ⟨"水路运输活动的经营者和水上活动的经营者、管理者或者组织者应当", false, .actMake, "具体应急预案"⟩
theorem rule_c5fc6d525c75_35 (e : Evidence) :
    review check_c5fc6d525c75_35 e = .matched ↔ backed check_c5fc6d525c75_35 e :=
  matched_iff check_c5fc6d525c75_35 e
example : tests check_c5fc6d525c75_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文节选
第三十七条（节选）　因恶劣天气或者发生交通事故等造成船舶大量滞留的，所在地区、县（市）人民政府应当组织有关部门和单位开展应急救援和处置工作，
同一记录办理事项核对
-/
def check_c5fc6d525c75_37 : Rule :=
  ⟨"因恶劣天气或者发生交通事故等造成船舶大量滞留的，所在地区、县（市）人民政府应当", false, .actOrganize, "有关部门和单位开展应急救援和处置工作"⟩
theorem rule_c5fc6d525c75_37 (e : Evidence) :
    review check_c5fc6d525c75_37 e = .matched ↔ backed check_c5fc6d525c75_37 e :=
  matched_iff check_c5fc6d525c75_37 e
example : tests check_c5fc6d525c75_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文节选
第十条（节选）　法律服务机构和法律援助人员应当接受法律援助机构的指派承担法律援助义务，
同一记录办理事项核对
-/
def check_d8f27f9cc890_10 : Rule :=
  ⟨"法律服务机构和法律援助人员应当", false, .actUndergo, "法律援助机构的指派承担法律援助义务"⟩
theorem rule_d8f27f9cc890_10 (e : Evidence) :
    review check_d8f27f9cc890_10 e = .matched ↔ backed check_d8f27f9cc890_10 e :=
  matched_iff check_d8f27f9cc890_10 e
example : tests check_d8f27f9cc890_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《杭州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128531d3912bf
原文节选
第十条（节选）　各级人民政府、具有法定行政管理职能的管理委员会（以下简称各级人民政府）和街道办事处应当设立爱国卫生运动委员会，
同一记录办理事项核对
-/
def check_e7f66d2f8b24_10 : Rule :=
  ⟨"各级人民政府、具有法定行政管理职能的管理委员会（以下简称各级人民政府）和街道办事处应当", false, .actCreate, "爱国卫生运动委员会"⟩
theorem rule_e7f66d2f8b24_10 (e : Evidence) :
    review check_e7f66d2f8b24_10 e = .matched ↔ backed check_e7f66d2f8b24_10 e :=
  matched_iff check_e7f66d2f8b24_10 e
example : tests check_e7f66d2f8b24_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第十条（节选）　商场、集贸市场、机场、车站、码头、旅游景点、公园、循环经济教育示范基地等场所的经营者或者管理者，应当采取各种形式进行垃圾分类与减量的宣传教育。
同一记录办理事项核对
-/
def check_29d522835563_10 : Rule :=
  ⟨"商场、集贸市场、机场、车站、码头、旅游景点、公园、循环经济教育示范基地等场所的经营者或者管理者，应当", false, .actTake, "各种形式进行垃圾分类与减量的宣传教育"⟩
theorem rule_29d522835563_10 (e : Evidence) :
    review check_29d522835563_10 e = .matched ↔ backed check_29d522835563_10 e :=
  matched_iff check_29d522835563_10 e
example : tests check_29d522835563_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第二十四条（节选）　交易会、展销会、博览会等大型活动的举办者，大型商场、超市、商品交易市场等交易集中场所的经营者，以及电子商务平台经营者应当建立矛盾纠纷预防和多元化解机制，
同一记录办理事项核对
-/
def check_903ecd00d8eb_24 : Rule :=
  ⟨"交易会、展销会、博览会等大型活动的举办者，大型商场、超市、商品交易市场等交易集中场所的经营者，以及电子商务平台经营者应当", false, .actBuild, "矛盾纠纷预防和多元化解机制"⟩
theorem rule_903ecd00d8eb_24 (e : Evidence) :
    review check_903ecd00d8eb_24 e = .matched ↔ backed check_903ecd00d8eb_24 e :=
  matched_iff check_903ecd00d8eb_24 e
example : tests check_903ecd00d8eb_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第五条（节选）　制定地方性法规和政府规章应当遵循立法法规定的基本原则，
同一记录办理事项核对
-/
def check_5a09125f22fb_5 : Rule :=
  ⟨"制定地方性法规和政府规章应当", false, .actFollow, "立法法规定的基本原则"⟩
theorem rule_5a09125f22fb_5 (e : Evidence) :
    review check_5a09125f22fb_5 e = .matched ↔ backed check_5a09125f22fb_5 e :=
  matched_iff check_5a09125f22fb_5 e
example : tests check_5a09125f22fb_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第四十一条（节选）　市和区、县（市）人民政府应当安排专项资金，
同一记录办理事项核对
-/
def check_1397956036ca_41 : Rule :=
  ⟨"市和区、县（市）人民政府应当", false, .actArrange, "专项资金"⟩
theorem rule_1397956036ca_41 (e : Evidence) :
    review check_1397956036ca_41 e = .matched ↔ backed check_1397956036ca_41 e :=
  matched_iff check_1397956036ca_41 e
example : tests check_1397956036ca_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《杭州钱塘新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900a7869238de
原文节选
第六条（节选）　钱塘新区管委会工作机构和市人民政府有关部门在钱塘新区的派出机构，应当遵循精简、统一、高效的原则依法设置，
同一记录办理事项核对
-/
def check_00a0a3d1088b_6 : Rule :=
  ⟨"钱塘新区管委会工作机构和市人民政府有关部门在钱塘新区的派出机构，应当", false, .actFollow, "精简、统一、高效的原则依法设置"⟩
theorem rule_00a0a3d1088b_6 (e : Evidence) :
    review check_00a0a3d1088b_6 e = .matched ↔ backed check_00a0a3d1088b_6 e :=
  matched_iff check_00a0a3d1088b_6 e
example : tests check_00a0a3d1088b_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《杭州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3bbf078337c0
原文节选
第九条（节选）　高新区管委会工作机构和市人民政府有关部门在高新区的派出机构，应当遵循精简、统一、高效的原则依法设置，
同一记录办理事项核对
-/
def check_d85438399aa2_9 : Rule :=
  ⟨"高新区管委会工作机构和市人民政府有关部门在高新区的派出机构，应当", false, .actFollow, "精简、统一、高效的原则依法设置"⟩
theorem rule_d85438399aa2_9 (e : Evidence) :
    review check_d85438399aa2_9 e = .matched ↔ backed check_d85438399aa2_9 e :=
  matched_iff check_d85438399aa2_9 e
example : tests check_d85438399aa2_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
