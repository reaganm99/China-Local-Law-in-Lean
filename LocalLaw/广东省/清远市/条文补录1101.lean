import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《清远市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab5f60c73570
原文节选
第十七条（节选）　市、县（市、区）人民政府应当统筹安排建设用地指标，保障因传统村落保护发展规划实施所需的农村建设用地，完善水、电、路、地下管网等基础设施，改善传统村落人居环境。
并列四项任务
-/
def check_67f62a34b363_17 : Rule := ⟨"市、县（市、区）人民政府", "统筹安排建设用地指标", "保障因传统村落保护发展规划实施所需的农村建设用地", ["完善水、电、路、地下管网等基础设施", "改善传统村落人居环境"]⟩
theorem rule_67f62a34b363_17 (x : Record) :
    review check_67f62a34b363_17 x = .missing ↔ gap check_67f62a34b363_17 x :=
  missing_iff check_67f62a34b363_17 x
example : tests check_67f62a34b363_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《清远市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab5f60c73570
原文节选
第十九条（节选）　县（市、区）人民政府住房城乡建设主管部门应当运用信息化、数字化技术手段加强传统村落保护、管理和展示，采取多种方式向公众提供传统村落的风貌特色、历史事件、名人事迹、传统艺术、民俗文化等历史文化信息。
并列两项任务
-/
def check_67f62a34b363_19 : Rule := ⟨"县（市、区）人民政府住房城乡建设主管部门", "运用信息化、数字化技术手段加强传统村落保护、管理和展示", "采取多种方式向公众提供传统村落的风貌特色、历史事件、名人事迹、传统艺术、民俗文化等历史文化信息", []⟩
theorem rule_67f62a34b363_19 (x : Record) :
    review check_67f62a34b363_19 x = .missing ↔ gap check_67f62a34b363_19 x :=
  missing_iff check_67f62a34b363_19 x
example : tests check_67f62a34b363_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文节选
第五条（节选）　市、英德市人民政府应当支持培育发展英德红茶行业社会组织，指导英德红茶行业社会组织发挥联接政府与英德红茶生产经营者的服务枢纽作用。
并列两项任务
-/
def check_91177504fb57_5 : Rule := ⟨"市、英德市人民政府", "支持培育发展英德红茶行业社会组织", "指导英德红茶行业社会组织发挥联接政府与英德红茶生产经营者的服务枢纽作用", []⟩
theorem rule_91177504fb57_5 (x : Record) :
    review check_91177504fb57_5 x = .missing ↔ gap check_91177504fb57_5 x :=
  missing_iff check_91177504fb57_5 x
example : tests check_91177504fb57_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文节选
第十六条（节选）　市、英德市人民政府应当加大英德红茶区域公用品牌宣传推广力度，组织开展地方特色茶事活动，加强英德红茶区域公用品牌宣传。
并列三项任务
-/
def check_91177504fb57_16 : Rule := ⟨"市、英德市人民政府", "加大英德红茶区域公用品牌宣传推广力度", "组织开展地方特色茶事活动", ["加强英德红茶区域公用品牌宣传"]⟩
theorem rule_91177504fb57_16 (x : Record) :
    review check_91177504fb57_16 x = .missing ↔ gap check_91177504fb57_16 x :=
  missing_iff check_91177504fb57_16 x
example : tests check_91177504fb57_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文节选
第十九条（节选）　市、英德市人民政府应当加大财政资金支持力度，重点支持英德红茶数字化建设、茶树种质资源保护和开发利用、绿色生态茶园建设、科技研发、品牌建设、经营主体培育、市场推广等。
并列两项任务
-/
def check_91177504fb57_19 : Rule := ⟨"市、英德市人民政府", "加大财政资金支持力度", "重点支持英德红茶数字化建设、茶树种质资源保护和开发利用、绿色生态茶园建设、科技研发、品牌建设、经营主体培育、市场推广等", []⟩
theorem rule_91177504fb57_19 (x : Record) :
    review check_91177504fb57_19 x = .missing ↔ gap check_91177504fb57_19 x :=
  missing_iff check_91177504fb57_19 x
example : tests check_91177504fb57_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文节选
第三十二条（节选）　英德市人民政府农业农村、市场监督管理、大数据等主管部门应当加强英德红茶数字化建设，推动种植、采摘、加工、包装、储存、运输、销售等全流程数字化、可追溯管理。
并列两项任务
-/
def check_91177504fb57_32 : Rule := ⟨"英德市人民政府农业农村、市场监督管理、大数据等主管部门", "加强英德红茶数字化建设", "推动种植、采摘、加工、包装、储存、运输、销售等全流程数字化、可追溯管理", []⟩
theorem rule_91177504fb57_32 (x : Record) :
    review check_91177504fb57_32 x = .missing ↔ gap check_91177504fb57_32 x :=
  missing_iff check_91177504fb57_32 x
