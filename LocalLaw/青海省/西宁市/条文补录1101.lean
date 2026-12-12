import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《西宁市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4a9789ec754e
原文节选
第九条（节选）　学校应当加强义务植树教育，组织学生积极参加义务植树活动。
并列两项任务
-/
def check_57a001b8b52d_9 : Rule := ⟨"学校", "加强义务植树教育", "组织学生积极参加义务植树活动", []⟩
theorem rule_57a001b8b52d_9 (x : Record) :
    review check_57a001b8b52d_9 x = .missing ↔ gap check_57a001b8b52d_9 x :=
  missing_iff check_57a001b8b52d_9 x
example : tests check_57a001b8b52d_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文节选
第三十七条（节选）　市、县（区）园林绿化行政主管部门和城市管理主管部门应当建立工作协调机制，依法查处违反城市园林绿化管理规定的行为。
并列两项任务
-/
def check_1afd785b7837_37 : Rule := ⟨"市、县（区）园林绿化行政主管部门和城市管理主管部门", "建立工作协调机制", "依法查处违反城市园林绿化管理规定的行为", []⟩
theorem rule_1afd785b7837_37 (x : Record) :
    review check_1afd785b7837_37 x = .missing ↔ gap check_1afd785b7837_37 x :=
  missing_iff check_1afd785b7837_37 x
example : tests check_1afd785b7837_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cda30c906293
原文节选
第七条（节选）　市、县人民政府住房保障房产主管部门应当建立随机抽取检查对象、随机选派执法检查人员的检查机制，及时公开监管信息，依法查处房地产开发企业的违法违规行为。
并列三项任务
-/
def check_9fb75a0608cc_7 : Rule := ⟨"市、县人民政府住房保障房产主管部门", "建立随机抽取检查对象、随机选派执法检查人员的检查机制", "及时公开监管信息", ["依法查处房地产开发企业的违法违规行为"]⟩
theorem rule_9fb75a0608cc_7 (x : Record) :
    review check_9fb75a0608cc_7 x = .missing ↔ gap check_9fb75a0608cc_7 x :=
  missing_iff check_9fb75a0608cc_7 x
example : tests check_9fb75a0608cc_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第七条（节选）　机关、企事业单位、社会组织和个人应当遵守大气污染防治法律、法规，履行保护大气环境的义务，参与大气环境保护工作。
并列三项任务
-/
def check_28e72d5853b2_7 : Rule := ⟨"机关、企事业单位、社会组织和个人", "遵守大气污染防治法律、法规", "履行保护大气环境的义务", ["参与大气环境保护工作"]⟩
theorem rule_28e72d5853b2_7 (x : Record) :
    review check_28e72d5853b2_7 x = .missing ↔ gap check_28e72d5853b2_7 x :=
  missing_iff check_28e72d5853b2_7 x
example : tests check_28e72d5853b2_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第二十三条（节选）　市、县（区）、乡（镇）人民政府应当采取措施，优化能源结构，推广清洁能源的生产和使用。
并列三项任务
-/
def check_28e72d5853b2_23 : Rule := ⟨"市、县（区）、乡（镇）人民政府", "采取措施", "优化能源结构", ["推广清洁能源的生产和使用"]⟩
theorem rule_28e72d5853b2_23 (x : Record) :
    review check_28e72d5853b2_23 x = .missing ↔ gap check_28e72d5853b2_23 x :=
  missing_iff check_28e72d5853b2_23 x
example : tests check_28e72d5853b2_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第十一条（节选）　市容环境卫生行政主管部门应当组织实施市容环境卫生责任制，加强对市容环境卫生责任区域的监督管理。
并列两项任务
-/
def check_c1b654bc03ab_11 : Rule := ⟨"市容环境卫生行政主管部门", "组织实施市容环境卫生责任制", "加强对市容环境卫生责任区域的监督管理", []⟩
theorem rule_c1b654bc03ab_11 (x : Record) :
    review check_c1b654bc03ab_11 x = .missing ↔ gap check_c1b654bc03ab_11 x :=
  missing_iff check_c1b654bc03ab_11 x
