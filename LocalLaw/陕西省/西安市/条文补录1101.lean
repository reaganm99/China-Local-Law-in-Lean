import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《西安市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf3943a55
原文节选
第八条（节选）　市、区县教育行政部门应当加强对学校的管理，制定学生安全保护的有关规定，指导学校落实预防学生伤害事故的有关措施，指导、协助学生伤害事故的处理。
并列四项任务
-/
def check_143a44566586_8 : Rule := ⟨"市、区县教育行政部门", "加强对学校的管理", "制定学生安全保护的有关规定", ["指导学校落实预防学生伤害事故的有关措施", "指导、协助学生伤害事故的处理"]⟩
theorem rule_143a44566586_8 (x : Record) :
    review check_143a44566586_8 x = .missing ↔ gap check_143a44566586_8 x :=
  missing_iff check_143a44566586_8 x
example : tests check_143a44566586_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市中等职业技术教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00
原文节选
第二十四条（节选）　教育行政部门、人力资源和社会保障行政部门、中等职业教育机构应当加强中等职业教育经费的管理，接受财政、审计、市场监管部门的监督。
并列两项任务
-/
def check_ab9b3469abc2_24 : Rule := ⟨"教育行政部门、人力资源和社会保障行政部门、中等职业教育机构", "加强中等职业教育经费的管理", "接受财政、审计、市场监管部门的监督", []⟩
theorem rule_ab9b3469abc2_24 (x : Record) :
    review check_ab9b3469abc2_24 x = .missing ↔ gap check_ab9b3469abc2_24 x :=
  missing_iff check_ab9b3469abc2_24 x
example : tests check_ab9b3469abc2_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第四条（节选）　市、区县人民政府应当建立保护消费者权益办公会议制度，组织、协调、督促有关部门做好保护消费者合法权益工作。
并列两项任务
-/
def check_7193f0a2cdcc_4 : Rule := ⟨"市、区县人民政府", "建立保护消费者权益办公会议制度", "组织、协调、督促有关部门做好保护消费者合法权益工作", []⟩
theorem rule_7193f0a2cdcc_4 (x : Record) :
    review check_7193f0a2cdcc_4 x = .missing ↔ gap check_7193f0a2cdcc_4 x :=
  missing_iff check_7193f0a2cdcc_4 x
example : tests check_7193f0a2cdcc_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第五十五条（节选）　市、区县人民政府及交通运输主管部门和运营企业应当建立公共汽车客运从业人员工资保障机制和工资正常增长机制，保障其收入与经济社会发展水平相适应。
并列两项任务
-/
def check_deb1de553f84_55 : Rule := ⟨"市、区县人民政府及交通运输主管部门和运营企业", "建立公共汽车客运从业人员工资保障机制和工资正常增长机制", "保障其收入与经济社会发展水平相适应", []⟩
theorem rule_deb1de553f84_55 (x : Record) :
    review check_deb1de553f84_55 x = .missing ↔ gap check_deb1de553f84_55 x :=
  missing_iff check_deb1de553f84_55 x
example : tests check_deb1de553f84_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第二十四条（节选）　市、区县人民政府应当加强卫生、文化、教育、体育等设施与养老服务设施的功能衔接，发挥公共服务设施的养老服务作用。
并列两项任务
-/
def check_9d9c457ca49c_24 : Rule := ⟨"市、区县人民政府", "加强卫生、文化、教育、体育等设施与养老服务设施的功能衔接", "发挥公共服务设施的养老服务作用", []⟩
theorem rule_9d9c457ca49c_24 (x : Record) :
    review check_9d9c457ca49c_24 x = .missing ↔ gap check_9d9c457ca49c_24 x :=
  missing_iff check_9d9c457ca49c_24 x
example : tests check_9d9c457ca49c_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第五十二条（节选）　市、区县人民政府及其有关部门应当加强养老服务专业人才规划建设，建立健全教育和培训机制。
并列两项任务
-/
def check_9d9c457ca49c_52 : Rule := ⟨"市、区县人民政府及其有关部门", "加强养老服务专业人才规划建设", "建立健全教育和培训机制", []⟩
theorem rule_9d9c457ca49c_52 (x : Record) :
    review check_9d9c457ca49c_52 x = .missing ↔ gap check_9d9c457ca49c_52 x :=
  missing_iff check_9d9c457ca49c_52 x
example : tests check_9d9c457ca49c_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第六十一条（节选）　市、区县人民政府应当建立养老服务信息平台，整合养老服务需求和养老服务资源供给，推进与户籍、医疗、社会保险、社会救助等信息资源对接。
并列三项任务
-/
def check_9d9c457ca49c_61 : Rule := ⟨"市、区县人民政府", "建立养老服务信息平台", "整合养老服务需求和养老服务资源供给", ["推进与户籍、医疗、社会保险、社会救助等信息资源对接"]⟩
theorem rule_9d9c457ca49c_61 (x : Record) :
    review check_9d9c457ca49c_61 x = .missing ↔ gap check_9d9c457ca49c_61 x :=
  missing_iff check_9d9c457ca49c_61 x
example : tests check_9d9c457ca49c_61 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第六十二条（节选）　市、区县人民政府应当建立志愿服务激励和登记机制，鼓励支持社会组织、企业和个人参加养老服务的志愿活动。
并列两项任务
-/
def check_9d9c457ca49c_62 : Rule := ⟨"市、区县人民政府", "建立志愿服务激励和登记机制", "鼓励支持社会组织、企业和个人参加养老服务的志愿活动", []⟩
theorem rule_9d9c457ca49c_62 (x : Record) :
    review check_9d9c457ca49c_62 x = .missing ↔ gap check_9d9c457ca49c_62 x :=
  missing_iff check_9d9c457ca49c_62 x
example : tests check_9d9c457ca49c_62 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第六十四条（节选）　市、区县人民政府应当加强对本行政区域养老服务工作的管理与监督，制定相关政策，建立多部门联合监管机制。
并列三项任务
-/
def check_9d9c457ca49c_64 : Rule := ⟨"市、区县人民政府", "加强对本行政区域养老服务工作的管理与监督", "制定相关政策", ["建立多部门联合监管机制"]⟩
theorem rule_9d9c457ca49c_64 (x : Record) :
    review check_9d9c457ca49c_64 x = .missing ↔ gap check_9d9c457ca49c_64 x :=
  missing_iff check_9d9c457ca49c_64 x
