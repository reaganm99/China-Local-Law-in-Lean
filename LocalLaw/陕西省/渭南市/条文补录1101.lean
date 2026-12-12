import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文节选
第八条（节选）　市、县（市、区）人民政府应当加强传统村落保护的宣传教育，鼓励各类媒体开展对传统建筑、非物质文化遗产、历史文化资源等的宣传活动，提高公众对传统村落的保护意识。
并列三项任务
-/
def check_6bd8705c5241_8 : Rule := ⟨"市、县（市、区）人民政府", "加强传统村落保护的宣传教育", "鼓励各类媒体开展对传统建筑、非物质文化遗产、历史文化资源等的宣传活动", ["提高公众对传统村落的保护意识"]⟩
theorem rule_6bd8705c5241_8 (x : Record) :
    review check_6bd8705c5241_8 x = .missing ↔ gap check_6bd8705c5241_8 x :=
  missing_iff check_6bd8705c5241_8 x
example : tests check_6bd8705c5241_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当完善传统村落道路、供水、供电、通信、生活垃圾与污水处理等基础设施，提升人居环境品质。
并列两项任务
-/
def check_6bd8705c5241_23 : Rule := ⟨"市、县（市、区）人民政府", "完善传统村落道路、供水、供电、通信、生活垃圾与污水处理等基础设施", "提升人居环境品质", []⟩
theorem rule_6bd8705c5241_23 (x : Record) :
    review check_6bd8705c5241_23 x = .missing ↔ gap check_6bd8705c5241_23 x :=
  missing_iff check_6bd8705c5241_23 x
example : tests check_6bd8705c5241_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当加强传统村落防灾减灾救灾能力建设，提高隐患排查、监测预警、预防治理水平。
并列两项任务
-/
def check_6bd8705c5241_26 : Rule := ⟨"市、县（市、区）人民政府", "加强传统村落防灾减灾救灾能力建设", "提高隐患排查、监测预警、预防治理水平", []⟩
theorem rule_6bd8705c5241_26 (x : Record) :
    review check_6bd8705c5241_26 x = .missing ↔ gap check_6bd8705c5241_26 x :=
  missing_iff check_6bd8705c5241_26 x
example : tests check_6bd8705c5241_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文节选
第三十四条（节选）　市、县（市、区）人民政府住房和城乡建设、文化和旅游（文物）等部门应当运用信息化、数字化技术手段加强传统村落保护、管理和展示，采取多种方式向公众提供传统村落的风貌特色、历史事件、名人事迹、传统艺术、民俗文化等历史文化信息。
并列两项任务
-/
def check_6bd8705c5241_34 : Rule := ⟨"市、县（市、区）人民政府住房和城乡建设、文化和旅游（文物）等部门", "运用信息化、数字化技术手段加强传统村落保护、管理和展示", "采取多种方式向公众提供传统村落的风貌特色、历史事件、名人事迹、传统艺术、民俗文化等历史文化信息", []⟩
theorem rule_6bd8705c5241_34 (x : Record) :
    review check_6bd8705c5241_34 x = .missing ↔ gap check_6bd8705c5241_34 x :=
  missing_iff check_6bd8705c5241_34 x
example : tests check_6bd8705c5241_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《渭南市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019352f168dd1de4
原文节选
第二十条（节选）　市、县（市、区）人民政府及其有关部门应当完善体育产业和体育消费政策措施，鼓励和支持全民健身与科技、教育、文化、卫生健康、养老、旅游等融合发展，促进全民健身与体育消费，推动体育产业高质量发展。
并列四项任务
-/
def check_c77e3f17aa62_20 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "完善体育产业和体育消费政策措施", "鼓励和支持全民健身与科技、教育、文化、卫生健康、养老、旅游等融合发展", ["促进全民健身与体育消费", "推动体育产业高质量发展"]⟩
theorem rule_c77e3f17aa62_20 (x : Record) :
    review check_c77e3f17aa62_20 x = .missing ↔ gap check_c77e3f17aa62_20 x :=
  missing_iff check_c77e3f17aa62_20 x