example : tests check_c1b654bc03ab_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第九条（节选）　市、县（区）市政设施行政主管部门应当建立健全信息公开制度和公众参与制度，充分听取社会公众意见，组织引导公众参与市政设施的规划、建设和管理工作。
并列三项任务
-/
def check_972e51a6eb71_9 : Rule := ⟨"市、县（区）市政设施行政主管部门", "建立健全信息公开制度和公众参与制度", "充分听取社会公众意见", ["组织引导公众参与市政设施的规划、建设和管理工作"]⟩
theorem rule_972e51a6eb71_9 (x : Record) :
    review check_972e51a6eb71_9 x = .missing ↔ gap check_972e51a6eb71_9 x :=
  missing_iff check_972e51a6eb71_9 x
example : tests check_972e51a6eb71_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第二十四条（节选）　市、县（区）市政设施行政主管部门、市政设施管理维护机构应当制定市政设施突发事件应急预案，建立突发事件应急处置机制，并定期组织演练。
并列三项任务
-/
def check_972e51a6eb71_24 : Rule := ⟨"市、县（区）市政设施行政主管部门、市政设施管理维护机构", "制定市政设施突发事件应急预案", "建立突发事件应急处置机制", ["并定期组织演练"]⟩
theorem rule_972e51a6eb71_24 (x : Record) :
    review check_972e51a6eb71_24 x = .missing ↔ gap check_972e51a6eb71_24 x :=
  missing_iff check_972e51a6eb71_24 x
example : tests check_972e51a6eb71_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第三十五条（节选）　市、县（区）市政设施行政主管部门应当建立、健全城市桥梁检测评估制度，组织实施对城市桥梁的检测评估。
并列两项任务
-/
def check_972e51a6eb71_35 : Rule := ⟨"市、县（区）市政设施行政主管部门", "建立、健全城市桥梁检测评估制度", "组织实施对城市桥梁的检测评估", []⟩
theorem rule_972e51a6eb71_35 (x : Record) :
    review check_972e51a6eb71_35 x = .missing ↔ gap check_972e51a6eb71_35 x :=
  missing_iff check_972e51a6eb71_35 x
example : tests check_972e51a6eb71_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市建设工程抗震设防要求和地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d0c13ec81e49
原文节选
第九条（节选）　市、县地震工作主管部门应当加强对农村村民防震抗震知识的宣传，提供农村民居地震安全的技术指导和服务；
并列两项任务
-/
def check_1d9a8cfb5862_9 : Rule := ⟨"市、县地震工作主管部门", "加强对农村村民防震抗震知识的宣传", "提供农村民居地震安全的技术指导和服务", []⟩
theorem rule_1d9a8cfb5862_9 (x : Record) :
    review check_1d9a8cfb5862_9 x = .missing ↔ gap check_1d9a8cfb5862_9 x :=
  missing_iff check_1d9a8cfb5862_9 x
example : tests check_1d9a8cfb5862_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2
原文节选
第七条（节选）　市、县（区）人民政府及其有关部门应当加强建设示范中心城市的宣传和教育，普及能源、电力等相关法律、法规和科技知识，引导全社会积极参与。
并列三项任务
-/
def check_97d706d20909_7 : Rule := ⟨"市、县（区）人民政府及其有关部门", "加强建设示范中心城市的宣传和教育", "普及能源、电力等相关法律、法规和科技知识", ["引导全社会积极参与"]⟩
theorem rule_97d706d20909_7 (x : Record) :
    review check_97d706d20909_7 x = .missing ↔ gap check_97d706d20909_7 x :=
  missing_iff check_97d706d20909_7 x
example : tests check_97d706d20909_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2
原文节选
第十九条（节选）　市、县（区）人民政府应当推动多能互补、多能联供综合能源服务关键技术研发，培育和规范综合能源服务市场，支持能源企业运用合同能源管理、能源托管等市场化节约能源服务，建立综合能源服务体系。
并列四项任务
-/
def check_97d706d20909_19 : Rule := ⟨"市、县（区）人民政府", "推动多能互补、多能联供综合能源服务关键技术研发", "培育和规范综合能源服务市场", ["支持能源企业运用合同能源管理、能源托管等市场化节约能源服务", "建立综合能源服务体系"]⟩
theorem rule_97d706d20909_19 (x : Record) :
    review check_97d706d20909_19 x = .missing ↔ gap check_97d706d20909_19 x :=
  missing_iff check_97d706d20909_19 x