example : tests check_9d9c457ca49c_64 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61
原文节选
第五条（节选）　市、区县人民政府应当加强对反餐饮浪费工作的领导，督促有关部门履行反餐饮浪费监督管理职责，建立健全工作机制，制定完善工作措施，加强监督管理，统筹推进反餐饮浪费工作。
并列六项任务
-/
def check_c8d13dc5f9ba_5 : Rule := ⟨"市、区县人民政府", "加强对反餐饮浪费工作的领导", "督促有关部门履行反餐饮浪费监督管理职责", ["建立健全工作机制", "制定完善工作措施", "加强监督管理", "统筹推进反餐饮浪费工作"]⟩
theorem rule_c8d13dc5f9ba_5 (x : Record) :
    review check_c8d13dc5f9ba_5 x = .missing ↔ gap check_c8d13dc5f9ba_5 x :=
  missing_iff check_c8d13dc5f9ba_5 x
example : tests check_c8d13dc5f9ba_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61
原文节选
第九条（节选）　消费者协会和其他消费者组织应当倡导绿色节约的餐饮消费方式，加强反餐饮浪费宣传教育，引导形成自觉抵制浪费的消费习惯。
并列三项任务
-/
def check_c8d13dc5f9ba_9 : Rule := ⟨"消费者协会和其他消费者组织", "倡导绿色节约的餐饮消费方式", "加强反餐饮浪费宣传教育", ["引导形成自觉抵制浪费的消费习惯"]⟩
theorem rule_c8d13dc5f9ba_9 (x : Record) :
    review check_c8d13dc5f9ba_9 x = .missing ↔ gap check_c8d13dc5f9ba_9 x :=
  missing_iff check_c8d13dc5f9ba_9 x
example : tests check_c8d13dc5f9ba_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市地下水条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d40d5fa282b
原文节选
第九条（节选）　水行政主管部门和其他有关部门应当公布投诉举报方式，及时处理投诉举报。
并列两项任务
-/
def check_c565a1d273ee_9 : Rule := ⟨"水行政主管部门和其他有关部门", "公布投诉举报方式", "及时处理投诉举报", []⟩
theorem rule_c565a1d273ee_9 (x : Record) :
    review check_c565a1d273ee_9 x = .missing ↔ gap check_c565a1d273ee_9 x :=
  missing_iff check_c565a1d273ee_9 x
example : tests check_c565a1d273ee_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第五条（节选）　市人民代表大会及其常务委员会应当加强对地方立法工作的组织协调，发挥在地方立法工作中的主导作用。
并列两项任务
-/
def check_3c64ec771c33_5 : Rule := ⟨"市人民代表大会及其常务委员会", "加强对地方立法工作的组织协调", "发挥在地方立法工作中的主导作用", []⟩
theorem rule_3c64ec771c33_5 (x : Record) :
    review check_3c64ec771c33_5 x = .missing ↔ gap check_3c64ec771c33_5 x :=
  missing_iff check_3c64ec771c33_5 x
example : tests check_3c64ec771c33_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文节选
第五条（节选）　市、区县人民政府应当加强对综合管廊工作的组织领导，建立协调机制，研究解决建设管理中的重大问题。
并列三项任务
-/
def check_917b78c19c03_5 : Rule := ⟨"市、区县人民政府", "加强对综合管廊工作的组织领导", "建立协调机制", ["研究解决建设管理中的重大问题"]⟩
theorem rule_917b78c19c03_5 (x : Record) :
    review check_917b78c19c03_5 x = .missing ↔ gap check_917b78c19c03_5 x :=
  missing_iff check_917b78c19c03_5 x
example : tests check_917b78c19c03_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第八条（节选）　房屋使用安全行政主管部门、开发区管理委员会、新闻媒体、物业服务企业等单位应当采取多种形式开展宣传教育，普及房屋使用安全法律、法规和知识，提高公众安全意识。
并列三项任务
-/
def check_6308d9e71cf0_8 : Rule := ⟨"房屋使用安全行政主管部门、开发区管理委员会、新闻媒体、物业服务企业等单位", "采取多种形式开展宣传教育", "普及房屋使用安全法律、法规和知识", ["提高公众安全意识"]⟩
theorem rule_6308d9e71cf0_8 (x : Record) :
    review check_6308d9e71cf0_8 x = .missing ↔ gap check_6308d9e71cf0_8 x :=
  missing_iff check_6308d9e71cf0_8 x
example : tests check_6308d9e71cf0_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第六条（节选）　市、区县人民政府应当加大公共财政的投入，加快城市污水处理和再生水利用公共管网的建设。
并列两项任务
-/
def check_c71cad8116bb_6 : Rule := ⟨"市、区县人民政府", "加大公共财政的投入", "加快城市污水处理和再生水利用公共管网的建设", []⟩
theorem rule_c71cad8116bb_6 (x : Record) :
    review check_c71cad8116bb_6 x = .missing ↔ gap check_c71cad8116bb_6 x :=
  missing_iff check_c71cad8116bb_6 x
example : tests check_c71cad8116bb_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文节选
第七条（节选）　公民、法人和其他组织应当支持、配合城管执法，协助城管执法人员依法行使职权。
并列两项任务
-/
def check_48651fa8bb4e_7 : Rule := ⟨"公民、法人和其他组织", "支持、配合城管执法", "协助城管执法人员依法行使职权", []⟩
theorem rule_48651fa8bb4e_7 (x : Record) :
    review check_48651fa8bb4e_7 x = .missing ↔ gap check_48651fa8bb4e_7 x :=
  missing_iff check_48651fa8bb4e_7 x
example : tests check_48651fa8bb4e_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文节选
第十四条（节选）　城管执法部门应当建立和完善日常巡查制度，及时制止和查处违反城市管理法律、法规、规章规定的行为。
并列两项任务
-/
def check_48651fa8bb4e_14 : Rule := ⟨"城管执法部门", "建立和完善日常巡查制度", "及时制止和查处违反城市管理法律、法规、规章规定的行为", []⟩
theorem rule_48651fa8bb4e_14 (x : Record) :
    review check_48651fa8bb4e_14 x = .missing ↔ gap check_48651fa8bb4e_14 x :=
  missing_iff check_48651fa8bb4e_14 x
example : tests check_48651fa8bb4e_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文节选
第二十九条（节选）　市、区县人民政府应当建立健全城管执法协调机制，协调解决城管执法工作中的重大事项。
并列两项任务
-/
def check_48651fa8bb4e_29 : Rule := ⟨"市、区县人民政府", "建立健全城管执法协调机制", "协调解决城管执法工作中的重大事项", []⟩
theorem rule_48651fa8bb4e_29 (x : Record) :
    review check_48651fa8bb4e_29 x = .missing ↔ gap check_48651fa8bb4e_29 x :=
  missing_iff check_48651fa8bb4e_29 x