example : tests check_c77e3f17aa62_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《渭南市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019352f168dd1de4
原文节选
第二十一条（节选）　市、县（市、区）人民政府及其有关部门应当加强未成年人、老年人和残疾人等特殊群体健身工作，开展适合其生理和心理特点的全民健身活动。
并列两项任务
-/
def check_c77e3f17aa62_21 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强未成年人、老年人和残疾人等特殊群体健身工作", "开展适合其生理和心理特点的全民健身活动", []⟩
theorem rule_c77e3f17aa62_21 (x : Record) :
    review check_c77e3f17aa62_21 x = .missing ↔ gap check_c77e3f17aa62_21 x :=
  missing_iff check_c77e3f17aa62_21 x
example : tests check_c77e3f17aa62_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《渭南市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019352f168dd1de4
原文节选
第二十二条（节选）　市、县（市、区）人民政府体育、民政部门应当规范体育社会组织管理，支持体育社会组织举办体育赛事活动，开展技能培训、健身指导、志愿服务等，提升体育社会组织的公共服务能力。
并列四项任务
-/
def check_c77e3f17aa62_22 : Rule := ⟨"市、县（市、区）人民政府体育、民政部门", "规范体育社会组织管理", "支持体育社会组织举办体育赛事活动", ["开展技能培训、健身指导、志愿服务等", "提升体育社会组织的公共服务能力"]⟩
theorem rule_c77e3f17aa62_22 (x : Record) :
    review check_c77e3f17aa62_22 x = .missing ↔ gap check_c77e3f17aa62_22 x :=
  missing_iff check_c77e3f17aa62_22 x
example : tests check_c77e3f17aa62_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《渭南市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019352f168dd1de4
原文节选
第二十四条（节选）　市场监督管理、体育、教育等主管部门应当加强对体育健身经营活动的监督管理，规范经营行为。
并列两项任务
-/
def check_c77e3f17aa62_24 : Rule := ⟨"市场监督管理、体育、教育等主管部门", "加强对体育健身经营活动的监督管理", "规范经营行为", []⟩
theorem rule_c77e3f17aa62_24 (x : Record) :
    review check_c77e3f17aa62_24 x = .missing ↔ gap check_c77e3f17aa62_24 x :=
  missing_iff check_c77e3f17aa62_24 x
example : tests check_c77e3f17aa62_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第二十三条（节选）　市、县（市）人民政府应当采取封育保护、封山禁牧、退耕还林还草和植树造林种草、水土保持、河湖整治、人工影响天气等措施，制定实施方案，加强山水林田湖草系统保护和自然修复，改善北部山区的生态环境。
并列四项任务
-/
def check_0373655375c3_23 : Rule := ⟨"市、县（市）人民政府", "采取封育保护、封山禁牧、退耕还林还草和植树造林种草、水土保持、河湖整治、人工影响天气等措施", "制定实施方案", ["加强山水林田湖草系统保护和自然修复", "改善北部山区的生态环境"]⟩
theorem rule_0373655375c3_23 (x : Record) :
    review check_0373655375c3_23 x = .missing ↔ gap check_0373655375c3_23 x :=
  missing_iff check_0373655375c3_23 x
example : tests check_0373655375c3_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第二十四条（节选）　市、县（市）人民政府应当制定、落实天然林、天然草场草甸保护的优惠政策和措施，明确天然林保护责任区，落实林长制，促进北部山区植物资源持续增长。
并列四项任务
-/
def check_0373655375c3_24 : Rule := ⟨"市、县（市）人民政府", "制定、落实天然林、天然草场草甸保护的优惠政策和措施", "明确天然林保护责任区", ["落实林长制", "促进北部山区植物资源持续增长"]⟩
theorem rule_0373655375c3_24 (x : Record) :
    review check_0373655375c3_24 x = .missing ↔ gap check_0373655375c3_24 x :=
  missing_iff check_0373655375c3_24 x
example : tests check_0373655375c3_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第二十六条（节选）　市、县（市）人民政府野生动植物保护行政主管部门应当加强古树名木日常监测，落实管护责任单位，建立完整档案和图文数据库。
并列三项任务
-/
def check_0373655375c3_26 : Rule := ⟨"市、县（市）人民政府野生动植物保护行政主管部门", "加强古树名木日常监测", "落实管护责任单位", ["建立完整档案和图文数据库"]⟩
theorem rule_0373655375c3_26 (x : Record) :
    review check_0373655375c3_26 x = .missing ↔ gap check_0373655375c3_26 x :=
  missing_iff check_0373655375c3_26 x