example : tests check_97d706d20909_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2
原文节选
第二十条（节选）　市、县（区）人民政府及其有关部门应当采取措施鼓励支持工业、建筑、交通、通信和居民生活等领域扩大电能替代规模，提高绿色电力终端用能消费比重。
并列两项任务
-/
def check_97d706d20909_20 : Rule := ⟨"市、县（区）人民政府及其有关部门", "采取措施鼓励支持工业、建筑、交通、通信和居民生活等领域扩大电能替代规模", "提高绿色电力终端用能消费比重", []⟩
theorem rule_97d706d20909_20 (x : Record) :
    review check_97d706d20909_20 x = .missing ↔ gap check_97d706d20909_20 x :=
  missing_iff check_97d706d20909_20 x
example : tests check_97d706d20909_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2
原文节选
第二十三条（节选）　市、县（区）人民政府及其有关部门应当推动农村地区能源改革转型，发展太阳能、风能、生物质能、地热能等可再生能源，推广智能电网在农业灌溉、设施农业、农产品加工等领域的应用。
并列三项任务
-/
def check_97d706d20909_23 : Rule := ⟨"市、县（区）人民政府及其有关部门", "推动农村地区能源改革转型", "发展太阳能、风能、生物质能、地热能等可再生能源", ["推广智能电网在农业灌溉、设施农业、农产品加工等领域的应用"]⟩
theorem rule_97d706d20909_23 (x : Record) :
    review check_97d706d20909_23 x = .missing ↔ gap check_97d706d20909_23 x :=
  missing_iff check_97d706d20909_23 x
example : tests check_97d706d20909_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2
原文节选
第二十四条（节选）　市、县（区）人民政府及其有关部门应当开展零碳社区创建活动，倡导绿色低碳生活方式，引导居民在日常生活中节约用电、用水、用能。
并列三项任务
-/
def check_97d706d20909_24 : Rule := ⟨"市、县（区）人民政府及其有关部门", "开展零碳社区创建活动", "倡导绿色低碳生活方式", ["引导居民在日常生活中节约用电、用水、用能"]⟩
theorem rule_97d706d20909_24 (x : Record) :
    review check_97d706d20909_24 x = .missing ↔ gap check_97d706d20909_24 x :=
  missing_iff check_97d706d20909_24 x
example : tests check_97d706d20909_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2
原文节选
第二十五条（节选）　市、县（区）人民政府及其有关部门应当落实国家碳排放双控目标，履行监管职责，探索开展碳捕集技术示范应用，加强生态碳汇能力建设，提升碳汇功能，推进碳汇交易。
并列六项任务
-/
def check_97d706d20909_25 : Rule := ⟨"市、县（区）人民政府及其有关部门", "落实国家碳排放双控目标", "履行监管职责", ["探索开展碳捕集技术示范应用", "加强生态碳汇能力建设", "提升碳汇功能", "推进碳汇交易"]⟩
theorem rule_97d706d20909_25 (x : Record) :
    review check_97d706d20909_25 x = .missing ↔ gap check_97d706d20909_25 x :=
  missing_iff check_97d706d20909_25 x
example : tests check_97d706d20909_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2
原文节选
第二十七条（节选）　市、县（区）人民政府应当推动数字经济发展，统筹算力中心发展需求和绿色电力保障，扩大绿色算力产业规模。
并列三项任务
-/
def check_97d706d20909_27 : Rule := ⟨"市、县（区）人民政府", "推动数字经济发展", "统筹算力中心发展需求和绿色电力保障", ["扩大绿色算力产业规模"]⟩
theorem rule_97d706d20909_27 (x : Record) :
    review check_97d706d20909_27 x = .missing ↔ gap check_97d706d20909_27 x :=
  missing_iff check_97d706d20909_27 x