example : tests check_48651fa8bb4e_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第四条（节选）　市、区县人民政府应当加强对城市绿化工作的领导，组织开展全民义务植树等多种形式的城市绿化活动。
并列两项任务
-/
def check_b6800c02fabb_4 : Rule := ⟨"市、区县人民政府", "加强对城市绿化工作的领导", "组织开展全民义务植树等多种形式的城市绿化活动", []⟩
theorem rule_b6800c02fabb_4 (x : Record) :
    review check_b6800c02fabb_4 x = .missing ↔ gap check_b6800c02fabb_4 x :=
  missing_iff check_b6800c02fabb_4 x
example : tests check_b6800c02fabb_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第七条（节选）　公民、法人及其他社会组织应当支持城市轨道交通发展，保护城市轨道交通设施，维护城市轨道交通安全运营秩序。
并列三项任务
-/
def check_8b2372de0ece_7 : Rule := ⟨"公民、法人及其他社会组织", "支持城市轨道交通发展", "保护城市轨道交通设施", ["维护城市轨道交通安全运营秩序"]⟩
theorem rule_8b2372de0ece_7 (x : Record) :
    review check_8b2372de0ece_7 x = .missing ↔ gap check_8b2372de0ece_7 x :=
  missing_iff check_8b2372de0ece_7 x
example : tests check_8b2372de0ece_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第八条（节选）　市、区县人民政府和开发区管理委员会应当鼓励和支持开展大气污染成因、治理技术和防治对策的研究，推动技术成果转化应用。
并列两项任务
-/
def check_cb6296618fdc_8 : Rule := ⟨"市、区县人民政府和开发区管理委员会", "鼓励和支持开展大气污染成因、治理技术和防治对策的研究", "推动技术成果转化应用", []⟩
theorem rule_cb6296618fdc_8 (x : Record) :
    review check_cb6296618fdc_8 x = .missing ↔ gap check_cb6296618fdc_8 x :=
  missing_iff check_cb6296618fdc_8 x
example : tests check_cb6296618fdc_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第三十八条（节选）　市、区县人民政府和开发区管理委员会应当调整能源结构，落实清洁能源发展政策措施，推进清洁能源基础设施的建设和使用，提高清洁能源供给能力。
并列四项任务
-/
def check_cb6296618fdc_38 : Rule := ⟨"市、区县人民政府和开发区管理委员会", "调整能源结构", "落实清洁能源发展政策措施", ["推进清洁能源基础设施的建设和使用", "提高清洁能源供给能力"]⟩
theorem rule_cb6296618fdc_38 (x : Record) :
    review check_cb6296618fdc_38 x = .missing ↔ gap check_cb6296618fdc_38 x :=
  missing_iff check_cb6296618fdc_38 x
example : tests check_cb6296618fdc_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第四十四条（节选）　市、区县人民政府和开发区管理委员会应当发展循环经济，推进清洁生产，实施污染企业搬迁、升级改造，引导工业企业入驻工业园区。
并列四项任务
-/
def check_cb6296618fdc_44 : Rule := ⟨"市、区县人民政府和开发区管理委员会", "发展循环经济", "推进清洁生产", ["实施污染企业搬迁、升级改造", "引导工业企业入驻工业园区"]⟩
theorem rule_cb6296618fdc_44 (x : Record) :
    review check_cb6296618fdc_44 x = .missing ↔ gap check_cb6296618fdc_44 x :=
  missing_iff check_cb6296618fdc_44 x
example : tests check_cb6296618fdc_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市居民住宅区消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cf4cb8fd265be
原文节选
第二十三条（节选）　市、区县人民政府应当加强农村居民居住区域公共消防设施建设，改善消防条件，提高农村消防安全水平。
并列三项任务
-/
def check_077758eb21d3_23 : Rule := ⟨"市、区县人民政府", "加强农村居民居住区域公共消防设施建设", "改善消防条件", ["提高农村消防安全水平"]⟩
theorem rule_077758eb21d3_23 (x : Record) :
    review check_077758eb21d3_23 x = .missing ↔ gap check_077758eb21d3_23 x :=
  missing_iff check_077758eb21d3_23 x
example : tests check_077758eb21d3_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第七条（节选）　市、区县人民政府应当加强爱护市政工程设施的宣传教育，提高市民爱护市政工程设施的意识。
并列两项任务
-/
def check_138cc67b1861_7 : Rule := ⟨"市、区县人民政府", "加强爱护市政工程设施的宣传教育", "提高市民爱护市政工程设施的意识", []⟩
theorem rule_138cc67b1861_7 (x : Record) :
    review check_138cc67b1861_7 x = .missing ↔ gap check_138cc67b1861_7 x :=
  missing_iff check_138cc67b1861_7 x
example : tests check_138cc67b1861_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第八条（节选）　市、区县人民政府应当组织资源规划、住建、城管、水行政等部门根据城市国土空间总体规划，编制城市道路、桥涵和排水、防洪、照明等市政工程设施专项规划。
并列两项任务
-/
def check_138cc67b1861_8 : Rule := ⟨"市、区县人民政府", "组织资源规划、住建、城管、水行政等部门根据城市国土空间总体规划", "编制城市道路、桥涵和排水、防洪、照明等市政工程设施专项规划", []⟩
theorem rule_138cc67b1861_8 (x : Record) :
    review check_138cc67b1861_8 x = .missing ↔ gap check_138cc67b1861_8 x :=
  missing_iff check_138cc67b1861_8 x
example : tests check_138cc67b1861_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第二十九条（节选）　市、区县人民政府和开发区管理委员会应当积极开展社会主义核心价值观、中华优秀传统文化、社会公德、职业道德、家庭美德、个人品德以及法律法规等宣传教育，引导公民养成文明行为习惯。
并列两项任务
-/
def check_b941546247ee_29 : Rule := ⟨"市、区县人民政府和开发区管理委员会", "积极开展社会主义核心价值观、中华优秀传统文化、社会公德、职业道德、家庭美德、个人品德以及法律法规等宣传教育", "引导公民养成文明行为习惯", []⟩
theorem rule_b941546247ee_29 (x : Record) :
    review check_b941546247ee_29 x = .missing ↔ gap check_b941546247ee_29 x :=
  missing_iff check_b941546247ee_29 x
