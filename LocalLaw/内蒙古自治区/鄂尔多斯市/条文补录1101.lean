import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《鄂尔多斯市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2
原文节选
第二十六条（节选）　市、旗区人民政府文物行政部门应当落实不可移动文物安全责任制，构建覆盖市、旗区、苏木乡镇（街道）、嘎查村（社区）四级不可移动文物安全监管体系。
并列两项任务
-/
def check_d45f46b5e009_26 : Rule := ⟨"市、旗区人民政府文物行政部门", "落实不可移动文物安全责任制", "构建覆盖市、旗区、苏木乡镇（街道）、嘎查村（社区）四级不可移动文物安全监管体系", []⟩
theorem rule_d45f46b5e009_26 (x : Record) :
    review check_d45f46b5e009_26 x = .missing ↔ gap check_d45f46b5e009_26 x :=
  missing_iff check_d45f46b5e009_26 x
example : tests check_d45f46b5e009_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第七条（节选）　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在地方立法工作中的主导作用。
并列两项任务
-/
def check_9a8ce6c14dde_7 : Rule := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调", "发挥在地方立法工作中的主导作用", []⟩
theorem rule_9a8ce6c14dde_7 (x : Record) :
    review check_9a8ce6c14dde_7 x = .missing ↔ gap check_9a8ce6c14dde_7 x :=
  missing_iff check_9a8ce6c14dde_7 x
example : tests check_9a8ce6c14dde_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
原文节选
第五条（节选）　市、旗区人民政府应当加强对停车场规划、建设、使用和管理工作的组织领导，统筹解决停车场规划、建设、使用和管理工作中的重大问题；
并列两项任务
-/
def check_445459cded0a_5 : Rule := ⟨"市、旗区人民政府", "加强对停车场规划、建设、使用和管理工作的组织领导", "统筹解决停车场规划、建设、使用和管理工作中的重大问题", []⟩
theorem rule_445459cded0a_5 (x : Record) :
    review check_445459cded0a_5 x = .missing ↔ gap check_445459cded0a_5 x :=
  missing_iff check_445459cded0a_5 x
example : tests check_445459cded0a_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第十三条（节选）　市、旗区人民政府应当完善居家社区养老服务和基本公共服务体系，加强居家社区养老服务设施建设，增加居家社区养老服务内容，扩大服务对象范围。
并列四项任务
-/
def check_9f28d338bd12_13 : Rule := ⟨"市、旗区人民政府", "完善居家社区养老服务和基本公共服务体系", "加强居家社区养老服务设施建设", ["增加居家社区养老服务内容", "扩大服务对象范围"]⟩
theorem rule_9f28d338bd12_13 (x : Record) :
    review check_9f28d338bd12_13 x = .missing ↔ gap check_9f28d338bd12_13 x :=
  missing_iff check_9f28d338bd12_13 x
example : tests check_9f28d338bd12_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第三十五条（节选）　市、旗区人民政府应当建立健全医养康养结合机制，促进医疗、康复和养老服务融合发展。
并列两项任务
-/
def check_9f28d338bd12_35 : Rule := ⟨"市、旗区人民政府", "建立健全医养康养结合机制", "促进医疗、康复和养老服务融合发展", []⟩
theorem rule_9f28d338bd12_35 (x : Record) :
    review check_9f28d338bd12_35 x = .missing ↔ gap check_9f28d338bd12_35 x :=
  missing_iff check_9f28d338bd12_35 x
example : tests check_9f28d338bd12_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第四十六条（节选）　市、旗区人民政府及其有关部门应当完善养老服务专业人才培养政策，建立健全养老服务专业人才教育培训和评价机制。
并列两项任务
-/
def check_9f28d338bd12_46 : Rule := ⟨"市、旗区人民政府及其有关部门", "完善养老服务专业人才培养政策", "建立健全养老服务专业人才教育培训和评价机制", []⟩
theorem rule_9f28d338bd12_46 (x : Record) :
    review check_9f28d338bd12_46 x = .missing ↔ gap check_9f28d338bd12_46 x :=
  missing_iff check_9f28d338bd12_46 x
example : tests check_9f28d338bd12_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第五十二条（节选）　市、旗区人民政府应当加强对本行政区域内养老服务工作的管理与监督，制定相关政策，建立多部门联合监管机制。
并列三项任务
-/
def check_9f28d338bd12_52 : Rule := ⟨"市、旗区人民政府", "加强对本行政区域内养老服务工作的管理与监督", "制定相关政策", ["建立多部门联合监管机制"]⟩
theorem rule_9f28d338bd12_52 (x : Record) :
    review check_9f28d338bd12_52 x = .missing ↔ gap check_9f28d338bd12_52 x :=
  missing_iff check_9f28d338bd12_52 x
example : tests check_9f28d338bd12_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第五十四条（节选）　市、旗区人民政府民政部门应当建立健全养老机构、居家社区养老服务组织的养老服务评估制度，定期组织第三方专业机构对人员配备、服务环境安全、设施设备条件、管理水平、服务质量、服务对象满意度、社会信誉等事项进行综合评估。
并列两项任务
-/
def check_9f28d338bd12_54 : Rule := ⟨"市、旗区人民政府民政部门", "建立健全养老机构、居家社区养老服务组织的养老服务评估制度", "定期组织第三方专业机构对人员配备、服务环境安全、设施设备条件、管理水平、服务质量、服务对象满意度、社会信誉等事项进行综合评估", []⟩
theorem rule_9f28d338bd12_54 (x : Record) :
    review check_9f28d338bd12_54 x = .missing ↔ gap check_9f28d338bd12_54 x :=
  missing_iff check_9f28d338bd12_54 x