example : tests check_97d706d20909_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2
原文节选
第三十六条（节选）　市、县（区）人民政府及其有关部门应当建立健全电力应急管理联动机制，配备必要的应急物资和装备，定期组织应急演练，提高电力突发事件应对能力。
并列四项任务
-/
def check_97d706d20909_36 : Rule := ⟨"市、县（区）人民政府及其有关部门", "建立健全电力应急管理联动机制", "配备必要的应急物资和装备", ["定期组织应急演练", "提高电力突发事件应对能力"]⟩
theorem rule_97d706d20909_36 (x : Record) :
    review check_97d706d20909_36 x = .missing ↔ gap check_97d706d20909_36 x :=
  missing_iff check_97d706d20909_36 x
example : tests check_97d706d20909_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第六条（节选）　市、县（区）人民政府、园区管委会及有关部门应当加强绿色发展宣传和绿色价值观教育，普及绿色发展相关知识，提高全社会的绿色发展意识。
并列三项任务
-/
def check_1445905ad4fa_6 : Rule := ⟨"市、县（区）人民政府、园区管委会及有关部门", "加强绿色发展宣传和绿色价值观教育", "普及绿色发展相关知识", ["提高全社会的绿色发展意识"]⟩
theorem rule_1445905ad4fa_6 (x : Record) :
    review check_1445905ad4fa_6 x = .missing ↔ gap check_1445905ad4fa_6 x :=
  missing_iff check_1445905ad4fa_6 x
example : tests check_1445905ad4fa_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第十六条（节选）　市、县人民政府应当发展绿色交通，建立以公共交通为导向的城市交通发展模式。
并列两项任务
-/
def check_1445905ad4fa_16 : Rule := ⟨"市、县人民政府", "发展绿色交通", "建立以公共交通为导向的城市交通发展模式", []⟩
theorem rule_1445905ad4fa_16 (x : Record) :
    review check_1445905ad4fa_16 x = .missing ↔ gap check_1445905ad4fa_16 x :=
  missing_iff check_1445905ad4fa_16 x
example : tests check_1445905ad4fa_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280355354505
原文节选
第五条（节选）　市、区（县）人民政府应当建设公平竞争、规范有序的技术市场环境，加强对技术市场的培育和扶持，引导技术市场健康发展。
并列三项任务
-/
def check_c66e1fa99fdb_5 : Rule := ⟨"市、区（县）人民政府", "建设公平竞争、规范有序的技术市场环境", "加强对技术市场的培育和扶持", ["引导技术市场健康发展"]⟩
theorem rule_c66e1fa99fdb_5 (x : Record) :
    review check_c66e1fa99fdb_5 x = .missing ↔ gap check_c66e1fa99fdb_5 x :=
  missing_iff check_c66e1fa99fdb_5 x
example : tests check_c66e1fa99fdb_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280355354505
原文节选
第十四条（节选）　市、区（县）科学技术行政管理部门应当建设技术市场信息网络平台，拓宽信息渠道，收集、发布技术成果供求信息。
并列三项任务
-/
def check_c66e1fa99fdb_14 : Rule := ⟨"市、区（县）科学技术行政管理部门", "建设技术市场信息网络平台", "拓宽信息渠道", ["收集、发布技术成果供求信息"]⟩
theorem rule_c66e1fa99fdb_14 (x : Record) :
    review check_c66e1fa99fdb_14 x = .missing ↔ gap check_c66e1fa99fdb_14 x :=
  missing_iff check_c66e1fa99fdb_14 x
example : tests check_c66e1fa99fdb_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第二十五条（节选）　市、县（区）精神文明建设指导委员会应当建立健全文明建设目标责任制，开展督查考核。
并列两项任务
-/
def check_c36ce0762149_25 : Rule := ⟨"市、县（区）精神文明建设指导委员会", "建立健全文明建设目标责任制", "开展督查考核", []⟩
theorem rule_c36ce0762149_25 (x : Record) :
    review check_c36ce0762149_25 x = .missing ↔ gap check_c36ce0762149_25 x :=
  missing_iff check_c36ce0762149_25 x