example : tests check_b941546247ee_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第十七条（节选）　市、区县人民政府和开发区管理委员会应当支持各类市场主体通过资源整合、改革重组、收购兼并、线上线下融合等方式投资旅游业，扶持特色旅游企业，鼓励组建跨界融合的产业集团和产业联盟。
并列三项任务
-/
def check_14146639e4df_17 : Rule := ⟨"市、区县人民政府和开发区管理委员会", "支持各类市场主体通过资源整合、改革重组、收购兼并、线上线下融合等方式投资旅游业", "扶持特色旅游企业", ["鼓励组建跨界融合的产业集团和产业联盟"]⟩
theorem rule_14146639e4df_17 (x : Record) :
    review check_14146639e4df_17 x = .missing ↔ gap check_14146639e4df_17 x :=
  missing_iff check_14146639e4df_17 x
example : tests check_14146639e4df_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第二十六条（节选）　市、区县人民政府和开发区管理委员会应当推进智慧旅游建设，建立旅游信息共享与服务机制，推动实现旅游服务、旅游管理、旅游营销、旅游体验的智能化。
并列三项任务
-/
def check_14146639e4df_26 : Rule := ⟨"市、区县人民政府和开发区管理委员会", "推进智慧旅游建设", "建立旅游信息共享与服务机制", ["推动实现旅游服务、旅游管理、旅游营销、旅游体验的智能化"]⟩
theorem rule_14146639e4df_26 (x : Record) :
    review check_14146639e4df_26 x = .missing ↔ gap check_14146639e4df_26 x :=
  missing_iff check_14146639e4df_26 x
example : tests check_14146639e4df_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第三十三条（节选）　市、区县人民政府和开发区管理委员会应当编制旅游人才中长期发展规划，优化人才发展的体制机制，加强职业道德教育和技能培训，提高从业人员素质。
并列四项任务
-/
def check_14146639e4df_33 : Rule := ⟨"市、区县人民政府和开发区管理委员会", "编制旅游人才中长期发展规划", "优化人才发展的体制机制", ["加强职业道德教育和技能培训", "提高从业人员素质"]⟩
theorem rule_14146639e4df_33 (x : Record) :
    review check_14146639e4df_33 x = .missing ↔ gap check_14146639e4df_33 x :=
  missing_iff check_14146639e4df_33 x
example : tests check_14146639e4df_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第六十四条（节选）　市、区县人民政府和开发区管理委员会应当明确旅游市场综合监管职责分工，建立健全旅游综合协调、旅游案件联合查办、旅游投诉统一受理、执法信息共享等综合监管机制，统筹旅游市场秩序整治工作。
并列三项任务
-/
def check_14146639e4df_64 : Rule := ⟨"市、区县人民政府和开发区管理委员会", "明确旅游市场综合监管职责分工", "建立健全旅游综合协调、旅游案件联合查办、旅游投诉统一受理、执法信息共享等综合监管机制", ["统筹旅游市场秩序整治工作"]⟩
theorem rule_14146639e4df_64 (x : Record) :
    review check_14146639e4df_64 x = .missing ↔ gap check_14146639e4df_64 x :=
  missing_iff check_14146639e4df_64 x
example : tests check_14146639e4df_64 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第八条（节选）　机关、团体、企业事业单位及其他组织应当加强机动车和非道路移动机械排气污染防治宣传教育，倡导有利于改善环境质量的出行方式，提高公众污染防治意识。
并列三项任务
-/
def check_ae33cec9d551_8 : Rule := ⟨"机关、团体、企业事业单位及其他组织", "加强机动车和非道路移动机械排气污染防治宣传教育", "倡导有利于改善环境质量的出行方式", ["提高公众污染防治意识"]⟩
theorem rule_ae33cec9d551_8 (x : Record) :
    review check_ae33cec9d551_8 x = .missing ↔ gap check_ae33cec9d551_8 x :=
  missing_iff check_ae33cec9d551_8 x
example : tests check_ae33cec9d551_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第十一条（节选）　市、区县人民政府应当制定优惠政策，引导社会资金投资既有民用建筑节能改造、可再生能源应用以及合同能源管理方式实施节能改造等民用建筑节能项目。
并列两项任务
-/
def check_954c46650cc6_11 : Rule := ⟨"市、区县人民政府", "制定优惠政策", "引导社会资金投资既有民用建筑节能改造、可再生能源应用以及合同能源管理方式实施节能改造等民用建筑节能项目", []⟩
theorem rule_954c46650cc6_11 (x : Record) :
    review check_954c46650cc6_11 x = .missing ↔ gap check_954c46650cc6_11 x :=
  missing_iff check_954c46650cc6_11 x
example : tests check_954c46650cc6_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第十三条（节选）　市住房建设行政主管部门应当引导墙体材料产品结构调整，促进新型墙体材料研究成果转化，推动新型墙体材料产业化。
并列三项任务
-/
def check_954c46650cc6_13 : Rule := ⟨"市住房建设行政主管部门", "引导墙体材料产品结构调整", "促进新型墙体材料研究成果转化", ["推动新型墙体材料产业化"]⟩
theorem rule_954c46650cc6_13 (x : Record) :
    review check_954c46650cc6_13 x = .missing ↔ gap check_954c46650cc6_13 x :=
  missing_iff check_954c46650cc6_13 x
example : tests check_954c46650cc6_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第三十五条（节选）　市、区县人民政府应当推广绿色低碳技术，发展绿色建筑，构建绿色建筑体系。
并列三项任务
-/
def check_954c46650cc6_35 : Rule := ⟨"市、区县人民政府", "推广绿色低碳技术", "发展绿色建筑", ["构建绿色建筑体系"]⟩
theorem rule_954c46650cc6_35 (x : Record) :
    review check_954c46650cc6_35 x = .missing ↔ gap check_954c46650cc6_35 x :=
  missing_iff check_954c46650cc6_35 x
example : tests check_954c46650cc6_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第四十七条（节选）　市、区县人民政府应当加强对民用建筑用能系统运行的科学研究，发布民用建筑用能指导信息，强化民用建筑用能系统的能耗监测，提高能源利用效率。
并列四项任务
-/
def check_954c46650cc6_47 : Rule := ⟨"市、区县人民政府", "加强对民用建筑用能系统运行的科学研究", "发布民用建筑用能指导信息", ["强化民用建筑用能系统的能耗监测", "提高能源利用效率"]⟩
theorem rule_954c46650cc6_47 (x : Record) :
    review check_954c46650cc6_47 x = .missing ↔ gap check_954c46650cc6_47 x :=
  missing_iff check_954c46650cc6_47 x