example : tests check_9f28d338bd12_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文节选
第二十九条（节选）　旗区以上人民政府应当组织制定和实施村镇饮用水安全保障措施，加强水质监测和卫生防护规范管理；
并列两项任务
-/
def check_1a31f5ffe9b1_29 : Rule := ⟨"旗区以上人民政府", "组织制定和实施村镇饮用水安全保障措施", "加强水质监测和卫生防护规范管理", []⟩
theorem rule_1a31f5ffe9b1_29 (x : Record) :
    review check_1a31f5ffe9b1_29 x = .missing ↔ gap check_1a31f5ffe9b1_29 x :=
  missing_iff check_1a31f5ffe9b1_29 x
example : tests check_1a31f5ffe9b1_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009224c70d81
原文节选
第十八条（节选）　危险化学品生产、储存、经营（带储存）、运输单位应当建立单位领导现场带班制度，明确带班领导的责任与要求；
并列两项任务
-/
def check_7a0f5ab5fc11_18 : Rule := ⟨"危险化学品生产、储存、经营（带储存）、运输单位", "建立单位领导现场带班制度", "明确带班领导的责任与要求", []⟩
theorem rule_7a0f5ab5fc11_18 (x : Record) :
    review check_7a0f5ab5fc11_18 x = .missing ↔ gap check_7a0f5ab5fc11_18 x :=
  missing_iff check_7a0f5ab5fc11_18 x
example : tests check_7a0f5ab5fc11_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009224c70d81
原文节选
第二十九条（节选）　危险化学品生产、储存和使用单位应当建立变更管理制度，实施变更申请、风险评估与告知、制定管控措施、变更审批、变更实施、变更验收、资料归档、变更关闭等变更管理程序，建立变更管理台账。
并列三项任务
-/
def check_7a0f5ab5fc11_29 : Rule := ⟨"危险化学品生产、储存和使用单位", "建立变更管理制度", "实施变更申请、风险评估与告知、制定管控措施、变更审批、变更实施、变更验收、资料归档、变更关闭等变更管理程序", ["建立变更管理台账"]⟩
theorem rule_7a0f5ab5fc11_29 (x : Record) :
    review check_7a0f5ab5fc11_29 x = .missing ↔ gap check_7a0f5ab5fc11_29 x :=
  missing_iff check_7a0f5ab5fc11_29 x
example : tests check_7a0f5ab5fc11_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009224c70d81
原文节选
第四十条（节选）　市、旗区人民政府及其负有危险化学品安全生产监督管理职责的部门应当定期开展危险化学品安全风险辨识和评估，制定危险化学品安全事故应急救援预案，明确应急组织体系、职责分工以及应急救援程序和措施。
并列三项任务
-/
def check_7a0f5ab5fc11_40 : Rule := ⟨"市、旗区人民政府及其负有危险化学品安全生产监督管理职责的部门", "定期开展危险化学品安全风险辨识和评估", "制定危险化学品安全事故应急救援预案", ["明确应急组织体系、职责分工以及应急救援程序和措施"]⟩
theorem rule_7a0f5ab5fc11_40 (x : Record) :
    review check_7a0f5ab5fc11_40 x = .missing ↔ gap check_7a0f5ab5fc11_40 x :=
  missing_iff check_7a0f5ab5fc11_40 x
example : tests check_7a0f5ab5fc11_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文节选
第六条（节选）　市、旗区人民政府应当鼓励和支持城市园林绿化科学研究和成果转化，推广应用绿化先进技术，提高城市园林绿化建设和管理水平。
并列三项任务
-/
def check_0e45be31b32d_6 : Rule := ⟨"市、旗区人民政府", "鼓励和支持城市园林绿化科学研究和成果转化", "推广应用绿化先进技术", ["提高城市园林绿化建设和管理水平"]⟩
theorem rule_0e45be31b32d_6 (x : Record) :
    review check_0e45be31b32d_6 x = .missing ↔ gap check_0e45be31b32d_6 x :=
  missing_iff check_0e45be31b32d_6 x
example : tests check_0e45be31b32d_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第三十五条（节选）　市、旗区人民政府应当推广清洁能源机动车，加快充电站（桩）、加气站、加氢站等基础设施建设。
并列两项任务
-/
def check_b092dfed780c_35 : Rule := ⟨"市、旗区人民政府", "推广清洁能源机动车", "加快充电站（桩）、加气站、加氢站等基础设施建设", []⟩
theorem rule_b092dfed780c_35 (x : Record) :
    review check_b092dfed780c_35 x = .missing ↔ gap check_b092dfed780c_35 x :=
  missing_iff check_b092dfed780c_35 x
example : tests check_b092dfed780c_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第三十八条（节选）　市、旗区人民政府应当加强机动车尾气管理，建设机动车非接触式道路监测平台，建立完善生态环境部门监测、公安机关交通管理部门处罚、交通运输部门监督维修的联合监管机制。
并列三项任务
-/
def check_b092dfed780c_38 : Rule := ⟨"市、旗区人民政府", "加强机动车尾气管理", "建设机动车非接触式道路监测平台", ["建立完善生态环境部门监测、公安机关交通管理部门处罚、交通运输部门监督维修的联合监管机制"]⟩
theorem rule_b092dfed780c_38 (x : Record) :
    review check_b092dfed780c_38 x = .missing ↔ gap check_b092dfed780c_38 x :=
  missing_iff check_b092dfed780c_38 x