example : tests check_c36ce0762149_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第三十二条（节选）　民政部门应当提升社区治理水平，推进文明社区建设；
并列两项任务
-/
def check_c36ce0762149_32 : Rule := ⟨"民政部门", "提升社区治理水平", "推进文明社区建设", []⟩
theorem rule_c36ce0762149_32 (x : Record) :
    review check_c36ce0762149_32 x = .missing ↔ gap check_c36ce0762149_32 x :=
  missing_iff check_c36ce0762149_32 x
example : tests check_c36ce0762149_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第三十四条（节选）　各类行业协会应当制定本行业的行规行约，建立行业自律机制，引导会员文明诚信经营。
并列三项任务
-/
def check_c36ce0762149_34 : Rule := ⟨"各类行业协会", "制定本行业的行规行约", "建立行业自律机制", ["引导会员文明诚信经营"]⟩
theorem rule_c36ce0762149_34 (x : Record) :
    review check_c36ce0762149_34 x = .missing ↔ gap check_c36ce0762149_34 x :=
  missing_iff check_c36ce0762149_34 x
example : tests check_c36ce0762149_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文节选
第四条（节选）　市、县（区）人民政府应当加强对旅游工作的组织领导、监督管理和服务保障，制定旅游发展规划，建立健全综合协调机制，明确各相关部门旅游市场监督管理责任，促进旅游产业高质量发展。
并列五项任务
-/
def check_282bce5024c0_4 : Rule := ⟨"市、县（区）人民政府", "加强对旅游工作的组织领导、监督管理和服务保障", "制定旅游发展规划", ["建立健全综合协调机制", "明确各相关部门旅游市场监督管理责任", "促进旅游产业高质量发展"]⟩
theorem rule_282bce5024c0_4 (x : Record) :
    review check_282bce5024c0_4 x = .missing ↔ gap check_282bce5024c0_4 x :=
  missing_iff check_282bce5024c0_4 x
example : tests check_282bce5024c0_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市有诉必应马上办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4
原文节选
第十一条（节选）　12345热线工作机构应当健全诉求工单派发工作机制，完善工作标准和规范，加强对热线工作人员的培训，提升诉求工单派发精准度。
并列四项任务
-/
def check_2940e00c9d87_11 : Rule := ⟨"12345热线工作机构", "健全诉求工单派发工作机制", "完善工作标准和规范", ["加强对热线工作人员的培训", "提升诉求工单派发精准度"]⟩
theorem rule_2940e00c9d87_11 (x : Record) :
    review check_2940e00c9d87_11 x = .missing ↔ gap check_2940e00c9d87_11 x :=
  missing_iff check_2940e00c9d87_11 x
example : tests check_2940e00c9d87_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6266e2ec70d4
原文节选
第十八条（节选）　市、县（区）人民政府应当健全消防救援队伍职业保障机制，提升职业保障水平。
并列两项任务
-/
def check_628a85878e3b_18 : Rule := ⟨"市、县（区）人民政府", "健全消防救援队伍职业保障机制", "提升职业保障水平", []⟩
theorem rule_628a85878e3b_18 (x : Record) :
    review check_628a85878e3b_18 x = .missing ↔ gap check_628a85878e3b_18 x :=
  missing_iff check_628a85878e3b_18 x
example : tests check_628a85878e3b_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市湟水流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194438ef0106e6d
原文节选
第十一条（节选）　市、县（区）人民政府应当落实河长制、湖长制，完善湟水流域河湖管护员制度。
并列两项任务
-/
def check_6ace1ba4279a_11 : Rule := ⟨"市、县（区）人民政府", "落实河长制、湖长制", "完善湟水流域河湖管护员制度", []⟩
theorem rule_6ace1ba4279a_11 (x : Record) :
    review check_6ace1ba4279a_11 x = .missing ↔ gap check_6ace1ba4279a_11 x :=
  missing_iff check_6ace1ba4279a_11 x