example : tests check_954c46650cc6_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
原文节选
第二十条（节选）　市、区、县人民政府应当加强人工影响天气工作的领导和协调，建立健全人工影响天气作业体系。
并列两项任务
-/
def check_d54a50f9525d_20 : Rule := ⟨"市、区、县人民政府", "加强人工影响天气工作的领导和协调", "建立健全人工影响天气作业体系", []⟩
theorem rule_d54a50f9525d_20 (x : Record) :
    review check_d54a50f9525d_20 x = .missing ↔ gap check_d54a50f9525d_20 x :=
  missing_iff check_d54a50f9525d_20 x
example : tests check_d54a50f9525d_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
原文节选
第二十二条（节选）　市、区、县气象主管机构应当建立健全雷电灾害监测预警系统，提高雷电灾害监测预报水平，加强对雷电灾害防御工作的管理指导，组织对防雷设施的安全检查，做好雷电灾害的调查、鉴定工作。
并列五项任务
-/
def check_d54a50f9525d_22 : Rule := ⟨"市、区、县气象主管机构", "建立健全雷电灾害监测预警系统", "提高雷电灾害监测预报水平", ["加强对雷电灾害防御工作的管理指导", "组织对防雷设施的安全检查", "做好雷电灾害的调查、鉴定工作"]⟩
theorem rule_d54a50f9525d_22 (x : Record) :
    review check_d54a50f9525d_22 x = .missing ↔ gap check_d54a50f9525d_22 x :=
  missing_iff check_d54a50f9525d_22 x
example : tests check_d54a50f9525d_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
原文节选
第二十五条（节选）　市、区、县人民政府应当组织有关部门制定重大气象灾害防御应急预案，建立由政府组织协调、各部门分工负责的气象灾害应急处置机制。
并列两项任务
-/
def check_d54a50f9525d_25 : Rule := ⟨"市、区、县人民政府", "组织有关部门制定重大气象灾害防御应急预案", "建立由政府组织协调、各部门分工负责的气象灾害应急处置机制", []⟩
theorem rule_d54a50f9525d_25 (x : Record) :
    review check_d54a50f9525d_25 x = .missing ↔ gap check_d54a50f9525d_25 x :=
  missing_iff check_d54a50f9525d_25 x
example : tests check_d54a50f9525d_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第十条（节选）　市、区县人民政府及其有关部门应当加强水环境保护的宣传教育，鼓励支持企业事业单位、社会团体、基层群众性自治组织、志愿者等社会力量，参与水环境保护与治理。
并列三项任务
-/
def check_13c7196527c7_10 : Rule := ⟨"市、区县人民政府及其有关部门", "加强水环境保护的宣传教育", "鼓励支持企业事业单位、社会团体、基层群众性自治组织、志愿者等社会力量", ["参与水环境保护与治理"]⟩
theorem rule_13c7196527c7_10 (x : Record) :
    review check_13c7196527c7_10 x = .missing ↔ gap check_13c7196527c7_10 x :=
  missing_iff check_13c7196527c7_10 x
example : tests check_13c7196527c7_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第七条（节选）　市、区县人民政府应当建立湿地保护联席会议制度，研究、协调、解决涉及湿地保护的重大事项及相关工作。
并列两项任务
-/
def check_216763adea20_7 : Rule := ⟨"市、区县人民政府", "建立湿地保护联席会议制度", "研究、协调、解决涉及湿地保护的重大事项及相关工作", []⟩
theorem rule_216763adea20_7 (x : Record) :
    review check_216763adea20_7 x = .missing ↔ gap check_216763adea20_7 x :=
  missing_iff check_216763adea20_7 x
example : tests check_216763adea20_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第三十八条（节选）　市、区县人民政府应当统筹协调湿地内的基础设施和公共服务设施建设，引导、扶持湿地周边区域的居民依法、科学利用湿地资源，发展生态产业。
并列三项任务
-/
def check_216763adea20_38 : Rule := ⟨"市、区县人民政府", "统筹协调湿地内的基础设施和公共服务设施建设", "引导、扶持湿地周边区域的居民依法、科学利用湿地资源", ["发展生态产业"]⟩
theorem rule_216763adea20_38 (x : Record) :
    review check_216763adea20_38 x = .missing ↔ gap check_216763adea20_38 x :=
  missing_iff check_216763adea20_38 x
example : tests check_216763adea20_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第四十五条（节选）　市、区县人民政府应当组织湿地保护行政主管部门及其他有关部门建立湿地保护执法协作机制，依法查处破坏、侵占湿地的违法行为。
并列两项任务
-/
def check_216763adea20_45 : Rule := ⟨"市、区县人民政府", "组织湿地保护行政主管部门及其他有关部门建立湿地保护执法协作机制", "依法查处破坏、侵占湿地的违法行为", []⟩
theorem rule_216763adea20_45 (x : Record) :
    review check_216763adea20_45 x = .missing ↔ gap check_216763adea20_45 x :=
  missing_iff check_216763adea20_45 x
example : tests check_216763adea20_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第六条（节选）　市、区县人民政府有关部门和开发区管理委员会应当建立健全燃气安全监督管理制度，宣传普及燃气法律法规和安全知识，提高公民的燃气安全意识。
并列三项任务
-/
def check_4e370f67cd8c_6 : Rule := ⟨"市、区县人民政府有关部门和开发区管理委员会", "建立健全燃气安全监督管理制度", "宣传普及燃气法律法规和安全知识", ["提高公民的燃气安全意识"]⟩
theorem rule_4e370f67cd8c_6 (x : Record) :
    review check_4e370f67cd8c_6 x = .missing ↔ gap check_4e370f67cd8c_6 x :=
  missing_iff check_4e370f67cd8c_6 x
example : tests check_4e370f67cd8c_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第四十三条（节选）　市、区县人民政府应当建立由政府相关部门参加的燃气管理协调机制，研究解决燃气发展、燃气安全以及燃气监督管理等重大问题。
并列两项任务
-/
def check_4e370f67cd8c_43 : Rule := ⟨"市、区县人民政府", "建立由政府相关部门参加的燃气管理协调机制", "研究解决燃气发展、燃气安全以及燃气监督管理等重大问题", []⟩
theorem rule_4e370f67cd8c_43 (x : Record) :
    review check_4e370f67cd8c_43 x = .missing ↔ gap check_4e370f67cd8c_43 x :=
  missing_iff check_4e370f67cd8c_43 x
example : tests check_4e370f67cd8c_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第四十五条（节选）　市、区县燃气行政主管部门和开发区管理委员会应当组织编制燃气应急处置预案，建立健全燃气应急储备制度，提高燃气安全运行和保障能力。
并列三项任务
-/
def check_4e370f67cd8c_45 : Rule := ⟨"市、区县燃气行政主管部门和开发区管理委员会", "组织编制燃气应急处置预案", "建立健全燃气应急储备制度", ["提高燃气安全运行和保障能力"]⟩
theorem rule_4e370f67cd8c_45 (x : Record) :
    review check_4e370f67cd8c_45 x = .missing ↔ gap check_4e370f67cd8c_45 x :=
  missing_iff check_4e370f67cd8c_45 x