example : tests check_0373655375c3_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第二十九条（节选）　市、县（市）人民政府应当组织自然资源规划、水行政、林业等主管部门对山体滑坡、崩塌和泥石流等地质灾害隐患进行全面调查，划定重点防治区，采取防治措施，保护动植物及其生存的自然环境。
并列四项任务
-/
def check_0373655375c3_29 : Rule := ⟨"市、县（市）人民政府", "组织自然资源规划、水行政、林业等主管部门对山体滑坡、崩塌和泥石流等地质灾害隐患进行全面调查", "划定重点防治区", ["采取防治措施", "保护动植物及其生存的自然环境"]⟩
theorem rule_0373655375c3_29 (x : Record) :
    review check_0373655375c3_29 x = .missing ↔ gap check_0373655375c3_29 x :=
  missing_iff check_0373655375c3_29 x
example : tests check_0373655375c3_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第五条（节选）　市人民代表大会及其常务委员会应当加强对地方立法工作的组织协调，发挥在地方立法工作中的主导作用。
并列两项任务
-/
def check_c2820e8b8453_5 : Rule := ⟨"市人民代表大会及其常务委员会", "加强对地方立法工作的组织协调", "发挥在地方立法工作中的主导作用", []⟩
theorem rule_c2820e8b8453_5 (x : Record) :
    review check_c2820e8b8453_5 x = .missing ↔ gap check_c2820e8b8453_5 x :=
  missing_iff check_c2820e8b8453_5 x
example : tests check_c2820e8b8453_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文节选
第七条（节选）　市、县（市、区）人民政府应当推进城市市容和环境卫生服务市场化和社会化，创新城市市容和环境卫生服务机制，引导社会资本参与环境卫生设施的建设和经营。
并列三项任务
-/
def check_b8fd2ca845e3_7 : Rule := ⟨"市、县（市、区）人民政府", "推进城市市容和环境卫生服务市场化和社会化", "创新城市市容和环境卫生服务机制", ["引导社会资本参与环境卫生设施的建设和经营"]⟩
theorem rule_b8fd2ca845e3_7 (x : Record) :
    review check_b8fd2ca845e3_7 x = .missing ↔ gap check_b8fd2ca845e3_7 x :=
  missing_iff check_b8fd2ca845e3_7 x
example : tests check_b8fd2ca845e3_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当制定鼓励和支持政策，推广秸秆、落叶综合利用。
并列两项任务
-/
def check_baec4ad0fda2_35 : Rule := ⟨"市、县（市、区）人民政府", "制定鼓励和支持政策", "推广秸秆、落叶综合利用", []⟩
theorem rule_baec4ad0fda2_35 (x : Record) :
    review check_baec4ad0fda2_35 x = .missing ↔ gap check_baec4ad0fda2_35 x :=
  missing_iff check_baec4ad0fda2_35 x
example : tests check_baec4ad0fda2_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《渭南市大荔沙苑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943acbeaaf3cd0
原文节选
第十七条（节选）　公安、自然资源和规划、生态环境、水务、农业农村、文化和旅游、市场监管、林业等主管部门应当建立执法协调机制，加强执法协作，公布执法信息，接受社会监督。
并列四项任务
-/
def check_00025105e10a_17 : Rule := ⟨"公安、自然资源和规划、生态环境、水务、农业农村、文化和旅游、市场监管、林业等主管部门", "建立执法协调机制", "加强执法协作", ["公布执法信息", "接受社会监督"]⟩
theorem rule_00025105e10a_17 (x : Record) :
    review check_00025105e10a_17 x = .missing ↔ gap check_00025105e10a_17 x :=
  missing_iff check_00025105e10a_17 x
example : tests check_00025105e10a_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《渭南市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66a6de53554
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当组织林业行政主管部门及其他有关部门建立湿地保护执法协作机制，依法查处破坏、侵占湿地的违法行为。
并列两项任务
-/
def check_fa2fa2b150d9_26 : Rule := ⟨"市、县（市、区）人民政府", "组织林业行政主管部门及其他有关部门建立湿地保护执法协作机制", "依法查处破坏、侵占湿地的违法行为", []⟩
theorem rule_fa2fa2b150d9_26 (x : Record) :
    review check_fa2fa2b150d9_26 x = .missing ↔ gap check_fa2fa2b150d9_26 x :=
  missing_iff check_fa2fa2b150d9_26 x
example : tests check_fa2fa2b150d9_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