example : tests check_b092dfed780c_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第四十七条（节选）　市、旗区人民政府应当采取有利于煤炭清洁利用、能源转化的经济、技术措施，鼓励煤矸石、煤泥、粉煤灰、炉渣、电石灰等优先进行资源综合利用。
并列两项任务
-/
def check_b092dfed780c_47 : Rule := ⟨"市、旗区人民政府", "采取有利于煤炭清洁利用、能源转化的经济、技术措施", "鼓励煤矸石、煤泥、粉煤灰、炉渣、电石灰等优先进行资源综合利用", []⟩
theorem rule_b092dfed780c_47 (x : Record) :
    review check_b092dfed780c_47 x = .missing ↔ gap check_b092dfed780c_47 x :=
  missing_iff check_b092dfed780c_47 x
example : tests check_b092dfed780c_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a057246051480b
原文节选
第二十七条（节选）　市、旗区人民政府应当建立健全政府主导、企业和社会参与、市场化运作、可持续的生态保护补偿机制，落实生态保护补偿资金，加大对重点生态功能区的补偿力度。
并列三项任务
-/
def check_f22cbfba19cb_27 : Rule := ⟨"市、旗区人民政府", "建立健全政府主导、企业和社会参与、市场化运作、可持续的生态保护补偿机制", "落实生态保护补偿资金", ["加大对重点生态功能区的补偿力度"]⟩
theorem rule_f22cbfba19cb_27 (x : Record) :
    review check_f22cbfba19cb_27 x = .missing ↔ gap check_f22cbfba19cb_27 x :=
  missing_iff check_f22cbfba19cb_27 x
example : tests check_f22cbfba19cb_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文节选
第二十九条（节选）　市、旗区人民政府应当加强居民住宅区消防安全管理工作的领导，协调解决消防安全重大问题，建立消防监督检查、火灾隐患核查、违法行为处罚、信息共享等方面的协作机制，组织应急管理、公安、住房和城乡建设、自然资源、市场监督管理等部门和消防救援机构开展消防安全检查。
并列四项任务
-/
def check_15495d608bd7_29 : Rule := ⟨"市、旗区人民政府", "加强居民住宅区消防安全管理工作的领导", "协调解决消防安全重大问题", ["建立消防监督检查、火灾隐患核查、违法行为处罚、信息共享等方面的协作机制", "组织应急管理、公安、住房和城乡建设、自然资源、市场监督管理等部门和消防救援机构开展消防安全检查"]⟩
theorem rule_15495d608bd7_29 (x : Record) :
    review check_15495d608bd7_29 x = .missing ↔ gap check_15495d608bd7_29 x :=
  missing_iff check_15495d608bd7_29 x
example : tests check_15495d608bd7_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第十二条（节选）　市、旗区人民政府司法行政部门应当完善公共法律服务体系，加强公共法律服务平台建设，健全嘎查村（社区）法律顾问制度，鼓励法学专家、律师、公证员、人民调解员等法律工作者开展法治宣传、提供公共法律服务。
并列四项任务
-/
def check_3d709e33ad1e_12 : Rule := ⟨"市、旗区人民政府司法行政部门", "完善公共法律服务体系", "加强公共法律服务平台建设", ["健全嘎查村（社区）法律顾问制度", "鼓励法学专家、律师、公证员、人民调解员等法律工作者开展法治宣传、提供公共法律服务"]⟩
theorem rule_3d709e33ad1e_12 (x : Record) :
    review check_3d709e33ad1e_12 x = .missing ↔ gap check_3d709e33ad1e_12 x :=
  missing_iff check_3d709e33ad1e_12 x
example : tests check_3d709e33ad1e_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第十六条（节选）　国家机关、人民团体、企业事业单位、社会组织和基层群众性自治组织应当加强内部安全保卫工作，建立健全内部安全保卫制度，落实内部安全防范措施。
并列三项任务
-/
def check_3d709e33ad1e_16 : Rule := ⟨"国家机关、人民团体、企业事业单位、社会组织和基层群众性自治组织", "加强内部安全保卫工作", "建立健全内部安全保卫制度", ["落实内部安全防范措施"]⟩
theorem rule_3d709e33ad1e_16 (x : Record) :
    review check_3d709e33ad1e_16 x = .missing ↔ gap check_3d709e33ad1e_16 x :=
  missing_iff check_3d709e33ad1e_16 x
example : tests check_3d709e33ad1e_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第二十一条（节选）　公安机关应当加强警校联动，依法办理校园欺凌违法犯罪案件。
并列两项任务
-/
def check_3d709e33ad1e_21 : Rule := ⟨"公安机关", "加强警校联动", "依法办理校园欺凌违法犯罪案件", []⟩
theorem rule_3d709e33ad1e_21 (x : Record) :
    review check_3d709e33ad1e_21 x = .missing ↔ gap check_3d709e33ad1e_21 x :=
  missing_iff check_3d709e33ad1e_21 x
example : tests check_3d709e33ad1e_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第二十三条（节选）　市、旗区人民政府卫生健康部门应当指导、监督医疗机构做好医疗纠纷的预防和处理工作，引导医患双方依法解决医疗纠纷。
并列两项任务
-/
def check_3d709e33ad1e_23 : Rule := ⟨"市、旗区人民政府卫生健康部门", "指导、监督医疗机构做好医疗纠纷的预防和处理工作", "引导医患双方依法解决医疗纠纷", []⟩
theorem rule_3d709e33ad1e_23 (x : Record) :
    review check_3d709e33ad1e_23 x = .missing ↔ gap check_3d709e33ad1e_23 x :=
  missing_iff check_3d709e33ad1e_23 x