example : tests check_4e370f67cd8c_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第四十条（节选）　业主大会、业主委员会应当配合相关居民委员会依法履行自治管理职责，支持居民委员会开展工作，并接受其指导和监督。
并列三项任务
-/
def check_299bd6a0a564_40 : Rule := ⟨"业主大会、业主委员会", "配合相关居民委员会依法履行自治管理职责", "支持居民委员会开展工作", ["并接受其指导和监督"]⟩
theorem rule_299bd6a0a564_40 (x : Record) :
    review check_299bd6a0a564_40 x = .missing ↔ gap check_299bd6a0a564_40 x :=
  missing_iff check_299bd6a0a564_40 x
example : tests check_299bd6a0a564_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第九十四条（节选）　市、区县人民政府应当建立健全物业管理协调机制，督促有关部门依法履行监督管理职责，促进物业服务行业发展，研究解决物业管理工作中的重大问题。
并列四项任务
-/
def check_299bd6a0a564_94 : Rule := ⟨"市、区县人民政府", "建立健全物业管理协调机制", "督促有关部门依法履行监督管理职责", ["促进物业服务行业发展", "研究解决物业管理工作中的重大问题"]⟩
theorem rule_299bd6a0a564_94 (x : Record) :
    review check_299bd6a0a564_94 x = .missing ↔ gap check_299bd6a0a564_94 x :=
  missing_iff check_299bd6a0a564_94 x
example : tests check_299bd6a0a564_94 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e49b188531a3
原文节选
第六条（节选）　工会、共青团、妇联等人民团体应当支持献血工作，引导、组织有关群体参与献血工作。
并列两项任务
-/
def check_9bda1af5ee4e_6 : Rule := ⟨"工会、共青团、妇联等人民团体", "支持献血工作", "引导、组织有关群体参与献血工作", []⟩
theorem rule_9bda1af5ee4e_6 (x : Record) :
    review check_9bda1af5ee4e_6 x = .missing ↔ gap check_9bda1af5ee4e_6 x :=
  missing_iff check_9bda1af5ee4e_6 x
example : tests check_9bda1af5ee4e_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第六条（节选）　市、区县人民政府应当建立生活垃圾分类工作协调机制，研究解决生活垃圾分类工作中的重大问题。
并列两项任务
-/
def check_bd90f033091b_6 : Rule := ⟨"市、区县人民政府", "建立生活垃圾分类工作协调机制", "研究解决生活垃圾分类工作中的重大问题", []⟩
theorem rule_bd90f033091b_6 (x : Record) :
    review check_bd90f033091b_6 x = .missing ↔ gap check_bd90f033091b_6 x :=
  missing_iff check_bd90f033091b_6 x
example : tests check_bd90f033091b_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第四十五条（节选）　市、区县人民政府应当制定有利于生活垃圾源头减量的政策和措施，建立涵盖生产、流通、消费等领域的生活垃圾源头减量工作机制。
并列两项任务
-/
def check_bd90f033091b_45 : Rule := ⟨"市、区县人民政府", "制定有利于生活垃圾源头减量的政策和措施", "建立涵盖生产、流通、消费等领域的生活垃圾源头减量工作机制", []⟩
theorem rule_bd90f033091b_45 (x : Record) :
    review check_bd90f033091b_45 x = .missing ↔ gap check_bd90f033091b_45 x :=
  missing_iff check_bd90f033091b_45 x
example : tests check_bd90f033091b_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第六十一条（节选）　市、区县人民政府应当制定本区域生活垃圾收集、运输、处理应急预案，建立应急管理机制。
并列两项任务
-/
def check_bd90f033091b_61 : Rule := ⟨"市、区县人民政府", "制定本区域生活垃圾收集、运输、处理应急预案", "建立应急管理机制", []⟩
theorem rule_bd90f033091b_61 (x : Record) :
    review check_bd90f033091b_61 x = .missing ↔ gap check_bd90f033091b_61 x :=
  missing_iff check_bd90f033091b_61 x
example : tests check_bd90f033091b_61 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第六十四条（节选）　城市管理部门应当加强对生活垃圾分类社会监督员的指导培训，提高社会监督员的业务能力。
并列两项任务
-/
def check_bd90f033091b_64 : Rule := ⟨"城市管理部门", "加强对生活垃圾分类社会监督员的指导培训", "提高社会监督员的业务能力", []⟩
theorem rule_bd90f033091b_64 (x : Record) :
    review check_bd90f033091b_64 x = .missing ↔ gap check_bd90f033091b_64 x :=
  missing_iff check_bd90f033091b_64 x
example : tests check_bd90f033091b_64 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec90118c71ce
原文节选
第九条（节选）　市、区县人民政府应当落实知识产权保护属地责任，加强知识产权行政执法能力建设，建立健全知识产权保护体系，推进重点产业、新兴产业和未来产业的知识产权保护工作。
并列四项任务
-/
def check_37092a90541d_9 : Rule := ⟨"市、区县人民政府", "落实知识产权保护属地责任", "加强知识产权行政执法能力建设", ["建立健全知识产权保护体系", "推进重点产业、新兴产业和未来产业的知识产权保护工作"]⟩
theorem rule_37092a90541d_9 (x : Record) :
    review check_37092a90541d_9 x = .missing ↔ gap check_37092a90541d_9 x :=
  missing_iff check_37092a90541d_9 x
example : tests check_37092a90541d_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec90118c71ce
原文节选
第十三条（节选）　市、区县人民政府应当加强对本地特色产品资源的培育、保护和推广运用，定期组织开展地理标志资源信息普查工作，制定地理标志产品培育名录和计划，推动地理标志与特色产业发展、生态文明建设、历史文化传承和乡村振兴有机融合。
并列四项任务
-/
def check_37092a90541d_13 : Rule := ⟨"市、区县人民政府", "加强对本地特色产品资源的培育、保护和推广运用", "定期组织开展地理标志资源信息普查工作", ["制定地理标志产品培育名录和计划", "推动地理标志与特色产业发展、生态文明建设、历史文化传承和乡村振兴有机融合"]⟩
theorem rule_37092a90541d_13 (x : Record) :
    review check_37092a90541d_13 x = .missing ↔ gap check_37092a90541d_13 x :=
  missing_iff check_37092a90541d_13 x
