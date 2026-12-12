import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《沈阳市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21d17eee19dd
原文节选
第六条（节选）　公共体育设施的建设、维修、管理资金，应当列入本级人民政府基本建设投资计划和财政预算，并随着国民经济的发展和财政收入的增长逐步增加。
同案两步履行核对
-/
def check_e2642e249346_6 : Rule :=
  ⟨"公共体育设施的建设、维修、管理资金，应当", "列入本级人民政府基本建设投资计划和财政预算", "并", "随着国民经济的发展和财政收入的增长逐步增加", .must⟩
theorem rule_e2642e249346_6 (e : Evidence) :
    review check_e2642e249346_6 e = .met ↔ complete check_e2642e249346_6 e :=
  met_iff check_e2642e249346_6 e
example : tests check_e2642e249346_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文节选
第十三条（节选）　新建、改建、扩建的建设项目（包括技改项目），应当配套建设节水设施，并与主体工程同时设计、同时施工、同时投入使用。
同案两步履行核对
-/
def check_f2d8f4d6441a_13 : Rule :=
  ⟨"新建、改建、扩建的建设项目（包括技改项目），应当", "配套建设节水设施", "并", "与主体工程同时设计、同时施工、同时投入使用", .must⟩
theorem rule_f2d8f4d6441a_13 (e : Evidence) :
    review check_f2d8f4d6441a_13 e = .met ↔ complete check_f2d8f4d6441a_13 e :=
  met_iff check_f2d8f4d6441a_13 e
example : tests check_f2d8f4d6441a_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文节选
第二十二条（节选）　地下管线专业管理单位应当将更改、报废、漏测的地下管线工程档案中的技术文件材料及时修改、补充，并每年向市城建档案馆或者区、县（市）城建档案馆（室）报送更改、报废、漏测部分的管线现状图和资料。
同案两步履行核对
-/
def check_0567c9cbefc0_22 : Rule :=
  ⟨"地下管线专业管理单位应当", "将更改、报废、漏测的地下管线工程档案中的技术文件材料及时修改、补充", "并", "每年向市城建档案馆或者区、县（市）城建档案馆（室）报送更改、报废、漏测部分的管线现状图和资料", .must⟩
theorem rule_0567c9cbefc0_22 (e : Evidence) :
    review check_0567c9cbefc0_22 e = .met ↔ complete check_0567c9cbefc0_22 e :=
  met_iff check_0567c9cbefc0_22 e
example : tests check_0567c9cbefc0_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文节选
第二十五条（节选）　经营性停车场应当按照标准自行配建停车引导、电子收费、视频监控、号牌识别系统等科技设施，并且与全市统一的停车智能管理信息系统实时对接。
同案两步履行核对
-/
def check_2429ea763ce3_25 : Rule :=
  ⟨"经营性停车场应当", "按照标准自行配建停车引导、电子收费、视频监控、号牌识别系统等科技设施", "并且", "与全市统一的停车智能管理信息系统实时对接", .must⟩
theorem rule_2429ea763ce3_25 (e : Evidence) :
    review check_2429ea763ce3_25 e = .met ↔ complete check_2429ea763ce3_25 e :=
  met_iff check_2429ea763ce3_25 e
example : tests check_2429ea763ce3_25 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《沈阳市多规合一条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882b325d1178d
原文节选
第二十二条（节选）　多规合一协调管理机构在建设项目策划阶段，应当组织规划国土、发展改革等主管部门，编制建设项目空间实施计划。
并列行动分别核对
-/
def check_0126f2501054_22 : Rule :=
  ⟨"多规合一协调管理机构在建设项目策划阶段，应当", "组织规划国土、发展改革等主管部门", "", "编制建设项目空间实施计划", .must⟩
theorem rule_0126f2501054_22 (e : Evidence) :
    review check_0126f2501054_22 e = .met ↔ complete check_0126f2501054_22 e :=
  met_iff check_0126f2501054_22 e
example : tests check_0126f2501054_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《沈阳市多规合一条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882b325d1178d
原文节选
第二十七条（节选）　审批部门应当通过网络或者其他方式向建设项目参与者一次性告知审批所需材料，并公开工作进度。
同案两步履行核对
-/
def check_0126f2501054_27 : Rule :=
  ⟨"审批部门应当", "通过网络或者其他方式向建设项目参与者一次性告知审批所需材料", "并", "公开工作进度", .must⟩
theorem rule_0126f2501054_27 (e : Evidence) :
    review check_0126f2501054_27 e = .met ↔ complete check_0126f2501054_27 e :=
  met_iff check_0126f2501054_27 e
example : tests check_0126f2501054_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《沈阳市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2
原文节选
第三十三条（节选）　市和区、县（市）建设主管部门在提供建筑工程项目建设所需的审批、质量监督、竣工验收和备案等方面，应当提供规范、便利、高效的政务服务，指导建筑市场主体依法依规实施工程建设活动。
并列行动分别核对
-/
def check_8c80b917b285_33 : Rule :=
  ⟨"市和区、县（市）建设主管部门在提供建筑工程项目建设所需的审批、质量监督、竣工验收和备案等方面，应当", "提供规范、便利、高效的政务服务", "", "指导建筑市场主体依法依规实施工程建设活动", .must⟩
theorem rule_8c80b917b285_33 (e : Evidence) :
    review check_8c80b917b285_33 e = .met ↔ complete check_8c80b917b285_33 e :=
  met_iff check_8c80b917b285_33 e