example : tests check_91177504fb57_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文节选
第三十三条（节选）　市、英德市人民政府应当支持英德红茶生产经营者申请湾区认证、质量管理体系认证、危害分析与关键控制点认证以及绿色食品、有机农产品等产品质量认证，并加强质量安全监督管理，提升茶叶质量安全水平。
并列三项任务
-/
def check_91177504fb57_33 : Rule := ⟨"市、英德市人民政府", "支持英德红茶生产经营者申请湾区认证、质量管理体系认证、危害分析与关键控制点认证以及绿色食品、有机农产品等产品质量认证", "并加强质量安全监督管理", ["提升茶叶质量安全水平"]⟩
theorem rule_91177504fb57_33 (x : Record) :
    review check_91177504fb57_33 x = .missing ↔ gap check_91177504fb57_33 x :=
  missing_iff check_91177504fb57_33 x
example : tests check_91177504fb57_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文节选
第三十六条（节选）　市场监督管理、农业农村、公安等主管部门应当加强对英德红茶品牌的保护，依法查处侵犯地理标志产品、注册商标专用权和制售假冒伪劣英德红茶等行为，推动开展线上线下一体化执法、跨区域执法协作，维护英德红茶经营秩序和品牌声誉。
并列四项任务
-/
def check_91177504fb57_36 : Rule := ⟨"市场监督管理、农业农村、公安等主管部门", "加强对英德红茶品牌的保护", "依法查处侵犯地理标志产品、注册商标专用权和制售假冒伪劣英德红茶等行为", ["推动开展线上线下一体化执法、跨区域执法协作", "维护英德红茶经营秩序和品牌声誉"]⟩
theorem rule_91177504fb57_36 (x : Record) :
    review check_91177504fb57_36 x = .missing ↔ gap check_91177504fb57_36 x :=
  missing_iff check_91177504fb57_36 x
example : tests check_91177504fb57_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《清远市城乡基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d
原文节选
第七条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织应当发挥自身优势，积极参与城乡基层网格化服务管理工作。
并列两项任务
-/
def check_8b3dcc4daedd_7 : Rule := ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织", "发挥自身优势", "积极参与城乡基层网格化服务管理工作", []⟩
theorem rule_8b3dcc4daedd_7 (x : Record) :
    review check_8b3dcc4daedd_7 x = .missing ↔ gap check_8b3dcc4daedd_7 x :=
  missing_iff check_8b3dcc4daedd_7 x
example : tests check_8b3dcc4daedd_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《清远市城乡基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d
原文节选
第八条（节选）　本市国家机关、人民团体、国有企业事业单位应当宣传城乡基层网格化服务管理工作，推广先进典型和经验做法，引导社会各方主动参与、积极配合城乡基层网格化服务管理。
并列三项任务
-/
def check_8b3dcc4daedd_8 : Rule := ⟨"本市国家机关、人民团体、国有企业事业单位", "宣传城乡基层网格化服务管理工作", "推广先进典型和经验做法", ["引导社会各方主动参与、积极配合城乡基层网格化服务管理"]⟩
theorem rule_8b3dcc4daedd_8 (x : Record) :
    review check_8b3dcc4daedd_8 x = .missing ↔ gap check_8b3dcc4daedd_8 x :=
  missing_iff check_8b3dcc4daedd_8 x
example : tests check_8b3dcc4daedd_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《清远市城乡建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444e259f87668
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对城乡建筑垃圾管理工作的领导，建立建筑垃圾分类处理制度，制定建筑垃圾污染环境防治工作规划，建立健全建筑垃圾管理协调联动机制，建立建筑垃圾管理信息共享平台，协调和督促有关部门依法履行建筑垃圾监督管理职责。
并列六项任务
-/
def check_2fe13f818a82_3 : Rule := ⟨"市、县（市、区）人民政府", "加强对城乡建筑垃圾管理工作的领导", "建立建筑垃圾分类处理制度", ["制定建筑垃圾污染环境防治工作规划", "建立健全建筑垃圾管理协调联动机制", "建立建筑垃圾管理信息共享平台", "协调和督促有关部门依法履行建筑垃圾监督管理职责"]⟩
theorem rule_2fe13f818a82_3 (x : Record) :
    review check_2fe13f818a82_3 x = .missing ↔ gap check_2fe13f818a82_3 x :=
  missing_iff check_2fe13f818a82_3 x