example : tests check_6ace1ba4279a_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市湟水流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194438ef0106e6d
原文节选
第十四条（节选）　市人民政府应当加强对西宁湟水国家湿地公园的管理和保护，采取城市水系治理和生态修复等措施，提升西宁湟水国家湿地公园生态质量，发挥城市湿地雨洪调蓄、净化水质、休闲游憩、科普教育等功能。
并列四项任务
-/
def check_6ace1ba4279a_14 : Rule := ⟨"市人民政府", "加强对西宁湟水国家湿地公园的管理和保护", "采取城市水系治理和生态修复等措施", ["提升西宁湟水国家湿地公园生态质量", "发挥城市湿地雨洪调蓄、净化水质、休闲游憩、科普教育等功能"]⟩
theorem rule_6ace1ba4279a_14 (x : Record) :
    review check_6ace1ba4279a_14 x = .missing ↔ gap check_6ace1ba4279a_14 x :=
  missing_iff check_6ace1ba4279a_14 x
example : tests check_6ace1ba4279a_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市湟水流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194438ef0106e6d
原文节选
第十八条（节选）　市、县（区）人民政府应当建立健全生态保护补偿工作机制，督促所属部门和下级人民政府对湟水流域依法划定的重点生态功能区、生态保护红线、自然保护地等生态功能重要区域开展生态保护补偿工作。
并列两项任务
-/
def check_6ace1ba4279a_18 : Rule := ⟨"市、县（区）人民政府", "建立健全生态保护补偿工作机制", "督促所属部门和下级人民政府对湟水流域依法划定的重点生态功能区、生态保护红线、自然保护地等生态功能重要区域开展生态保护补偿工作", []⟩
theorem rule_6ace1ba4279a_18 (x : Record) :
    review check_6ace1ba4279a_18 x = .missing ↔ gap check_6ace1ba4279a_18 x :=
  missing_iff check_6ace1ba4279a_18 x
example : tests check_6ace1ba4279a_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第四十六条（节选）　市物业管理行政主管部门应当发布住宅小区物业服务星级标准，明确物业服务内容和标准。
并列两项任务
-/
def check_0e50ab69a8e7_46 : Rule := ⟨"市物业管理行政主管部门", "发布住宅小区物业服务星级标准", "明确物业服务内容和标准", []⟩
theorem rule_0e50ab69a8e7_46 (x : Record) :
    review check_0e50ab69a8e7_46 x = .missing ↔ gap check_0e50ab69a8e7_46 x :=
  missing_iff check_0e50ab69a8e7_46 x
example : tests check_0e50ab69a8e7_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第四条（节选）　开发区工业园区管理机构应当明确生态环境保护有关职责，协助人民政府有关主管部门依法履行生态环境保护监督管理职责，配合开展园区内生态环境损害赔偿等工作。
并列三项任务
-/
def check_666ea80f18bf_4 : Rule := ⟨"开发区工业园区管理机构", "明确生态环境保护有关职责", "协助人民政府有关主管部门依法履行生态环境保护监督管理职责", ["配合开展园区内生态环境损害赔偿等工作"]⟩
theorem rule_666ea80f18bf_4 (x : Record) :
    review check_666ea80f18bf_4 x = .missing ↔ gap check_666ea80f18bf_4 x :=
  missing_iff check_666ea80f18bf_4 x
example : tests check_666ea80f18bf_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第十一条（节选）　市、县（区）人民政府应当建立健全职责明确、行为规范的生态环境综合行政执法监管体系，完善联防联控和信息共享等机制，加强执法队伍建设，规范执法行为，提高执法公信力。
并列五项任务
-/
def check_666ea80f18bf_11 : Rule := ⟨"市、县（区）人民政府", "建立健全职责明确、行为规范的生态环境综合行政执法监管体系", "完善联防联控和信息共享等机制", ["加强执法队伍建设", "规范执法行为", "提高执法公信力"]⟩
theorem rule_666ea80f18bf_11 (x : Record) :
    review check_666ea80f18bf_11 x = .missing ↔ gap check_666ea80f18bf_11 x :=
  missing_iff check_666ea80f18bf_11 x
example : tests check_666ea80f18bf_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第十八条（节选）　市、县（区）人民政府应当加强工业、农业、生活废弃物资合理利用，推进固体废物源头减量、资源化利用和无害化处置。
并列两项任务
-/
def check_666ea80f18bf_18 : Rule := ⟨"市、县（区）人民政府", "加强工业、农业、生活废弃物资合理利用", "推进固体废物源头减量、资源化利用和无害化处置", []⟩
theorem rule_666ea80f18bf_18 (x : Record) :
    review check_666ea80f18bf_18 x = .missing ↔ gap check_666ea80f18bf_18 x :=
  missing_iff check_666ea80f18bf_18 x