example : tests check_8c80b917b285_33 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文节选
第三十四条（节选）　向供热单位供应水、电、燃气、燃油、煤炭或者热能的单位，应当依法保障供应，不得擅自中断。
同案履行及禁止核对
-/
def check_8bc4ec1029c8_34 : Rule :=
  ⟨"向供热单位供应水、电、燃气、燃油、煤炭或者热能的单位，应当", "依法保障供应", "不得", "擅自中断", .mustNot⟩
theorem rule_8bc4ec1029c8_34 (e : Evidence) :
    review check_8bc4ec1029c8_34 e = .met ↔ complete check_8bc4ec1029c8_34 e :=
  met_iff check_8bc4ec1029c8_34 e
example : tests check_8bc4ec1029c8_34 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第三十一条（节选）　车站、机场、高速公路、旅游景区、矿区、码头、商场、学校、医院、社会福利机构等场所以及其他人员密集场所的经营、管理单位，应当通过电子显示屏、有线广播、公告栏等方式向公众传播当地气象台站发布的灾害性天气警报和气象灾害预警信号，并及时更新。
同案两步履行核对
-/
def check_2fdd046dfc54_31 : Rule :=
  ⟨"车站、机场、高速公路、旅游景区、矿区、码头、商场、学校、医院、社会福利机构等场所以及其他人员密集场所的经营、管理单位，应当", "通过电子显示屏、有线广播、公告栏等方式向公众传播当地气象台站发布的灾害性天气警报和气象灾害预警信号", "并", "及时更新", .must⟩
theorem rule_2fdd046dfc54_31 (e : Evidence) :
    review check_2fdd046dfc54_31 e = .met ↔ complete check_2fdd046dfc54_31 e :=
  met_iff check_2fdd046dfc54_31 e
example : tests check_2fdd046dfc54_31 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第三十三条（节选）　对当地人民政府、有关部门采取的气象灾害应急处置措施，任何单位和个人应当配合实施，不得妨碍气象灾害救助活动。
同案履行及禁止核对
-/
def check_2fdd046dfc54_33 : Rule :=
  ⟨"对当地人民政府、有关部门采取的气象灾害应急处置措施，任何单位和个人应当", "配合实施", "不得", "妨碍气象灾害救助活动", .mustNot⟩
theorem rule_2fdd046dfc54_33 (e : Evidence) :
    review check_2fdd046dfc54_33 e = .met ↔ complete check_2fdd046dfc54_33 e :=
  met_iff check_2fdd046dfc54_33 e
example : tests check_2fdd046dfc54_33 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《沈阳市耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aed60a17
原文节选
第十条（节选）　耕地使用者应当支持、配合耕地质量建设工作，协助落实建设灌排渠系、田间道路等基础设施占地。
并列行动分别核对
-/
def check_cc8bf1ee6755_10 : Rule :=
  ⟨"耕地使用者应当", "支持、配合耕地质量建设工作", "", "协助落实建设灌排渠系、田间道路等基础设施占地", .must⟩
theorem rule_cc8bf1ee6755_10 (e : Evidence) :
    review check_cc8bf1ee6755_10 e = .met ↔ complete check_cc8bf1ee6755_10 e :=
  met_iff check_cc8bf1ee6755_10 e
example : tests check_cc8bf1ee6755_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《沈阳市邮政管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8
原文节选
第八条（节选）　新建、改建、扩建的居住区、工矿区、商业区、旅游景区、火车站、长途汽车客运站、机场、高等院校、宾馆及商务写字楼等建设工程，应当设置与之配套的邮政设施，并与主体工程同步设计、施工、验收。
同案两步履行核对
-/
def check_b4208d65eeef_8 : Rule :=
  ⟨"新建、改建、扩建的居住区、工矿区、商业区、旅游景区、火车站、长途汽车客运站、机场、高等院校、宾馆及商务写字楼等建设工程，应当", "设置与之配套的邮政设施", "并", "与主体工程同步设计、施工、验收", .must⟩
theorem rule_b4208d65eeef_8 (e : Evidence) :
    review check_b4208d65eeef_8 e = .met ↔ complete check_b4208d65eeef_8 e :=
  met_iff check_b4208d65eeef_8 e
example : tests check_b4208d65eeef_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
原文节选
第二十二条（节选）　防雷装置存在隐患或者发生故障，应当及时修复，并向具有防雷检测资质的机构申请重新检测。
同案两步履行核对
-/
def check_1a042d6476bf_22 : Rule :=
  ⟨"防雷装置存在隐患或者发生故障，应当", "及时修复", "并", "向具有防雷检测资质的机构申请重新检测", .must⟩
theorem rule_1a042d6476bf_22 (e : Evidence) :
    review check_1a042d6476bf_22 e = .met ↔ complete check_1a042d6476bf_22 e :=
  met_iff check_1a042d6476bf_22 e
example : tests check_1a042d6476bf_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文节选
第七条（节选）　企业联合会、工商业联合会、行业协会等用人单位代表组织，应当引导用人单位订立集体合同，督促用人单位履行集体合同。
并列行动分别核对
-/
def check_eb56fef7b0da_7 : Rule :=
  ⟨"企业联合会、工商业联合会、行业协会等用人单位代表组织，应当", "引导用人单位订立集体合同", "", "督促用人单位履行集体合同", .must⟩
theorem rule_eb56fef7b0da_7 (e : Evidence) :
    review check_eb56fef7b0da_7 e = .met ↔ complete check_eb56fef7b0da_7 e :=
  met_iff check_eb56fef7b0da_7 e
example : tests check_eb56fef7b0da_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