example : tests check_2fe13f818a82_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《清远市城乡建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444e259f87668
原文节选
第十三条（节选）　物业服务人应当建立完善建筑垃圾管理工作台账，记录建筑垃圾的类别、数量、去向等信息。
并列两项任务
-/
def check_2fe13f818a82_13 : Rule := ⟨"物业服务人", "建立完善建筑垃圾管理工作台账", "记录建筑垃圾的类别、数量、去向等信息", []⟩
theorem rule_2fe13f818a82_13 (x : Record) :
    review check_2fe13f818a82_13 x = .missing ↔ gap check_2fe13f818a82_13 x :=
  missing_iff check_2fe13f818a82_13 x
example : tests check_2fe13f818a82_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文节选
第十二条（节选）　县级市容和环境卫生行政主管部门应当加强对市容和环境卫生责任区工作的监督管理，指导责任人履行责任，并定期组织检查。
并列三项任务
-/
def check_e48ce5b602c7_12 : Rule := ⟨"县级市容和环境卫生行政主管部门", "加强对市容和环境卫生责任区工作的监督管理", "指导责任人履行责任", ["并定期组织检查"]⟩
theorem rule_e48ce5b602c7_12 (x : Record) :
    review check_e48ce5b602c7_12 x = .missing ↔ gap check_e48ce5b602c7_12 x :=
  missing_iff check_e48ce5b602c7_12 x
example : tests check_e48ce5b602c7_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《清远市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a36c64b6703de
原文节选
第六条（节选）　市、县（市、区）人民政府应当建立健全由城市生活垃圾管理、生态环境、住房城乡建设、自然资源、商务、卫生健康、公安、市场监管等有关部门参加的联席会议制度，协调解决本行政区域内生活垃圾管理工作中的重大问题。
并列两项任务
-/
def check_6192db53dcf2_6 : Rule := ⟨"市、县（市、区）人民政府", "建立健全由城市生活垃圾管理、生态环境、住房城乡建设、自然资源、商务、卫生健康、公安、市场监管等有关部门参加的联席会议制度", "协调解决本行政区域内生活垃圾管理工作中的重大问题", []⟩
theorem rule_6192db53dcf2_6 (x : Record) :
    review check_6192db53dcf2_6 x = .missing ↔ gap check_6192db53dcf2_6 x :=
  missing_iff check_6192db53dcf2_6 x
example : tests check_6192db53dcf2_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《清远市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a36c64b6703de
原文节选
第十条（节选）　教育主管部门应当加强生活垃圾源头减量、分类投放和资源化利用知识的教育工作，组织开展生活垃圾分类教育和实践等活动。
并列两项任务
-/
def check_6192db53dcf2_10 : Rule := ⟨"教育主管部门", "加强生活垃圾源头减量、分类投放和资源化利用知识的教育工作", "组织开展生活垃圾分类教育和实践等活动", []⟩
theorem rule_6192db53dcf2_10 (x : Record) :
    review check_6192db53dcf2_10 x = .missing ↔ gap check_6192db53dcf2_10 x :=
  missing_iff check_6192db53dcf2_10 x
example : tests check_6192db53dcf2_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《清远市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f4153a451afa
原文节选
第二十二条（节选）　大型活动的主办、承办单位应当制定文明保障方案，完善相应保障措施，加强对参加人员的文明宣传和教育。
并列三项任务
-/
def check_d5f9d5512713_22 : Rule := ⟨"大型活动的主办、承办单位", "制定文明保障方案", "完善相应保障措施", ["加强对参加人员的文明宣传和教育"]⟩
theorem rule_d5f9d5512713_22 (x : Record) :
    review check_d5f9d5512713_22 x = .missing ↔ gap check_d5f9d5512713_22 x :=
  missing_iff check_d5f9d5512713_22 x
example : tests check_d5f9d5512713_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《清远市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f4153a451afa
原文节选
第二十三条（节选）　物流配送、邮政、快递业务经营者应当建立内部交通安全、文明出行管理制度，加强文明交通行为教育和培训。
并列两项任务
-/
def check_d5f9d5512713_23 : Rule := ⟨"物流配送、邮政、快递业务经营者", "建立内部交通安全、文明出行管理制度", "加强文明交通行为教育和培训", []⟩
theorem rule_d5f9d5512713_23 (x : Record) :
    review check_d5f9d5512713_23 x = .missing ↔ gap check_d5f9d5512713_23 x :=
  missing_iff check_d5f9d5512713_23 x