example : tests check_3d709e33ad1e_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第二十八条（节选）　市、旗区人民政府应当建立健全打击治理电信网络诈骗工作协调机制，统筹本行政区域电信网络诈骗打击治理工作。
并列两项任务
-/
def check_3d709e33ad1e_28 : Rule := ⟨"市、旗区人民政府", "建立健全打击治理电信网络诈骗工作协调机制", "统筹本行政区域电信网络诈骗打击治理工作", []⟩
theorem rule_3d709e33ad1e_28 (x : Record) :
    review check_3d709e33ad1e_28 x = .missing ↔ gap check_3d709e33ad1e_28 x :=
  missing_iff check_3d709e33ad1e_28 x
example : tests check_3d709e33ad1e_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第二十九条（节选）　市、旗区人民政府应当建立健全政府统一领导的防范和处置非法集资工作机制，协调解决本行政区域内防范和处置非法集资工作中的重大问题。
并列两项任务
-/
def check_3d709e33ad1e_29 : Rule := ⟨"市、旗区人民政府", "建立健全政府统一领导的防范和处置非法集资工作机制", "协调解决本行政区域内防范和处置非法集资工作中的重大问题", []⟩
theorem rule_3d709e33ad1e_29 (x : Record) :
    review check_3d709e33ad1e_29 x = .missing ↔ gap check_3d709e33ad1e_29 x :=
  missing_iff check_3d709e33ad1e_29 x
example : tests check_3d709e33ad1e_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第三十一条（节选）　网约车、外卖餐饮、物流快递等相关互联网平台、企业应当加强对驾驶员、配送员的安全教育和管理，提高新型风险识别和预警能力。
并列两项任务
-/
def check_3d709e33ad1e_31 : Rule := ⟨"网约车、外卖餐饮、物流快递等相关互联网平台、企业", "加强对驾驶员、配送员的安全教育和管理", "提高新型风险识别和预警能力", []⟩
theorem rule_3d709e33ad1e_31 (x : Record) :
    review check_3d709e33ad1e_31 x = .missing ↔ gap check_3d709e33ad1e_31 x :=
  missing_iff check_3d709e33ad1e_31 x
example : tests check_3d709e33ad1e_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第三十二条（节选）　嘎查村（居）民委员会应当建立健全人民调解委员会，组织人民调解员、社区工作者、法律顾问、志愿者等及时就地排查、化解矛盾纠纷。
并列两项任务
-/
def check_3d709e33ad1e_32 : Rule := ⟨"嘎查村（居）民委员会", "建立健全人民调解委员会", "组织人民调解员、社区工作者、法律顾问、志愿者等及时就地排查、化解矛盾纠纷", []⟩
theorem rule_3d709e33ad1e_32 (x : Record) :
    review check_3d709e33ad1e_32 x = .missing ↔ gap check_3d709e33ad1e_32 x :=
  missing_iff check_3d709e33ad1e_32 x
example : tests check_3d709e33ad1e_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第三十七条（节选）　市、旗区人民政府司法行政部门应当加强对人民调解委员会的指导、规范和保障，推进人民调解队伍建设，提高化解矛盾纠纷效能。
并列三项任务
-/
def check_3d709e33ad1e_37 : Rule := ⟨"市、旗区人民政府司法行政部门", "加强对人民调解委员会的指导、规范和保障", "推进人民调解队伍建设", ["提高化解矛盾纠纷效能"]⟩
theorem rule_3d709e33ad1e_37 (x : Record) :
    review check_3d709e33ad1e_37 x = .missing ↔ gap check_3d709e33ad1e_37 x :=
  missing_iff check_3d709e33ad1e_37 x
example : tests check_3d709e33ad1e_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第四十一条（节选）　市、旗区平安建设组织协调机构应当健全人民法院主办、部门配合、社会参与的执行难综合治理工作格局，推动从源头上解决因执行难产生的矛盾纠纷。
并列两项任务
-/
def check_3d709e33ad1e_41 : Rule := ⟨"市、旗区平安建设组织协调机构", "健全人民法院主办、部门配合、社会参与的执行难综合治理工作格局", "推动从源头上解决因执行难产生的矛盾纠纷", []⟩
theorem rule_3d709e33ad1e_41 (x : Record) :
    review check_3d709e33ad1e_41 x = .missing ↔ gap check_3d709e33ad1e_41 x :=
  missing_iff check_3d709e33ad1e_41 x
example : tests check_3d709e33ad1e_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第六条（节选）　市、旗区人民政府应当加大治理库布其沙漠毛乌素沙地的科技投入，支持开展科学研究、技术推广和成果转化应用，加强专业人才培养和引进，提高科技治沙水平。
并列四项任务
-/
def check_d1405020d9d6_6 : Rule := ⟨"市、旗区人民政府", "加大治理库布其沙漠毛乌素沙地的科技投入", "支持开展科学研究、技术推广和成果转化应用", ["加强专业人才培养和引进", "提高科技治沙水平"]⟩
theorem rule_d1405020d9d6_6 (x : Record) :
    review check_d1405020d9d6_6 x = .missing ↔ gap check_d1405020d9d6_6 x :=
  missing_iff check_d1405020d9d6_6 x