example : tests check_666ea80f18bf_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第二十五条（节选）　市、县（区）人民政府及其相关部门应当优化产业布局和能源结构，推动传统产业的智能化、绿色化升级。
并列两项任务
-/
def check_666ea80f18bf_25 : Rule := ⟨"市、县（区）人民政府及其相关部门", "优化产业布局和能源结构", "推动传统产业的智能化、绿色化升级", []⟩
theorem rule_666ea80f18bf_25 (x : Record) :
    review check_666ea80f18bf_25 x = .missing ↔ gap check_666ea80f18bf_25 x :=
  missing_iff check_666ea80f18bf_25 x
example : tests check_666ea80f18bf_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第二十七条（节选）　市、县（区）、乡（镇）人民政府应当加强农业和农村环境统一规划和综合治理，鼓励、支持发展生态有机农业，推广应用清洁能源。
并列三项任务
-/
def check_666ea80f18bf_27 : Rule := ⟨"市、县（区）、乡（镇）人民政府", "加强农业和农村环境统一规划和综合治理", "鼓励、支持发展生态有机农业", ["推广应用清洁能源"]⟩
theorem rule_666ea80f18bf_27 (x : Record) :
    review check_666ea80f18bf_27 x = .missing ↔ gap check_666ea80f18bf_27 x :=
  missing_iff check_666ea80f18bf_27 x
example : tests check_666ea80f18bf_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第九条（节选）　市、县（区）人民政府应当采取多种方式向公众普及生活垃圾分类法律法规、规章和政策，建立生活垃圾分类示范教育基地，开展垃圾分类收集专业知识和技能培训，组织、协调、指导有关部门和单位开展生活垃圾分类宣传工作。
并列四项任务
-/
def check_31c67b253720_9 : Rule := ⟨"市、县（区）人民政府", "采取多种方式向公众普及生活垃圾分类法律法规、规章和政策", "建立生活垃圾分类示范教育基地", ["开展垃圾分类收集专业知识和技能培训", "组织、协调、指导有关部门和单位开展生活垃圾分类宣传工作"]⟩
theorem rule_31c67b253720_9 (x : Record) :
    review check_31c67b253720_9 x = .missing ↔ gap check_31c67b253720_9 x :=
  missing_iff check_31c67b253720_9 x
example : tests check_31c67b253720_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第十条（节选）　市、县（区）人民政府应当加强农村生活垃圾分类管理工作，鼓励农村生活垃圾源头减量，保护和改善农村人居环境。
并列三项任务
-/
def check_31c67b253720_10 : Rule := ⟨"市、县（区）人民政府", "加强农村生活垃圾分类管理工作", "鼓励农村生活垃圾源头减量", ["保护和改善农村人居环境"]⟩
theorem rule_31c67b253720_10 (x : Record) :
    review check_31c67b253720_10 x = .missing ↔ gap check_31c67b253720_10 x :=
  missing_iff check_31c67b253720_10 x
example : tests check_31c67b253720_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第二十条（节选）　市、县（区）人民政府应当推进生活垃圾收费方式改革，加快推进垃圾分类和源头减量。
并列两项任务
-/
def check_31c67b253720_20 : Rule := ⟨"市、县（区）人民政府", "推进生活垃圾收费方式改革", "加快推进垃圾分类和源头减量", []⟩
theorem rule_31c67b253720_20 (x : Record) :
    review check_31c67b253720_20 x = .missing ↔ gap check_31c67b253720_20 x :=
  missing_iff check_31c67b253720_20 x