example : tests check_d5f9d5512713_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《清远市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed36e7e612304
原文节选
第七条（节选）　市、县（市、区）人民政府应当建立健全气象灾害监测预警体系和预警联动工作机制，加强部门共建和信息共享，完善预警信息发布制度；
并列三项任务
-/
def check_c983fd148268_7 : Rule := ⟨"市、县（市、区）人民政府", "建立健全气象灾害监测预警体系和预警联动工作机制", "加强部门共建和信息共享", ["完善预警信息发布制度"]⟩
theorem rule_c983fd148268_7 (x : Record) :
    review check_c983fd148268_7 x = .missing ↔ gap check_c983fd148268_7 x :=
  missing_iff check_c983fd148268_7 x
example : tests check_c983fd148268_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《清远市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed36e7e612304
原文节选
第十九条（节选）　县（市、区）防汛防旱防风指挥机构应当加强对乡镇（街道）暴雨灾害防御工作的监督、指导，组织开展联防联控。
并列两项任务
-/
def check_c983fd148268_19 : Rule := ⟨"县（市、区）防汛防旱防风指挥机构", "加强对乡镇（街道）暴雨灾害防御工作的监督、指导", "组织开展联防联控", []⟩
theorem rule_c983fd148268_19 (x : Record) :
    review check_c983fd148268_19 x = .missing ↔ gap check_c983fd148268_19 x :=
  missing_iff check_c983fd148268_19 x
example : tests check_c983fd148268_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文节选
第三条（节选）　市、县（市、区）人民政府应当制定村庄规划导则、村庄设计导则、建筑风貌管控和建设指引，建立城乡规划师、建筑师、工程师、乡村建筑工匠名库，提高村庄规划和建设管理水平。
并列三项任务
-/
def check_410b59294965_3 : Rule := ⟨"市、县（市、区）人民政府", "制定村庄规划导则、村庄设计导则、建筑风貌管控和建设指引", "建立城乡规划师、建筑师、工程师、乡村建筑工匠名库", ["提高村庄规划和建设管理水平"]⟩
theorem rule_410b59294965_3 (x : Record) :
    review check_410b59294965_3 x = .missing ↔ gap check_410b59294965_3 x :=
  missing_iff check_410b59294965_3 x
example : tests check_410b59294965_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文节选
第二十六条（节选）　乡镇人民政府应当建立农村宅基地和建房规划许可申请审批管理公开制度，落实村庄规划、申请条件、审批程序、审批结果、投诉举报等公开方式；
并列两项任务
-/
def check_410b59294965_26 : Rule := ⟨"乡镇人民政府", "建立农村宅基地和建房规划许可申请审批管理公开制度", "落实村庄规划、申请条件、审批程序、审批结果、投诉举报等公开方式", []⟩
theorem rule_410b59294965_26 (x : Record) :
    review check_410b59294965_26 x = .missing ↔ gap check_410b59294965_26 x :=
  missing_iff check_410b59294965_26 x
example : tests check_410b59294965_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《清远市耕地利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6e2c98f386c
原文节选
第九条（节选）　县（市、区）人民政府应当统筹财政资金，制定耕地整合治理财政奖补方案。
并列两项任务
-/
def check_c8a1bde6f8be_9 : Rule := ⟨"县（市、区）人民政府", "统筹财政资金", "制定耕地整合治理财政奖补方案", []⟩
theorem rule_c8a1bde6f8be_9 (x : Record) :
    review check_c8a1bde6f8be_9 x = .missing ↔ gap check_c8a1bde6f8be_9 x :=
  missing_iff check_c8a1bde6f8be_9 x
example : tests check_c8a1bde6f8be_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《清远市耕地利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6e2c98f386c
原文节选
第十条（节选）　市、县（市、区）人民政府应当加大公共财政支持力度，组织开展农田水利以及水土保持设施、田间道路建设等其他有利于保护耕地和提高耕地质量的相关配套耕地基础设施建设，统筹落实耕地基础设施管护工作，建立管护经费多渠道筹措和合理负担机制，加强管护人才队伍建设。
并列五项任务
-/
def check_c8a1bde6f8be_10 : Rule := ⟨"市、县（市、区）人民政府", "加大公共财政支持力度", "组织开展农田水利以及水土保持设施、田间道路建设等其他有利于保护耕地和提高耕地质量的相关配套耕地基础设施建设", ["统筹落实耕地基础设施管护工作", "建立管护经费多渠道筹措和合理负担机制", "加强管护人才队伍建设"]⟩
theorem rule_c8a1bde6f8be_10 (x : Record) :
    review check_c8a1bde6f8be_10 x = .missing ↔ gap check_c8a1bde6f8be_10 x :=
  missing_iff check_c8a1bde6f8be_10 x