example : tests check_d1405020d9d6_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第二十条（节选）　市、旗区人民政府应当组织相关部门和科研机构，加强无人机飞播治沙、智能机器人治沙、人工增雨、盐碱地改良、水资源集约利用等荒漠化防治关键技术以及抗风沙种苗研发，构建区域荒漠化综合治理技术体系，加大成熟适用技术的推广应用力度。
并列四项任务
-/
def check_d1405020d9d6_20 : Rule := ⟨"市、旗区人民政府", "组织相关部门和科研机构", "加强无人机飞播治沙、智能机器人治沙、人工增雨、盐碱地改良、水资源集约利用等荒漠化防治关键技术以及抗风沙种苗研发", ["构建区域荒漠化综合治理技术体系", "加大成熟适用技术的推广应用力度"]⟩
theorem rule_d1405020d9d6_20 (x : Record) :
    review check_d1405020d9d6_20 x = .missing ↔ gap check_d1405020d9d6_20 x :=
  missing_iff check_d1405020d9d6_20 x
example : tests check_d1405020d9d6_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第二十二条（节选）　市、旗区人民政府应当加强区域联防联治，实行沙漠沙地边缘和腹地、上风口和下风口、沙源区和路径区统筹谋划，构建点线面结合的生态防护网络。
并列三项任务
-/
def check_d1405020d9d6_22 : Rule := ⟨"市、旗区人民政府", "加强区域联防联治", "实行沙漠沙地边缘和腹地、上风口和下风口、沙源区和路径区统筹谋划", ["构建点线面结合的生态防护网络"]⟩
theorem rule_d1405020d9d6_22 (x : Record) :
    review check_d1405020d9d6_22 x = .missing ↔ gap check_d1405020d9d6_22 x :=
  missing_iff check_d1405020d9d6_22 x
example : tests check_d1405020d9d6_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第三十三条（节选）　市、旗区人民政府应当加强林草管理信息化建设，提升库布其沙漠毛乌素沙地治理项目全流程信息化管理能力。
并列两项任务
-/
def check_d1405020d9d6_33 : Rule := ⟨"市、旗区人民政府", "加强林草管理信息化建设", "提升库布其沙漠毛乌素沙地治理项目全流程信息化管理能力", []⟩
theorem rule_d1405020d9d6_33 (x : Record) :
    review check_d1405020d9d6_33 x = .missing ↔ gap check_d1405020d9d6_33 x :=
  missing_iff check_d1405020d9d6_33 x
example : tests check_d1405020d9d6_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文节选
第五条（节选）　市、旗区人民政府应当制定相关政策措施，推动文明行为促进工作与经济社会协调发展。
并列两项任务
-/
def check_23258f84f155_5 : Rule := ⟨"市、旗区人民政府", "制定相关政策措施", "推动文明行为促进工作与经济社会协调发展", []⟩
theorem rule_23258f84f155_5 (x : Record) :
    review check_23258f84f155_5 x = .missing ↔ gap check_23258f84f155_5 x :=
  missing_iff check_23258f84f155_5 x
example : tests check_23258f84f155_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文节选
第三十四条（节选）　市、旗区人民政府及其有关部门应当加强行政执法管理，改进行政执法方式，规范执法行为，推进文明执法，提高执法效能。
并列五项任务
-/
def check_23258f84f155_34 : Rule := ⟨"市、旗区人民政府及其有关部门", "加强行政执法管理", "改进行政执法方式", ["规范执法行为", "推进文明执法", "提高执法效能"]⟩
theorem rule_23258f84f155_34 (x : Record) :
    review check_23258f84f155_34 x = .missing ↔ gap check_23258f84f155_34 x :=
  missing_iff check_23258f84f155_34 x
example : tests check_23258f84f155_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文节选
第三十五条（节选）　市、旗区人民政府应当加强社会信用体系建设，建立公共信用信息平台，制定统一的信用信息采集和分类管理标准。
并列三项任务
-/
def check_23258f84f155_35 : Rule := ⟨"市、旗区人民政府", "加强社会信用体系建设", "建立公共信用信息平台", ["制定统一的信用信息采集和分类管理标准"]⟩
theorem rule_23258f84f155_35 (x : Record) :
    review check_23258f84f155_35 x = .missing ↔ gap check_23258f84f155_35 x :=
  missing_iff check_23258f84f155_35 x
example : tests check_23258f84f155_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第十一条（节选）　市、旗区人民政府应当推进智能网联汽车企业梯度培育，支持高新技术企业、科技型中小企业、专精特新中小企业发展，引进培育智能网联汽车产业链核心企业、整车企业、系统解决方案企业以及零部件企业，推动其制造、研发、采购、结算等业务落户。
并列四项任务
-/
def check_f34818534d4b_11 : Rule := ⟨"市、旗区人民政府", "推进智能网联汽车企业梯度培育", "支持高新技术企业、科技型中小企业、专精特新中小企业发展", ["引进培育智能网联汽车产业链核心企业、整车企业、系统解决方案企业以及零部件企业", "推动其制造、研发、采购、结算等业务落户"]⟩
theorem rule_f34818534d4b_11 (x : Record) :
    review check_f34818534d4b_11 x = .missing ↔ gap check_f34818534d4b_11 x :=
  missing_iff check_f34818534d4b_11 x