example : tests check_37092a90541d_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第七条（节选）　市、区县人民政府及其有关部门应当加强科学技术普及基础设施和能力建设，普及科学知识，提高公众科学文化素质。
并列三项任务
-/
def check_545fe7bb1520_7 : Rule := ⟨"市、区县人民政府及其有关部门", "加强科学技术普及基础设施和能力建设", "普及科学知识", ["提高公众科学文化素质"]⟩
theorem rule_545fe7bb1520_7 (x : Record) :
    review check_545fe7bb1520_7 x = .missing ↔ gap check_545fe7bb1520_7 x :=
  missing_iff check_545fe7bb1520_7 x
example : tests check_545fe7bb1520_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第十七条（节选）　市、区县人民政府及其有关部门应当加强现代农业、卫生健康、生态环境、历史文化保护和利用、养老服务等领域的科技创新和成果应用，发挥科技创新对民生福祉提升的支撑作用。
并列两项任务
-/
def check_545fe7bb1520_17 : Rule := ⟨"市、区县人民政府及其有关部门", "加强现代农业、卫生健康、生态环境、历史文化保护和利用、养老服务等领域的科技创新和成果应用", "发挥科技创新对民生福祉提升的支撑作用", []⟩
theorem rule_545fe7bb1520_17 (x : Record) :
    review check_545fe7bb1520_17 x = .missing ↔ gap check_545fe7bb1520_17 x :=
  missing_iff check_545fe7bb1520_17 x
example : tests check_545fe7bb1520_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第四十八条（节选）　市、区县人民政府应当提升政府性融资担保机构服务能力，发挥增信作用。
并列两项任务
-/
def check_545fe7bb1520_48 : Rule := ⟨"市、区县人民政府", "提升政府性融资担保机构服务能力", "发挥增信作用", []⟩
theorem rule_545fe7bb1520_48 (x : Record) :
    review check_545fe7bb1520_48 x = .missing ↔ gap check_545fe7bb1520_48 x :=
  missing_iff check_545fe7bb1520_48 x
example : tests check_545fe7bb1520_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第五十四条（节选）　市、区县人民政府及其有关部门应当加强科技服务机构建设和管理，支持高等学校、科研机构设立科技服务机构，促进资源整合和有效利用。
并列三项任务
-/
def check_545fe7bb1520_54 : Rule := ⟨"市、区县人民政府及其有关部门", "加强科技服务机构建设和管理", "支持高等学校、科研机构设立科技服务机构", ["促进资源整合和有效利用"]⟩
theorem rule_545fe7bb1520_54 (x : Record) :
    review check_545fe7bb1520_54 x = .missing ↔ gap check_545fe7bb1520_54 x :=
  missing_iff check_545fe7bb1520_54 x
example : tests check_545fe7bb1520_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第四十四条（节选）　市、相关区县人民政府应当制定、落实天然林、天然草场草甸保护的优惠政策和措施，明确天然林保护责任区，促进秦岭植物资源持续增长。
并列三项任务
-/
def check_d3c2dd0ec7f5_44 : Rule := ⟨"市、相关区县人民政府", "制定、落实天然林、天然草场草甸保护的优惠政策和措施", "明确天然林保护责任区", ["促进秦岭植物资源持续增长"]⟩
theorem rule_d3c2dd0ec7f5_44 (x : Record) :
    review check_d3c2dd0ec7f5_44 x = .missing ↔ gap check_d3c2dd0ec7f5_44 x :=
  missing_iff check_d3c2dd0ec7f5_44 x
example : tests check_d3c2dd0ec7f5_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第五十条（节选）　市、相关区县人民政府应当加强秦岭范围内湿地保护，维护湿地生态系统的完整性。
并列两项任务
-/
def check_d3c2dd0ec7f5_50 : Rule := ⟨"市、相关区县人民政府", "加强秦岭范围内湿地保护", "维护湿地生态系统的完整性", []⟩
theorem rule_d3c2dd0ec7f5_50 (x : Record) :
    review check_d3c2dd0ec7f5_50 x = .missing ↔ gap check_d3c2dd0ec7f5_50 x :=
  missing_iff check_d3c2dd0ec7f5_50 x
example : tests check_d3c2dd0ec7f5_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第五十五条（节选）　市、相关区县人民政府应当组织资源规划、水行政、秦岭保护部门对山体滑坡、崩塌和泥石流等地质灾害隐患进行全面调查，划定重点防治区，采取防治措施，保护动植物及其生存的自然环境。
并列四项任务
-/
def check_d3c2dd0ec7f5_55 : Rule := ⟨"市、相关区县人民政府", "组织资源规划、水行政、秦岭保护部门对山体滑坡、崩塌和泥石流等地质灾害隐患进行全面调查", "划定重点防治区", ["采取防治措施", "保护动植物及其生存的自然环境"]⟩
theorem rule_d3c2dd0ec7f5_55 (x : Record) :
    review check_d3c2dd0ec7f5_55 x = .missing ↔ gap check_d3c2dd0ec7f5_55 x :=
  missing_iff check_d3c2dd0ec7f5_55 x
example : tests check_d3c2dd0ec7f5_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e224572110
原文节选
第四条（节选）　市、区、县人民政府应当加强税收保障工作的领导，建立健全工作机制，组织、协调有关部门和单位支持、协助税务机关依法履行职责。
并列三项任务
-/
def check_a364d2d0eba5_4 : Rule := ⟨"市、区、县人民政府", "加强税收保障工作的领导", "建立健全工作机制", ["组织、协调有关部门和单位支持、协助税务机关依法履行职责"]⟩
theorem rule_a364d2d0eba5_4 (x : Record) :
    review check_a364d2d0eba5_4 x = .missing ↔ gap check_a364d2d0eba5_4 x :=
  missing_iff check_a364d2d0eba5_4 x
example : tests check_a364d2d0eba5_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第九条（节选）　市、区县水行政主管部门应当公布浪费水资源的举报投诉方式，及时处理举报投诉。
并列两项任务
-/
def check_4cd559c5f47e_9 : Rule := ⟨"市、区县水行政主管部门", "公布浪费水资源的举报投诉方式", "及时处理举报投诉", []⟩
theorem rule_4cd559c5f47e_9 (x : Record) :
    review check_4cd559c5f47e_9 x = .missing ↔ gap check_4cd559c5f47e_9 x :=
  missing_iff check_4cd559c5f47e_9 x