example : tests check_c8a1bde6f8be_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《清远市耕地利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6e2c98f386c
原文节选
第十二条（节选）　县（市、区）人民政府应当推广耕地耕作和经营模式创新，引导农民以土地出租、入股、托管、代耕、合作经营等多种方式与新型农业经营主体和农业社会化服务组织开展耕地利用合作。
并列两项任务
-/
def check_c8a1bde6f8be_12 : Rule := ⟨"县（市、区）人民政府", "推广耕地耕作和经营模式创新", "引导农民以土地出租、入股、托管、代耕、合作经营等多种方式与新型农业经营主体和农业社会化服务组织开展耕地利用合作", []⟩
theorem rule_c8a1bde6f8be_12 (x : Record) :
    review check_c8a1bde6f8be_12 x = .missing ↔ gap check_c8a1bde6f8be_12 x :=
  missing_iff check_c8a1bde6f8be_12 x
example : tests check_c8a1bde6f8be_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《清远市耕地利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6e2c98f386c
原文节选
第十九条（节选）　市、县（市、区）人民政府应当采取财政补贴、引导金融机构提供信贷支持等措施积极培育和奖励以种粮为主的专业大户、家庭农场、农民专业合作社和农业企业等新型农业经营主体，支持和鼓励发展粮食适度规模生产，提高种粮的规模效益。
并列三项任务
-/
def check_c8a1bde6f8be_19 : Rule := ⟨"市、县（市、区）人民政府", "采取财政补贴、引导金融机构提供信贷支持等措施积极培育和奖励以种粮为主的专业大户、家庭农场、农民专业合作社和农业企业等新型农业经营主体", "支持和鼓励发展粮食适度规模生产", ["提高种粮的规模效益"]⟩
theorem rule_c8a1bde6f8be_19 (x : Record) :
    review check_c8a1bde6f8be_19 x = .missing ↔ gap check_c8a1bde6f8be_19 x :=
  missing_iff check_c8a1bde6f8be_19 x
example : tests check_c8a1bde6f8be_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《清远市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa5ce823a3a
原文节选
第十九条（节选）　市人民政府文化主管部门应当加强本市非物质文化遗产数据资源整合共享，建立向社会公众开放的非物质文化遗产展示数字化系统，推动档案和数据资源的社会利用。
并列三项任务
-/
def check_c8746c05a9b6_19 : Rule := ⟨"市人民政府文化主管部门", "加强本市非物质文化遗产数据资源整合共享", "建立向社会公众开放的非物质文化遗产展示数字化系统", ["推动档案和数据资源的社会利用"]⟩
theorem rule_c8746c05a9b6_19 (x : Record) :
    review check_c8746c05a9b6_19 x = .missing ↔ gap check_c8746c05a9b6_19 x :=
  missing_iff check_c8746c05a9b6_19 x
example : tests check_c8746c05a9b6_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《清远市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa5ce823a3a
原文节选
第三十条（节选）　市、县（市、区）人民政府应当推动非物质文化遗产与旅游融合发展，支持非物质文化遗产有机融入旅游景区、度假区、休闲街区、乡村旅游重点村镇、红色旅游景区等旅游空间，支持重点文化旅游项目、文化产业园、餐饮、酒店、街道、乡村振兴项目等，建设非物质文化遗产展示、体验新业态。
并列四项任务
-/
def check_c8746c05a9b6_30 : Rule := ⟨"市、县（市、区）人民政府", "推动非物质文化遗产与旅游融合发展", "支持非物质文化遗产有机融入旅游景区、度假区、休闲街区、乡村旅游重点村镇、红色旅游景区等旅游空间", ["支持重点文化旅游项目、文化产业园、餐饮、酒店、街道、乡村振兴项目等", "建设非物质文化遗产展示、体验新业态"]⟩
theorem rule_c8746c05a9b6_30 (x : Record) :
    review check_c8746c05a9b6_30 x = .missing ↔ gap check_c8746c05a9b6_30 x :=
  missing_iff check_c8746c05a9b6_30 x
example : tests check_c8746c05a9b6_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