example : tests check_f34818534d4b_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第十四条（节选）　市、旗区人民政府应当支持智能网联重型载货汽车企业探索独立运营、租赁经营、多方联营、虚拟司机软件服务等创新运营模式，推进智能网联重型载货汽车产业快速发展。
并列两项任务
-/
def check_f34818534d4b_14 : Rule := ⟨"市、旗区人民政府", "支持智能网联重型载货汽车企业探索独立运营、租赁经营、多方联营、虚拟司机软件服务等创新运营模式", "推进智能网联重型载货汽车产业快速发展", []⟩
theorem rule_f34818534d4b_14 (x : Record) :
    review check_f34818534d4b_14 x = .missing ↔ gap check_f34818534d4b_14 x :=
  missing_iff check_f34818534d4b_14 x
example : tests check_f34818534d4b_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第十七条（节选）　市、旗区人民政府应当鼓励智能网联汽车领域国内外交流与合作，支持举办智能网联汽车产业研讨、展会、赛事、交流等活动，推动与其他城市相关产业、基础设施、应用、数据、标准等互联互通、共认共享，促进智能网联汽车创新活动多场景、跨区域应用。
并列四项任务
-/
def check_f34818534d4b_17 : Rule := ⟨"市、旗区人民政府", "鼓励智能网联汽车领域国内外交流与合作", "支持举办智能网联汽车产业研讨、展会、赛事、交流等活动", ["推动与其他城市相关产业、基础设施、应用、数据、标准等互联互通、共认共享", "促进智能网联汽车创新活动多场景、跨区域应用"]⟩
theorem rule_f34818534d4b_17 (x : Record) :
    review check_f34818534d4b_17 x = .missing ↔ gap check_f34818534d4b_17 x :=
  missing_iff check_f34818534d4b_17 x
example : tests check_f34818534d4b_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第十八条（节选）　市、旗区人民政府应当统筹建设智能网联汽车以及功能型无人车通用的通信设施、感知设施、计算设施等基础设施，推进智能网联汽车基础设施建设与新型智慧城市基础设施建设衔接融合；
并列两项任务
-/
def check_f34818534d4b_18 : Rule := ⟨"市、旗区人民政府", "统筹建设智能网联汽车以及功能型无人车通用的通信设施、感知设施、计算设施等基础设施", "推进智能网联汽车基础设施建设与新型智慧城市基础设施建设衔接融合", []⟩
theorem rule_f34818534d4b_18 (x : Record) :
    review check_f34818534d4b_18 x = .missing ↔ gap check_f34818534d4b_18 x :=
  missing_iff check_f34818534d4b_18 x
example : tests check_f34818534d4b_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第三十二条（节选）　市、旗区人民政府应当建立健全智能网联汽车以及功能型无人车安全保障体系，加强车辆运行、网络、数据、个人信息等安全管理和保护。
并列两项任务
-/
def check_f34818534d4b_32 : Rule := ⟨"市、旗区人民政府", "建立健全智能网联汽车以及功能型无人车安全保障体系", "加强车辆运行、网络、数据、个人信息等安全管理和保护", []⟩
theorem rule_f34818534d4b_32 (x : Record) :
    review check_f34818534d4b_32 x = .missing ↔ gap check_f34818534d4b_32 x :=
  missing_iff check_f34818534d4b_32 x
example : tests check_f34818534d4b_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea
原文节选
第十四条（节选）　市、旗区人民政府应当建立政府、金融机构、民营经济组织三方会商协调机制，研究、协调和解决民营经济组织融资问题。
并列两项任务
-/
def check_031a5ec38e46_14 : Rule := ⟨"市、旗区人民政府", "建立政府、金融机构、民营经济组织三方会商协调机制", "研究、协调和解决民营经济组织融资问题", []⟩
theorem rule_031a5ec38e46_14 (x : Record) :
    review check_031a5ec38e46_14 x = .missing ↔ gap check_031a5ec38e46_14 x :=
  missing_iff check_031a5ec38e46_14 x
example : tests check_031a5ec38e46_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea
原文节选
第十八条（节选）　市、旗区人民政府及其相关部门应当加强民营经济组织权益保护，完善民营经济组织权益保护机制，依法保护民营经济组织的财产权、经营权、公平竞争权以及民营经济组织负责人的人身权等合法权益。
并列三项任务
-/
def check_031a5ec38e46_18 : Rule := ⟨"市、旗区人民政府及其相关部门", "加强民营经济组织权益保护", "完善民营经济组织权益保护机制", ["依法保护民营经济组织的财产权、经营权、公平竞争权以及民营经济组织负责人的人身权等合法权益"]⟩
theorem rule_031a5ec38e46_18 (x : Record) :
    review check_031a5ec38e46_18 x = .missing ↔ gap check_031a5ec38e46_18 x :=
  missing_iff check_031a5ec38e46_18 x
example : tests check_031a5ec38e46_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea
原文节选
第二十六条（节选）　市、旗区人民政府应当建立健全涉企政策跟踪落实制度，采取催办督办、组织协调、情况反馈等措施督促政策落实。
并列两项任务
-/
def check_031a5ec38e46_26 : Rule := ⟨"市、旗区人民政府", "建立健全涉企政策跟踪落实制度", "采取催办督办、组织协调、情况反馈等措施督促政策落实", []⟩
theorem rule_031a5ec38e46_26 (x : Record) :
    review check_031a5ec38e46_26 x = .missing ↔ gap check_031a5ec38e46_26 x :=
  missing_iff check_031a5ec38e46_26 x