example : tests check_4cd559c5f47e_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第二十七条（节选）　市、区县人民政府及其有关部门应当加强农业节水设施和农业用水计量设施建设，支持农业节水科技攻关，加快农业节水技术推广应用。
并列三项任务
-/
def check_4cd559c5f47e_27 : Rule := ⟨"市、区县人民政府及其有关部门", "加强农业节水设施和农业用水计量设施建设", "支持农业节水科技攻关", ["加快农业节水技术推广应用"]⟩
theorem rule_4cd559c5f47e_27 (x : Record) :
    review check_4cd559c5f47e_27 x = .missing ↔ gap check_4cd559c5f47e_27 x :=
  missing_iff check_4cd559c5f47e_27 x
example : tests check_4cd559c5f47e_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第二十九条（节选）　市、区县人民政府及其农业农村部门应当组织开展节水农业试验示范和技术培训，推广农业节水新技术、工艺和设备，指导农业生产经营主体使用节水技术。
并列三项任务
-/
def check_4cd559c5f47e_29 : Rule := ⟨"市、区县人民政府及其农业农村部门", "组织开展节水农业试验示范和技术培训", "推广农业节水新技术、工艺和设备", ["指导农业生产经营主体使用节水技术"]⟩
theorem rule_4cd559c5f47e_29 (x : Record) :
    review check_4cd559c5f47e_29 x = .missing ↔ gap check_4cd559c5f47e_29 x :=
  missing_iff check_4cd559c5f47e_29 x
example : tests check_4cd559c5f47e_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第三十五条（节选）　市、区县人民政府及其有关部门应当加快节水配套设施改造，推动城乡居民家庭节水，鼓励居民使用节水器具、循环利用生活用水，倡导节水型生活方式。
并列四项任务
-/
def check_4cd559c5f47e_35 : Rule := ⟨"市、区县人民政府及其有关部门", "加快节水配套设施改造", "推动城乡居民家庭节水", ["鼓励居民使用节水器具、循环利用生活用水", "倡导节水型生活方式"]⟩
theorem rule_4cd559c5f47e_35 (x : Record) :
    review check_4cd559c5f47e_35 x = .missing ↔ gap check_4cd559c5f47e_35 x :=
  missing_iff check_4cd559c5f47e_35 x
example : tests check_4cd559c5f47e_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第三十八条（节选）　市、区县人民政府应当采取雨污分流、渗透路面、地表水径流控制和雨水综合利用等措施，提高雨水资源化利用水平。
并列两项任务
-/
def check_4cd559c5f47e_38 : Rule := ⟨"市、区县人民政府", "采取雨污分流、渗透路面、地表水径流控制和雨水综合利用等措施", "提高雨水资源化利用水平", []⟩
theorem rule_4cd559c5f47e_38 (x : Record) :
    review check_4cd559c5f47e_38 x = .missing ↔ gap check_4cd559c5f47e_38 x :=
  missing_iff check_4cd559c5f47e_38 x
example : tests check_4cd559c5f47e_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第四十条（节选）　市、区县人民政府应当建立健全节约用水投入机制，完善政府、企业、社会多元化投资渠道，引导和鼓励社会资本投入节水产业。
并列三项任务
-/
def check_4cd559c5f47e_40 : Rule := ⟨"市、区县人民政府", "建立健全节约用水投入机制", "完善政府、企业、社会多元化投资渠道", ["引导和鼓励社会资本投入节水产业"]⟩
theorem rule_4cd559c5f47e_40 (x : Record) :
    review check_4cd559c5f47e_40 x = .missing ↔ gap check_4cd559c5f47e_40 x :=
  missing_iff check_4cd559c5f47e_40 x
example : tests check_4cd559c5f47e_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ca43766b58
原文节选
第十一条（节选）　市、区县人民政府应当增加蔬菜基地建设的投入，扶持、鼓励蔬菜生产经营者对蔬菜基地的井、渠、路、电等基础设施进行建设，提高抗御自然灾害的能力。
并列三项任务
-/
def check_3b62a3db8c7f_11 : Rule := ⟨"市、区县人民政府", "增加蔬菜基地建设的投入", "扶持、鼓励蔬菜生产经营者对蔬菜基地的井、渠、路、电等基础设施进行建设", ["提高抗御自然灾害的能力"]⟩
theorem rule_3b62a3db8c7f_11 (x : Record) :
    review check_3b62a3db8c7f_11 x = .missing ↔ gap check_3b62a3db8c7f_11 x :=
  missing_iff check_3b62a3db8c7f_11 x
example : tests check_3b62a3db8c7f_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第四十二条（节选）　市公安机关交通管理部门、交通运输行政管理部门应当建立统一的交通信息综合系统，充分发挥信息化技术在交通组织、管理及便民服务方面的作用。
并列两项任务
-/
def check_7a974c3dd5b4_42 : Rule := ⟨"市公安机关交通管理部门、交通运输行政管理部门", "建立统一的交通信息综合系统", "充分发挥信息化技术在交通组织、管理及便民服务方面的作用", []⟩
theorem rule_7a974c3dd5b4_42 (x : Record) :
    review check_7a974c3dd5b4_42 x = .missing ↔ gap check_7a974c3dd5b4_42 x :=
  missing_iff check_7a974c3dd5b4_42 x
example : tests check_7a974c3dd5b4_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第四条（节选）　市、区县人民政府应当建立由公安、农业、城管、市场监管、卫生健康等部门参加的限制养犬管理工作协调机制，协调解决限制养犬管理工作中的重大问题。
并列两项任务
-/
def check_763c0c26e42b_4 : Rule := ⟨"市、区县人民政府", "建立由公安、农业、城管、市场监管、卫生健康等部门参加的限制养犬管理工作协调机制", "协调解决限制养犬管理工作中的重大问题", []⟩
theorem rule_763c0c26e42b_4 (x : Record) :
    review check_763c0c26e42b_4 x = .missing ↔ gap check_763c0c26e42b_4 x :=
  missing_iff check_763c0c26e42b_4 x
example : tests check_763c0c26e42b_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第六十条（节选）　市、区县人民政府和开发区管理委员会应当制定集中供热突发事件应急预案，建立相应的组织指挥系统和资金、物资应急保障体系。
并列两项任务
-/
def check_e4c0864c3966_60 : Rule := ⟨"市、区县人民政府和开发区管理委员会", "制定集中供热突发事件应急预案", "建立相应的组织指挥系统和资金、物资应急保障体系", []⟩
theorem rule_e4c0864c3966_60 (x : Record) :
    review check_e4c0864c3966_60 x = .missing ↔ gap check_e4c0864c3966_60 x :=
  missing_iff check_e4c0864c3966_60 x
example : tests check_e4c0864c3966_60 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