example : tests check_31c67b253720_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文节选
第四条（节选）　市、县（区）人民政府应当加强本行政区域内电梯安全工作的领导，建立并完善电梯安全工作协调机制，协调解决电梯安全工作中的重大问题，提高电梯安全工作的科学化、规范化、信息化水平。
并列四项任务
-/
def check_fa6a11f072a8_4 : Rule := ⟨"市、县（区）人民政府", "加强本行政区域内电梯安全工作的领导", "建立并完善电梯安全工作协调机制", ["协调解决电梯安全工作中的重大问题", "提高电梯安全工作的科学化、规范化、信息化水平"]⟩
theorem rule_fa6a11f072a8_4 (x : Record) :
    review check_fa6a11f072a8_4 x = .missing ↔ gap check_fa6a11f072a8_4 x :=
  missing_iff check_fa6a11f072a8_4 x
example : tests check_fa6a11f072a8_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501895334a8ee126c
原文节选
第七条（节选）　市、县（区）人民政府水行政主管部门应当建立节约用水举报制度，公布举报方式。
并列两项任务
-/
def check_10aa276102e6_7 : Rule := ⟨"市、县（区）人民政府水行政主管部门", "建立节约用水举报制度", "公布举报方式", []⟩
theorem rule_10aa276102e6_7 (x : Record) :
    review check_10aa276102e6_7 x = .missing ↔ gap check_10aa276102e6_7 x :=
  missing_iff check_10aa276102e6_7 x
example : tests check_10aa276102e6_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501895334a8ee126c
原文节选
第十二条（节选）　市、县（区）人民政府应当建立反映供水成本、市场供求关系、推进水资源集约节约利用的分类水价、分档水价等定价机制，实行有利于促进节约用水和水资源合理配置的水价政策。
并列两项任务
-/
def check_10aa276102e6_12 : Rule := ⟨"市、县（区）人民政府", "建立反映供水成本、市场供求关系、推进水资源集约节约利用的分类水价、分档水价等定价机制", "实行有利于促进节约用水和水资源合理配置的水价政策", []⟩
theorem rule_10aa276102e6_12 (x : Record) :
    review check_10aa276102e6_12 x = .missing ↔ gap check_10aa276102e6_12 x :=
  missing_iff check_10aa276102e6_12 x
example : tests check_10aa276102e6_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501895334a8ee126c
原文节选
第十七条（节选）　市、县（区）人民政府应当支持节水农业设施和非常规水集蓄利用设施建设，加强农村供水工程提升改造。
并列两项任务
-/
def check_10aa276102e6_17 : Rule := ⟨"市、县（区）人民政府", "支持节水农业设施和非常规水集蓄利用设施建设", "加强农村供水工程提升改造", []⟩
theorem rule_10aa276102e6_17 (x : Record) :
    review check_10aa276102e6_17 x = .missing ↔ gap check_10aa276102e6_17 x :=
  missing_iff check_10aa276102e6_17 x
example : tests check_10aa276102e6_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501895334a8ee126c
原文节选
第十八条（节选）　市、县（区）人民政府应当鼓励和引导企业积极推行以节水为重点的技术改造，加快淘汰技术落后高耗水的生产工艺和设备，改进工艺流程，提高工业用水重复利用率。
并列四项任务
-/
def check_10aa276102e6_18 : Rule := ⟨"市、县（区）人民政府", "鼓励和引导企业积极推行以节水为重点的技术改造", "加快淘汰技术落后高耗水的生产工艺和设备", ["改进工艺流程", "提高工业用水重复利用率"]⟩
theorem rule_10aa276102e6_18 (x : Record) :
    review check_10aa276102e6_18 x = .missing ↔ gap check_10aa276102e6_18 x :=
  missing_iff check_10aa276102e6_18 x
example : tests check_10aa276102e6_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501895334a8ee126c
原文节选
第二十一条（节选）　市、县（区）人民政府应当保障节水资金的投入，支持农业、工业、服务业节水工程和非常规水源利用工程建设；
并列两项任务
-/
def check_10aa276102e6_21 : Rule := ⟨"市、县（区）人民政府", "保障节水资金的投入", "支持农业、工业、服务业节水工程和非常规水源利用工程建设", []⟩
theorem rule_10aa276102e6_21 (x : Record) :
    review check_10aa276102e6_21 x = .missing ↔ gap check_10aa276102e6_21 x :=
  missing_iff check_10aa276102e6_21 x
example : tests check_10aa276102e6_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