example : tests check_031a5ec38e46_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea
原文节选
第二十九条（节选）　市、旗区人民政府应当加快社会信用体系建设，建立完善守信联合激励和失信联合惩戒制度，构建以信用监管为基础的新型监管机制。
并列三项任务
-/
def check_031a5ec38e46_29 : Rule := ⟨"市、旗区人民政府", "加快社会信用体系建设", "建立完善守信联合激励和失信联合惩戒制度", ["构建以信用监管为基础的新型监管机制"]⟩
theorem rule_031a5ec38e46_29 (x : Record) :
    review check_031a5ec38e46_29 x = .missing ↔ gap check_031a5ec38e46_29 x :=
  missing_iff check_031a5ec38e46_29 x
example : tests check_031a5ec38e46_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第七条（节选）　市、旗区人民政府应当加强基本水情和水资源节约保护的宣传教育，提高公民节约、保护水资源意识。
并列两项任务
-/
def check_50b22565abb8_7 : Rule := ⟨"市、旗区人民政府", "加强基本水情和水资源节约保护的宣传教育", "提高公民节约、保护水资源意识", []⟩
theorem rule_50b22565abb8_7 (x : Record) :
    review check_50b22565abb8_7 x = .missing ↔ gap check_50b22565abb8_7 x :=
  missing_iff check_50b22565abb8_7 x
example : tests check_50b22565abb8_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第三十一条（节选）　市、旗区人民政府应当统筹开发利用非常规水，增加供水、减少排污，优化水资源配置体系，提高水资源利用效率。
并列四项任务
-/
def check_50b22565abb8_31 : Rule := ⟨"市、旗区人民政府", "统筹开发利用非常规水", "增加供水、减少排污", ["优化水资源配置体系", "提高水资源利用效率"]⟩
theorem rule_50b22565abb8_31 (x : Record) :
    review check_50b22565abb8_31 x = .missing ↔ gap check_50b22565abb8_31 x :=
  missing_iff check_50b22565abb8_31 x
example : tests check_50b22565abb8_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第三十八条（节选）　市、旗区人民政府应当加强对节约用水工作的领导，建立健全节水长效机制，推进节水型社会建设。
并列三项任务
-/
def check_50b22565abb8_38 : Rule := ⟨"市、旗区人民政府", "加强对节约用水工作的领导", "建立健全节水长效机制", ["推进节水型社会建设"]⟩
theorem rule_50b22565abb8_38 (x : Record) :
    review check_50b22565abb8_38 x = .missing ↔ gap check_50b22565abb8_38 x :=
  missing_iff check_50b22565abb8_38 x
example : tests check_50b22565abb8_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3de1c12563
原文节选
第六条（节选）　市、旗区人民政府应当建立多元化海绵城市建设投融资机制，吸引社会资本参与海绵城市建设。
并列两项任务
-/
def check_3c3d3079b2da_6 : Rule := ⟨"市、旗区人民政府", "建立多元化海绵城市建设投融资机制", "吸引社会资本参与海绵城市建设", []⟩
theorem rule_3c3d3079b2da_6 (x : Record) :
    review check_3c3d3079b2da_6 x = .missing ↔ gap check_3c3d3079b2da_6 x :=
  missing_iff check_3c3d3079b2da_6 x
example : tests check_3c3d3079b2da_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第六条（节选）　市、旗区人民政府应当建立生态环境保护财政投入机制，保障各类生态环境保护经费足额列入年度财政预算。
并列两项任务
-/
def check_acf0f3999ed2_6 : Rule := ⟨"市、旗区人民政府", "建立生态环境保护财政投入机制", "保障各类生态环境保护经费足额列入年度财政预算", []⟩
theorem rule_acf0f3999ed2_6 (x : Record) :
    review check_acf0f3999ed2_6 x = .missing ↔ gap check_acf0f3999ed2_6 x :=
  missing_iff check_acf0f3999ed2_6 x
example : tests check_acf0f3999ed2_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第十九条（节选）　市、旗区人民政府应当建立健全生态环境应急处置机制，完善突发生态环境事件应急预案，建立健全跨部门、跨区域生态环境应急协调联动机制，提高生态环境事件防范和应急处置能力。
并列四项任务
-/
def check_acf0f3999ed2_19 : Rule := ⟨"市、旗区人民政府", "建立健全生态环境应急处置机制", "完善突发生态环境事件应急预案", ["建立健全跨部门、跨区域生态环境应急协调联动机制", "提高生态环境事件防范和应急处置能力"]⟩
theorem rule_acf0f3999ed2_19 (x : Record) :
    review check_acf0f3999ed2_19 x = .missing ↔ gap check_acf0f3999ed2_19 x :=
  missing_iff check_acf0f3999ed2_19 x
example : tests check_acf0f3999ed2_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市阿尔巴斯绒山羊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f609315e05128
原文节选
第七条（节选）　市、有关旗区人民政府应当建立阿尔巴斯绒山羊遗传资源保护管理责任制和公众参与的遗传资源保护监管联动机制，实行严格的遗传资源保护制度。
并列两项任务
-/
def check_64b1d751ff19_7 : Rule := ⟨"市、有关旗区人民政府", "建立阿尔巴斯绒山羊遗传资源保护管理责任制和公众参与的遗传资源保护监管联动机制", "实行严格的遗传资源保护制度", []⟩
theorem rule_64b1d751ff19_7 (x : Record) :
    review check_64b1d751ff19_7 x = .missing ↔ gap check_64b1d751ff19_7 x :=
  missing_iff check_64b1d751ff19_7 x
example : tests check_64b1d751ff19_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市阿尔巴斯绒山羊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f609315e05128
原文节选
第十三条（节选）　市、有关旗区人民政府应当建设阿尔巴斯绒山羊遗传资源保护、利用技术创新平台，构建创新联合体，促进科技成果转化，完善良种繁育体系。
并列四项任务
-/
def check_64b1d751ff19_13 : Rule := ⟨"市、有关旗区人民政府", "建设阿尔巴斯绒山羊遗传资源保护、利用技术创新平台", "构建创新联合体", ["促进科技成果转化", "完善良种繁育体系"]⟩
theorem rule_64b1d751ff19_13 (x : Record) :
    review check_64b1d751ff19_13 x = .missing ↔ gap check_64b1d751ff19_13 x :=
  missing_iff check_64b1d751ff19_13 x
example : tests check_64b1d751ff19_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市阿尔巴斯绒山羊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f609315e05128
原文节选
第十八条（节选）　市、有关旗区人民政府应当实施阿尔巴斯绒山羊提质工程，制定原绒分级补贴政策，健全优质优价机制，促进羊绒产业健康发展。
并列四项任务
-/
def check_64b1d751ff19_18 : Rule := ⟨"市、有关旗区人民政府", "实施阿尔巴斯绒山羊提质工程", "制定原绒分级补贴政策", ["健全优质优价机制", "促进羊绒产业健康发展"]⟩
theorem rule_64b1d751ff19_18 (x : Record) :
    review check_64b1d751ff19_18 x = .missing ↔ gap check_64b1d751ff19_18 x :=
  missing_iff check_64b1d751ff19_18 x
example : tests check_64b1d751ff19_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市阿尔巴斯绒山羊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f609315e05128
原文节选
第二十二条（节选）　市、有关旗区人民政府应当引导阿尔巴斯绒山羊生产经营者通过股份合作、信贷担保、技术支持等方式建立利益联结机制，提高阿尔巴斯绒山羊遗传资源保护、利用和产业发展能力。
并列两项任务
-/
def check_64b1d751ff19_22 : Rule := ⟨"市、有关旗区人民政府", "引导阿尔巴斯绒山羊生产经营者通过股份合作、信贷担保、技术支持等方式建立利益联结机制", "提高阿尔巴斯绒山羊遗传资源保护、利用和产业发展能力", []⟩
theorem rule_64b1d751ff19_22 (x : Record) :
    review check_64b1d751ff19_22 x = .missing ↔ gap check_64b1d751ff19_22 x :=
  missing_iff check_64b1d751ff19_22 x
example : tests check_64b1d751ff19_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市阿尔巴斯绒山羊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f609315e05128
原文节选
第二十三条（节选）　市、有关旗区人民政府应当加大对阿尔巴斯绒山羊遗传资源保护和产业发展的金融扶持力度，建立多元化融资渠道，引导各类金融机构增加对阿尔巴斯绒山羊产业项目的信贷投入，鼓励社会资本投资相关产业。
并列四项任务
-/
def check_64b1d751ff19_23 : Rule := ⟨"市、有关旗区人民政府", "加大对阿尔巴斯绒山羊遗传资源保护和产业发展的金融扶持力度", "建立多元化融资渠道", ["引导各类金融机构增加对阿尔巴斯绒山羊产业项目的信贷投入", "鼓励社会资本投资相关产业"]⟩
theorem rule_64b1d751ff19_23 (x : Record) :
    review check_64b1d751ff19_23 x = .missing ↔ gap check_64b1d751ff19_23 x :=
  missing_iff check_64b1d751ff19_23 x
example : tests check_64b1d751ff19_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb
原文节选
第六条（节选）　市、旗区人民政府及其生态环境、水行政主管等部门应当组织开展集中式饮用水水源保护宣传教育，提高公众的饮用水水源保护意识。
并列两项任务
-/
def check_97982fe04933_6 : Rule := ⟨"市、旗区人民政府及其生态环境、水行政主管等部门", "组织开展集中式饮用水水源保护宣传教育", "提高公众的饮用水水源保护意识", []⟩
theorem rule_97982fe04933_6 (x : Record) :
    review check_97982fe04933_6 x = .missing ↔ gap check_97982fe04933_6 x :=
  missing_iff check_97982fe04933_6 x
example : tests check_97982fe04933_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb
原文节选
第二十三条（节选）　市、旗区人民政府应当组织制定集中式饮用水安全突发事件应急预案，提高对集中式饮用水安全突发事件的防范和处理能力。
并列两项任务
-/
def check_97982fe04933_23 : Rule := ⟨"市、旗区人民政府", "组织制定集中式饮用水安全突发事件应急预案", "提高对集中式饮用水安全突发事件的防范和处理能力", []⟩
theorem rule_97982fe04933_23 (x : Record) :
    review check_97982fe04933_23 x = .missing ↔ gap check_97982fe04933_23 x :=
  missing_iff check_97982fe04933_23 x
example : tests check_97982fe04933_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文节选
第二十六条（节选）　市、旗区人民政府及其有关部门应当加强黄河河道管理范围内农药、化肥等农业投入品使用总量控制、使用指导和技术服务，加强对农业污染源的监测预警。
并列两项任务
-/
def check_149fc2916d13_26 : Rule := ⟨"市、旗区人民政府及其有关部门", "加强黄河河道管理范围内农药、化肥等农业投入品使用总量控制、使用指导和技术服务", "加强对农业污染源的监测预警", []⟩
theorem rule_149fc2916d13_26 (x : Record) :
    review check_149fc2916d13_26 x = .missing ↔ gap check_149fc2916d13_26 x :=
  missing_iff check_149fc2916d13_26 x
example : tests check_149fc2916d13_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
