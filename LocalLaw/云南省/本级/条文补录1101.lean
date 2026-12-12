import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《云南省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1e7971176
原文节选
第十条（节选）　各系统、各单位应当健全激励机制，鼓励专业技术人员业余自学。
并列两项任务
-/
def check_8d91c83b2b61_10 : Rule := ⟨"各系统、各单位", "健全激励机制", "鼓励专业技术人员业余自学", []⟩
theorem rule_8d91c83b2b61_10 (x : Record) :
    review check_8d91c83b2b61_10 x = .missing ↔ gap check_8d91c83b2b61_10 x :=
  missing_iff check_8d91c83b2b61_10 x
example : tests check_8d91c83b2b61_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3e69a04ce
原文节选
第十条（节选）　省、州（市）人民政府管理专利工作的部门应当建立完善专利信息服务、维权援助、举报投诉奖励工作机制，提供专利信息检索、分析、预警、维权援助等服务。
并列两项任务
-/
def check_8db0bf5a8a17_10 : Rule := ⟨"省、州（市）人民政府管理专利工作的部门", "建立完善专利信息服务、维权援助、举报投诉奖励工作机制", "提供专利信息检索、分析、预警、维权援助等服务", []⟩
theorem rule_8db0bf5a8a17_10 (x : Record) :
    review check_8db0bf5a8a17_10 x = .missing ↔ gap check_8db0bf5a8a17_10 x :=
  missing_iff check_8db0bf5a8a17_10 x
example : tests check_8db0bf5a8a17_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101887a08a5e15542
原文节选
第十九条（节选）　县级以上人民政府应当制定政策措施，鼓励中医药院校毕业生和中医药专业人员到基层、艰苦边远以及边疆民族地区从事中医药工作；
并列两项任务
-/
def check_e0158d0e7f7b_19 : Rule := ⟨"县级以上人民政府", "制定政策措施", "鼓励中医药院校毕业生和中医药专业人员到基层、艰苦边远以及边疆民族地区从事中医药工作", []⟩
theorem rule_e0158d0e7f7b_19 (x : Record) :
    review check_e0158d0e7f7b_19 x = .missing ↔ gap check_e0158d0e7f7b_19 x :=
  missing_iff check_e0158d0e7f7b_19 x
example : tests check_e0158d0e7f7b_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101887a08a5e15542
原文节选
第二十六条（节选）　省人民政府应当加强口岸药品检验机构能力建设，提高进出口中药材检验能力，促进中药材进出口贸易发展；
并列三项任务
-/
def check_e0158d0e7f7b_26 : Rule := ⟨"省人民政府", "加强口岸药品检验机构能力建设", "提高进出口中药材检验能力", ["促进中药材进出口贸易发展"]⟩
theorem rule_e0158d0e7f7b_26 (x : Record) :
    review check_e0158d0e7f7b_26 x = .missing ↔ gap check_e0158d0e7f7b_26 x :=
  missing_iff check_e0158d0e7f7b_26 x
example : tests check_e0158d0e7f7b_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c775d7a57506e
原文节选
第三十七条（节选）　县级以上人民政府及其有关部门应当采取有效措施，提升产业工人技能素质、畅通产业工人发展通道、提高产业工人地位待遇，加强中小企业产业工人队伍建设；
并列三项任务
-/
def check_4c7f832d92d2_37 : Rule := ⟨"县级以上人民政府及其有关部门", "采取有效措施", "提升产业工人技能素质、畅通产业工人发展通道、提高产业工人地位待遇", ["加强中小企业产业工人队伍建设"]⟩
theorem rule_4c7f832d92d2_37 (x : Record) :
    review check_4c7f832d92d2_37 x = .missing ↔ gap check_4c7f832d92d2_37 x :=
  missing_iff check_4c7f832d92d2_37 x
example : tests check_4c7f832d92d2_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939ac41baf7c6b
原文节选
第十二条（节选）　各级人民政府应当实施种业振兴行动，做好农业种质资源收集保护、开发利用；
并列两项任务
-/
def check_c42008274b45_12 : Rule := ⟨"各级人民政府", "实施种业振兴行动", "做好农业种质资源收集保护、开发利用", []⟩
theorem rule_c42008274b45_12 (x : Record) :
    review check_c42008274b45_12 x = .missing ↔ gap check_c42008274b45_12 x :=
  missing_iff check_c42008274b45_12 x
example : tests check_c42008274b45_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939ac41baf7c6b
原文节选
第三十八条（节选）　县级以上人民政府应当加强农村住房建设管理和服务，强化新建农村住房规划管控；
并列两项任务
-/
def check_c42008274b45_38 : Rule := ⟨"县级以上人民政府", "加强农村住房建设管理和服务", "强化新建农村住房规划管控", []⟩
theorem rule_c42008274b45_38 (x : Record) :
    review check_c42008274b45_38 x = .missing ↔ gap check_c42008274b45_38 x :=
  missing_iff check_c42008274b45_38 x
example : tests check_c42008274b45_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939ac41baf7c6b
原文节选
第四十八条（节选）　各级人民政府应当健全分层分类的社会救助体系，落实社会救助对象和保障标准动态调整机制；
并列两项任务
-/
def check_c42008274b45_48 : Rule := ⟨"各级人民政府", "健全分层分类的社会救助体系", "落实社会救助对象和保障标准动态调整机制", []⟩
theorem rule_c42008274b45_48 (x : Record) :
    review check_c42008274b45_48 x = .missing ↔ gap check_c42008274b45_48 x :=
  missing_iff check_c42008274b45_48 x
example : tests check_c42008274b45_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第三十二条（节选）　商务、海关等有关部门应当完善口岸基础设施和配套条件，推进海关特殊监管区域、自由贸易试验区协调发展。
并列两项任务
-/
def check_dbcf27b4b922_32 : Rule := ⟨"商务、海关等有关部门", "完善口岸基础设施和配套条件", "推进海关特殊监管区域、自由贸易试验区协调发展", []⟩
theorem rule_dbcf27b4b922_32 (x : Record) :
    review check_dbcf27b4b922_32 x = .missing ↔ gap check_dbcf27b4b922_32 x :=
  missing_iff check_dbcf27b4b922_32 x
example : tests check_dbcf27b4b922_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第六十四条（节选）　县级以上人民政府及其有关部门应当建立健全以居住证为主要依据的义务教育入学保障机制，落实有关入学就学优待政策；
并列两项任务
-/
def check_dbcf27b4b922_64 : Rule := ⟨"县级以上人民政府及其有关部门", "建立健全以居住证为主要依据的义务教育入学保障机制", "落实有关入学就学优待政策", []⟩
theorem rule_dbcf27b4b922_64 (x : Record) :
    review check_dbcf27b4b922_64 x = .missing ↔ gap check_dbcf27b4b922_64 x :=
  missing_iff check_dbcf27b4b922_64 x
example : tests check_dbcf27b4b922_64 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文节选
第四条（节选）　供电企业应当做好供用电服务工作，提高服务水平。
并列两项任务
-/
def check_84dfb87b5f1a_4 : Rule := ⟨"供电企业", "做好供用电服务工作", "提高服务水平", []⟩
theorem rule_84dfb87b5f1a_4 (x : Record) :
    review check_84dfb87b5f1a_4 x = .missing ↔ gap check_84dfb87b5f1a_4 x :=
  missing_iff check_84dfb87b5f1a_4 x
example : tests check_84dfb87b5f1a_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8741527b3
原文节选
第十六条（节选）　州（市）人民政府应当完善体育场馆，建设多功能全民健身活动中心；
并列两项任务
-/
def check_f94b97ff836f_16 : Rule := ⟨"州（市）人民政府", "完善体育场馆", "建设多功能全民健身活动中心", []⟩
theorem rule_f94b97ff836f_16 (x : Record) :
    review check_f94b97ff836f_16 x = .missing ↔ gap check_f94b97ff836f_16 x :=
  missing_iff check_f94b97ff836f_16 x
example : tests check_f94b97ff836f_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018262b080c941fc
原文节选
第二十一条（节选）　广播电视主管部门应当指导乡镇（街道）、村（社区）便民服务中心设立广电服务窗口，推进广播电视户户通，提供应急广播、数字电影放映、广播电视器材设备维修等便民服务。
并列三项任务
-/
def check_e2cb45fe740c_21 : Rule := ⟨"广播电视主管部门", "指导乡镇（街道）、村（社区）便民服务中心设立广电服务窗口", "推进广播电视户户通", ["提供应急广播、数字电影放映、广播电视器材设备维修等便民服务"]⟩
theorem rule_e2cb45fe740c_21 (x : Record) :
    review check_e2cb45fe740c_21 x = .missing ↔ gap check_e2cb45fe740c_21 x :=
  missing_iff check_e2cb45fe740c_21 x
example : tests check_e2cb45fe740c_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018262b080c941fc
原文节选
第二十五条（节选）　教育、科技、广播电视、文化和旅游主管部门应当加强面向在校学生的公共文化服务，推动中华优秀传统文化和科普活动等进校园。
并列两项任务
-/
def check_e2cb45fe740c_25 : Rule := ⟨"教育、科技、广播电视、文化和旅游主管部门", "加强面向在校学生的公共文化服务", "推动中华优秀传统文化和科普活动等进校园", []⟩
theorem rule_e2cb45fe740c_25 (x : Record) :
    review check_e2cb45fe740c_25 x = .missing ↔ gap check_e2cb45fe740c_25 x :=
  missing_iff check_e2cb45fe740c_25 x
example : tests check_e2cb45fe740c_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883f34b3c37
原文节选
第二十九条（节选）　扶贫开发、统计等行政主管部门应当建立农村扶贫开发监测统计体系，完善监测统计制度，加强动态监测评估，实行信息化管理。
并列四项任务
-/
def check_ec6f9c60497f_29 : Rule := ⟨"扶贫开发、统计等行政主管部门", "建立农村扶贫开发监测统计体系", "完善监测统计制度", ["加强动态监测评估", "实行信息化管理"]⟩
theorem rule_ec6f9c60497f_29 (x : Record) :
    review check_ec6f9c60497f_29 x = .missing ↔ gap check_ec6f9c60497f_29 x :=
  missing_iff check_ec6f9c60497f_29 x
example : tests check_ec6f9c60497f_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省创建生态文明建设排头兵促进条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172b5c86fc60c41
原文节选
第四十四条（节选）　县级以上人民政府应当采取措施推进绿色消费，加强对绿色产品标准、认证、标识的监管；
并列两项任务
-/
def check_289c28b8adbc_44 : Rule := ⟨"县级以上人民政府", "采取措施推进绿色消费", "加强对绿色产品标准、认证、标识的监管", []⟩
theorem rule_289c28b8adbc_44 (x : Record) :
    review check_289c28b8adbc_44 x = .missing ↔ gap check_289c28b8adbc_44 x :=
  missing_iff check_289c28b8adbc_44 x
example : tests check_289c28b8adbc_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省创建生态文明建设排头兵促进条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172b5c86fc60c41
原文节选
第四十五条（节选）　县级以上人民政府应当推动绿色建筑发展，推广新型建造方式，推进既有建筑节能改造，建立和完善第三方评价认定制度，实行绿色装配式建筑技术与产品评价评估认定、绿色建材质量追溯制度，鼓励使用绿色建材、新型墙体材料、节能设备和节水器具。
并列六项任务
-/
def check_289c28b8adbc_45 : Rule := ⟨"县级以上人民政府", "推动绿色建筑发展", "推广新型建造方式", ["推进既有建筑节能改造", "建立和完善第三方评价认定制度", "实行绿色装配式建筑技术与产品评价评估认定、绿色建材质量追溯制度", "鼓励使用绿色建材、新型墙体材料、节能设备和节水器具"]⟩
theorem rule_289c28b8adbc_45 (x : Record) :
    review check_289c28b8adbc_45 x = .missing ↔ gap check_289c28b8adbc_45 x :=
  missing_iff check_289c28b8adbc_45 x
example : tests check_289c28b8adbc_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019added802934f8
原文节选
第十五条（节选）　县级人大常委会应当加强人大街道工委工作队伍建设，组织开展业务培训和工作交流，提高履职能力和工作水平。
并列三项任务
-/
def check_e59ace26e153_15 : Rule := ⟨"县级人大常委会", "加强人大街道工委工作队伍建设", "组织开展业务培训和工作交流", ["提高履职能力和工作水平"]⟩
theorem rule_e59ace26e153_15 (x : Record) :
    review check_e59ace26e153_15 x = .missing ↔ gap check_e59ace26e153_15 x :=
  missing_iff check_e59ace26e153_15 x
example : tests check_e59ace26e153_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省县级以上地方各级人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1c0e720b2
原文节选
第四条（节选）　县级以上地方各级人大常委会应当建立健全激励机制，推动代表建议、批评和意见的办理工作。
并列两项任务
-/
def check_e934690c6559_4 : Rule := ⟨"县级以上地方各级人大常委会", "建立健全激励机制", "推动代表建议、批评和意见的办理工作", []⟩
theorem rule_e934690c6559_4 (x : Record) :
    review check_e934690c6559_4 x = .missing ↔ gap check_e934690c6559_4 x :=
  missing_iff check_e934690c6559_4 x
example : tests check_e934690c6559_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省县级以上地方各级人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1c0e720b2
原文节选
第二十七条（节选）　县级以上地方各级人大常委会应当建立健全代表建议、批评和意见办理工作的督促检查机制，加大督办力度；
并列两项任务
-/
def check_e934690c6559_27 : Rule := ⟨"县级以上地方各级人大常委会", "建立健全代表建议、批评和意见办理工作的督促检查机制", "加大督办力度", []⟩
theorem rule_e934690c6559_27 (x : Record) :
    review check_e934690c6559_27 x = .missing ↔ gap check_e934690c6559_27 x :=
  missing_iff check_e934690c6559_27 x
example : tests check_e934690c6559_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文节选
第十一条（节选）　人民法院、人民检察院、公安机关、司法行政部门应当加强家庭暴力案例的收集、整理和宣传，健全以案释法工作制度。
并列两项任务
-/
def check_169c35ea7c19_11 : Rule := ⟨"人民法院、人民检察院、公安机关、司法行政部门", "加强家庭暴力案例的收集、整理和宣传", "健全以案释法工作制度", []⟩
theorem rule_169c35ea7c19_11 (x : Record) :
    review check_169c35ea7c19_11 x = .missing ↔ gap check_169c35ea7c19_11 x :=
  missing_iff check_169c35ea7c19_11 x
example : tests check_169c35ea7c19_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cef6a6609161b
原文节选
第二十一条（节选）　县级以上住房城乡建设行政主管部门应当加强对建筑工程使用新型墙体材料情况的监督，依法查处违法设计、施工、监理的行为。
并列两项任务
-/
def check_224995b3831f_21 : Rule := ⟨"县级以上住房城乡建设行政主管部门", "加强对建筑工程使用新型墙体材料情况的监督", "依法查处违法设计、施工、监理的行为", []⟩
theorem rule_224995b3831f_21 (x : Record) :
    review check_224995b3831f_21 x = .missing ↔ gap check_224995b3831f_21 x :=
  missing_iff check_224995b3831f_21 x
example : tests check_224995b3831f_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第三十条（节选）　县级以上人民政府应当建立健全生活垃圾分类工作协调机制，督促有关部门落实生活垃圾管理责任；
并列两项任务
-/
def check_88f520676101_30 : Rule := ⟨"县级以上人民政府", "建立健全生活垃圾分类工作协调机制", "督促有关部门落实生活垃圾管理责任", []⟩
theorem rule_88f520676101_30 (x : Record) :
    review check_88f520676101_30 x = .missing ↔ gap check_88f520676101_30 x :=
  missing_iff check_88f520676101_30 x
example : tests check_88f520676101_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第三十六条（节选）　省、州（市）人民政府环境卫生主管部门应当制定生活垃圾清扫、收集、贮存、运输和处理设施、场所建设运行规范，发布生活垃圾分类指导目录，加强监督管理。
并列三项任务
-/
def check_88f520676101_36 : Rule := ⟨"省、州（市）人民政府环境卫生主管部门", "制定生活垃圾清扫、收集、贮存、运输和处理设施、场所建设运行规范", "发布生活垃圾分类指导目录", ["加强监督管理"]⟩
theorem rule_88f520676101_36 (x : Record) :
    review check_88f520676101_36 x = .missing ↔ gap check_88f520676101_36 x :=
  missing_iff check_88f520676101_36 x
example : tests check_88f520676101_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第三十七条（节选）　州（市）、县（市、区）人民政府环境卫生主管部门应当编制生活垃圾处理应急预案，建立生活垃圾收集、运输、处理应急机制。
并列两项任务
-/
def check_88f520676101_37 : Rule := ⟨"州（市）、县（市、区）人民政府环境卫生主管部门", "编制生活垃圾处理应急预案", "建立生活垃圾收集、运输、处理应急机制", []⟩
theorem rule_88f520676101_37 (x : Record) :
    review check_88f520676101_37 x = .missing ↔ gap check_88f520676101_37 x :=
  missing_iff check_88f520676101_37 x
example : tests check_88f520676101_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第四十七条（节选）　农药生产者、经营者应当依法履行相应的农药包装废弃物回收义务，采取有效措施引导农药使用者及时交回农药包装废弃物。
并列两项任务
-/
def check_88f520676101_47 : Rule := ⟨"农药生产者、经营者", "依法履行相应的农药包装废弃物回收义务", "采取有效措施引导农药使用者及时交回农药包装废弃物", []⟩
theorem rule_88f520676101_47 (x : Record) :
    review check_88f520676101_47 x = .missing ↔ gap check_88f520676101_47 x :=
  missing_iff check_88f520676101_47 x
example : tests check_88f520676101_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4dd3823e4
原文节选
第四条（节选）　公民应当接受国防教育，履行国防义务。
并列两项任务
-/
def check_d16edf810fe1_4 : Rule := ⟨"公民", "接受国防教育", "履行国防义务", []⟩
theorem rule_d16edf810fe1_4 (x : Record) :
    review check_d16edf810fe1_4 x = .missing ↔ gap check_d16edf810fe1_4 x :=
  missing_iff check_d16edf810fe1_4 x
example : tests check_d16edf810fe1_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第二十一条（节选）　县（市、区）人民政府应当依法制定并组织实施土地整治方案，完善退化耕地治理机制，提高耕地质量，增加有效耕地面积。
并列四项任务
-/
def check_05f6355fd45e_21 : Rule := ⟨"县（市、区）人民政府", "依法制定并组织实施土地整治方案", "完善退化耕地治理机制", ["提高耕地质量", "增加有效耕地面积"]⟩
theorem rule_05f6355fd45e_21 (x : Record) :
    review check_05f6355fd45e_21 x = .missing ↔ gap check_05f6355fd45e_21 x :=
  missing_iff check_05f6355fd45e_21 x
example : tests check_05f6355fd45e_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第四十八条（节选）　县级以上人民政府及其有关部门应当加强土壤污染防治队伍建设，组织开展土壤污染防治、监测等方面的技术培训；
并列两项任务
-/
def check_ab2f3d2a2ddd_48 : Rule := ⟨"县级以上人民政府及其有关部门", "加强土壤污染防治队伍建设", "组织开展土壤污染防治、监测等方面的技术培训", []⟩
theorem rule_ab2f3d2a2ddd_48 (x : Record) :
    review check_ab2f3d2a2ddd_48 x = .missing ↔ gap check_ab2f3d2a2ddd_48 x :=
  missing_iff check_ab2f3d2a2ddd_48 x
example : tests check_ab2f3d2a2ddd_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文节选
第八条（节选）　省教育行政部门应当制定学前教育机构办园标准和教师指导用书审定办法，建立学前教育质量评估体系。
并列两项任务
-/
def check_f8a63c1ff232_8 : Rule := ⟨"省教育行政部门", "制定学前教育机构办园标准和教师指导用书审定办法", "建立学前教育质量评估体系", []⟩
theorem rule_f8a63c1ff232_8 (x : Record) :
    review check_f8a63c1ff232_8 x = .missing ↔ gap check_f8a63c1ff232_8 x :=
  missing_iff check_f8a63c1ff232_8 x
example : tests check_f8a63c1ff232_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第二十条（节选）　应急管理、自然资源、水行政、消防救援、气象、地震等部门、单位应当加强对学校周边的山体、河流、建（构）筑物和其他附属设施的安全监测，指导学校制定灾害应急预案、开展应急演练。
并列两项任务
-/
def check_97b28c9ae061_20 : Rule := ⟨"应急管理、自然资源、水行政、消防救援、气象、地震等部门、单位", "加强对学校周边的山体、河流、建（构）筑物和其他附属设施的安全监测", "指导学校制定灾害应急预案、开展应急演练", []⟩
theorem rule_97b28c9ae061_20 (x : Record) :
    review check_97b28c9ae061_20 x = .missing ↔ gap check_97b28c9ae061_20 x :=
  missing_iff check_97b28c9ae061_20 x
example : tests check_97b28c9ae061_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第十条（节选）　生产经营单位应当支持本单位工会依法对安全生产工作进行民主管理和民主监督，听取工会提出的意见和建议。
并列两项任务
-/
def check_2f23ad7f1a9c_10 : Rule := ⟨"生产经营单位", "支持本单位工会依法对安全生产工作进行民主管理和民主监督", "听取工会提出的意见和建议", []⟩
theorem rule_2f23ad7f1a9c_10 (x : Record) :
    review check_2f23ad7f1a9c_10 x = .missing ↔ gap check_2f23ad7f1a9c_10 x :=
  missing_iff check_2f23ad7f1a9c_10 x
example : tests check_2f23ad7f1a9c_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第四条（节选）　常务委员会应当扩大人民代表大会代表（以下简称人大代表）对监督工作的参与，支持和保障人大代表依法履职，充分发挥人大代表作用。
并列三项任务
-/
def check_3bc990566fe4_4 : Rule := ⟨"常务委员会", "扩大人民代表大会代表（以下简称人大代表）对监督工作的参与", "支持和保障人大代表依法履职", ["充分发挥人大代表作用"]⟩
theorem rule_3bc990566fe4_4 (x : Record) :
    review check_3bc990566fe4_4 x = .missing ↔ gap check_3bc990566fe4_4 x :=
  missing_iff check_3bc990566fe4_4 x
example : tests check_3bc990566fe4_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第二十六条（节选）　人力资源社会保障、交通运输、市场监管、邮政管理等部门应当指导新业态企业依法规范用工，建立健全集体协商机制，优化劳动者关爱服务，保障劳动者权益，并协助同级工会指导和推动其建立工会组织。
并列五项任务
-/
def check_422f3b11db0d_26 : Rule := ⟨"人力资源社会保障、交通运输、市场监管、邮政管理等部门", "指导新业态企业依法规范用工", "建立健全集体协商机制", ["优化劳动者关爱服务", "保障劳动者权益", "并协助同级工会指导和推动其建立工会组织"]⟩
theorem rule_422f3b11db0d_26 (x : Record) :
    review check_422f3b11db0d_26 x = .missing ↔ gap check_422f3b11db0d_26 x :=
  missing_iff check_422f3b11db0d_26 x
example : tests check_422f3b11db0d_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8cf7c281c
原文节选
第三十五条（节选）　省属文化艺术单位应当加强与民族自治地方文化艺术单位的交流与合作，帮助民族自治地方培养少数民族文化艺术人才。
并列两项任务
-/
def check_f6470282491c_35 : Rule := ⟨"省属文化艺术单位", "加强与民族自治地方文化艺术单位的交流与合作", "帮助民族自治地方培养少数民族文化艺术人才", []⟩
theorem rule_f6470282491c_35 (x : Record) :
    review check_f6470282491c_35 x = .missing ↔ gap check_f6470282491c_35 x :=
  missing_iff check_f6470282491c_35 x
example : tests check_f6470282491c_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc9fc81b69
原文节选
第十五条（节选）　工会劳动法律监督委员会应当公布工作地址、电话等信息，接受对用人单位违反劳动法律法规、侵犯职工合法权益的情况反映。
并列两项任务
-/
def check_b1b055269ebd_15 : Rule := ⟨"工会劳动法律监督委员会", "公布工作地址、电话等信息", "接受对用人单位违反劳动法律法规、侵犯职工合法权益的情况反映", []⟩
theorem rule_b1b055269ebd_15 (x : Record) :
    review check_b1b055269ebd_15 x = .missing ↔ gap check_b1b055269ebd_15 x :=
  missing_iff check_b1b055269ebd_15 x
example : tests check_b1b055269ebd_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第六条（节选）　建设、地震、科技等部门应当加强建设工程抗震设防的科学研究和技术开发，推广隔震、减震等新技术。
并列两项任务
-/
def check_6f45621a6835_6 : Rule := ⟨"建设、地震、科技等部门", "加强建设工程抗震设防的科学研究和技术开发", "推广隔震、减震等新技术", []⟩
theorem rule_6f45621a6835_6 (x : Record) :
    review check_6f45621a6835_6 x = .missing ↔ gap check_6f45621a6835_6 x :=
  missing_iff check_6f45621a6835_6 x
example : tests check_6f45621a6835_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第六十三条（节选）　有关行政部门、司法机关应当加强协作配合，建立完善线索通报、案件移送、资源共享和信息发布等制度，健全抚仙湖流域行政执法、刑事司法相衔接的工作机制。
并列三项任务
-/
def check_825220ef7a38_63 : Rule := ⟨"有关行政部门、司法机关", "加强协作配合", "建立完善线索通报、案件移送、资源共享和信息发布等制度", ["健全抚仙湖流域行政执法、刑事司法相衔接的工作机制"]⟩
theorem rule_825220ef7a38_63 (x : Record) :
    review check_825220ef7a38_63 x = .missing ↔ gap check_825220ef7a38_63 x :=
  missing_iff check_825220ef7a38_63 x
example : tests check_825220ef7a38_63 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文节选
第四十六条（节选）　旅游、工业和信息化、通信管理、金融、市场监督管理、公安等有关部门应当加强网络旅游管理，规范网络旅游秩序。
并列两项任务
-/
def check_2b4b74dd4243_46 : Rule := ⟨"旅游、工业和信息化、通信管理、金融、市场监督管理、公安等有关部门", "加强网络旅游管理", "规范网络旅游秩序", []⟩
theorem rule_2b4b74dd4243_46 (x : Record) :
    review check_2b4b74dd4243_46 x = .missing ↔ gap check_2b4b74dd4243_46 x :=
  missing_iff check_2b4b74dd4243_46 x
example : tests check_2b4b74dd4243_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第四十三条（节选）　江川区人民政府应当加强星云湖取水计量设施建设、管理，完善城镇居民用水阶梯价格制度，深化农业水价综合改革。
并列三项任务
-/
def check_ca9129c41251_43 : Rule := ⟨"江川区人民政府", "加强星云湖取水计量设施建设、管理", "完善城镇居民用水阶梯价格制度", ["深化农业水价综合改革"]⟩
theorem rule_ca9129c41251_43 (x : Record) :
    review check_ca9129c41251_43 x = .missing ↔ gap check_ca9129c41251_43 x :=
  missing_iff check_ca9129c41251_43 x
example : tests check_ca9129c41251_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第四十四条（节选）　江川区人民政府应当制定垂钓管理规定，保护水质和渔业资源。
并列两项任务
-/
def check_ca9129c41251_44 : Rule := ⟨"江川区人民政府", "制定垂钓管理规定", "保护水质和渔业资源", []⟩
theorem rule_ca9129c41251_44 (x : Record) :
    review check_ca9129c41251_44 x = .missing ↔ gap check_ca9129c41251_44 x :=
  missing_iff check_ca9129c41251_44 x
example : tests check_ca9129c41251_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第五十三条（节选）　江川区人民政府应当加快实施农业、工业和城乡节水技术改造，提高水资源利用效率。
并列两项任务
-/
def check_ca9129c41251_53 : Rule := ⟨"江川区人民政府", "加快实施农业、工业和城乡节水技术改造", "提高水资源利用效率", []⟩
theorem rule_ca9129c41251_53 (x : Record) :
    review check_ca9129c41251_53 x = .missing ↔ gap check_ca9129c41251_53 x :=
  missing_iff check_ca9129c41251_53 x
example : tests check_ca9129c41251_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第五十九条（节选）　省人民政府、玉溪市人民政府应当加大湖泊保护治理科研投入，鼓励高等院校、科研机构、企业等单位对星云湖保护、治理和合理开发利用开展科学研究和技术创新。
并列两项任务
-/
def check_ca9129c41251_59 : Rule := ⟨"省人民政府、玉溪市人民政府", "加大湖泊保护治理科研投入", "鼓励高等院校、科研机构、企业等单位对星云湖保护、治理和合理开发利用开展科学研究和技术创新", []⟩
theorem rule_ca9129c41251_59 (x : Record) :
    review check_ca9129c41251_59 x = .missing ↔ gap check_ca9129c41251_59 x :=
  missing_iff check_ca9129c41251_59 x
example : tests check_ca9129c41251_59 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第六十条（节选）　江川区人民政府湖泊管理机构应当建立健全星云湖流域综合管理信息系统，提升星云湖保护治理水平。
并列两项任务
-/
def check_ca9129c41251_60 : Rule := ⟨"江川区人民政府湖泊管理机构", "建立健全星云湖流域综合管理信息系统", "提升星云湖保护治理水平", []⟩
theorem rule_ca9129c41251_60 (x : Record) :
    review check_ca9129c41251_60 x = .missing ↔ gap check_ca9129c41251_60 x :=
  missing_iff check_ca9129c41251_60 x
example : tests check_ca9129c41251_60 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第四十六条（节选）　市、区人民政府应当建立健全城市公共服务体系，加强城市基础设施和公共服务设施建设，建立和完善社区管理服务机构，提高城市公共服务水平。
并列四项任务
-/
def check_9374027db797_46 : Rule := ⟨"市、区人民政府", "建立健全城市公共服务体系", "加强城市基础设施和公共服务设施建设", ["建立和完善社区管理服务机构", "提高城市公共服务水平"]⟩
theorem rule_9374027db797_46 (x : Record) :
    review check_9374027db797_46 x = .missing ↔ gap check_9374027db797_46 x :=
  missing_iff check_9374027db797_46 x
example : tests check_9374027db797_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第十九条（节选）　规划、住房城乡建设行政主管部门应当制定与城市建设发展相适应的城市防洪、防涝规划，加大设施建设，建立科学合理的监管机制。
并列三项任务
-/
def check_1b5e79f708cb_19 : Rule := ⟨"规划、住房城乡建设行政主管部门", "制定与城市建设发展相适应的城市防洪、防涝规划", "加大设施建设", ["建立科学合理的监管机制"]⟩
theorem rule_1b5e79f708cb_19 (x : Record) :
    review check_1b5e79f708cb_19 x = .missing ↔ gap check_1b5e79f708cb_19 x :=
  missing_iff check_1b5e79f708cb_19 x
example : tests check_1b5e79f708cb_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第四十三条（节选）　通海县人民政府应当加强杞麓湖取水计量设施建设、管理，建立城镇居民用水阶梯价格制度，深化农业水价综合改革，加快实施农业、工业和城乡节水技术改造，提高水资源利用效率。
并列五项任务
-/
def check_3987c82b6028_43 : Rule := ⟨"通海县人民政府", "加强杞麓湖取水计量设施建设、管理", "建立城镇居民用水阶梯价格制度", ["深化农业水价综合改革", "加快实施农业、工业和城乡节水技术改造", "提高水资源利用效率"]⟩
theorem rule_3987c82b6028_43 (x : Record) :
    review check_3987c82b6028_43 x = .missing ↔ gap check_3987c82b6028_43 x :=
  missing_iff check_3987c82b6028_43 x
example : tests check_3987c82b6028_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第四十六条（节选）　通海县人民政府应当制定垂钓管理规定，保护水质和渔业资源。
并列两项任务
-/
def check_3987c82b6028_46 : Rule := ⟨"通海县人民政府", "制定垂钓管理规定", "保护水质和渔业资源", []⟩
theorem rule_3987c82b6028_46 (x : Record) :
    review check_3987c82b6028_46 x = .missing ↔ gap check_3987c82b6028_46 x :=
  missing_iff check_3987c82b6028_46 x
example : tests check_3987c82b6028_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第六十三条（节选）　有关行政部门、司法机关应当加强协作配合，建立完善线索通报、案件移送、资源共享和信息发布等制度，健全杞麓湖流域行政执法、刑事司法相衔接工作机制。
并列三项任务
-/
def check_3987c82b6028_63 : Rule := ⟨"有关行政部门、司法机关", "加强协作配合", "建立完善线索通报、案件移送、资源共享和信息发布等制度", ["健全杞麓湖流域行政执法、刑事司法相衔接工作机制"]⟩
theorem rule_3987c82b6028_63 (x : Record) :
    review check_3987c82b6028_63 x = .missing ↔ gap check_3987c82b6028_63 x :=
  missing_iff check_3987c82b6028_63 x
example : tests check_3987c82b6028_63 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288efaca4547
原文节选
第二十四条（节选）　殡仪馆、火化场、公墓单位等殡葬服务机构及其人员应当遵守行业规范和职业道德，执行省价格行政主管部门核定的收费标准。
并列两项任务
-/
def check_4491ad461c80_24 : Rule := ⟨"殡仪馆、火化场、公墓单位等殡葬服务机构及其人员", "遵守行业规范和职业道德", "执行省价格行政主管部门核定的收费标准", []⟩
theorem rule_4491ad461c80_24 (x : Record) :
    review check_4491ad461c80_24 x = .missing ↔ gap check_4491ad461c80_24 x :=
  missing_iff check_4491ad461c80_24 x
example : tests check_4491ad461c80_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省民族团结进步示范区建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501692389cc0318b8
原文节选
第十三条（节选）　发展改革、工业和信息化、科技、民族事务、农业农村、文化和旅游、市场监管等部门应当制定促进特色经济和优势产业发展的政策措施，扶持和发展民族贸易、民族地区传统特色产业。
并列两项任务
-/
def check_2591f34581ed_13 : Rule := ⟨"发展改革、工业和信息化、科技、民族事务、农业农村、文化和旅游、市场监管等部门", "制定促进特色经济和优势产业发展的政策措施", "扶持和发展民族贸易、民族地区传统特色产业", []⟩
theorem rule_2591f34581ed_13 (x : Record) :
    review check_2591f34581ed_13 x = .missing ↔ gap check_2591f34581ed_13 x :=
  missing_iff check_2591f34581ed_13 x
example : tests check_2591f34581ed_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省民族团结进步示范区建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501692389cc0318b8
原文节选
第十四条（节选）　生态环境、发展改革、自然资源、财政等部门应当加强生态文明建设，建立完善自然资源资产有偿使用制度和生态保护补偿机制，加大民族地区重点生态功能区财政转移支付力度。
并列三项任务
-/
def check_2591f34581ed_14 : Rule := ⟨"生态环境、发展改革、自然资源、财政等部门", "加强生态文明建设", "建立完善自然资源资产有偿使用制度和生态保护补偿机制", ["加大民族地区重点生态功能区财政转移支付力度"]⟩
theorem rule_2591f34581ed_14 (x : Record) :
    review check_2591f34581ed_14 x = .missing ↔ gap check_2591f34581ed_14 x :=
  missing_iff check_2591f34581ed_14 x
example : tests check_2591f34581ed_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省民族团结进步示范区建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501692389cc0318b8
原文节选
第十九条（节选）　省教育主管部门应当整合民族预科教育资源，建设高等院校少数民族预科教育基地，加大民族地区经济社会发展迫切需要的农业、林业、医护、师范等专业的招生力度。
并列三项任务
-/
def check_2591f34581ed_19 : Rule := ⟨"省教育主管部门", "整合民族预科教育资源", "建设高等院校少数民族预科教育基地", ["加大民族地区经济社会发展迫切需要的农业、林业、医护、师范等专业的招生力度"]⟩
theorem rule_2591f34581ed_19 (x : Record) :
    review check_2591f34581ed_19 x = .missing ↔ gap check_2591f34581ed_19 x :=
  missing_iff check_2591f34581ed_19 x
example : tests check_2591f34581ed_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省民族团结进步示范区建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501692389cc0318b8
原文节选
第二十条（节选）　人力资源社会保障、教育等部门应当推动职业院校建设，深化校企合作，落实各民族创业扶持和毕业生就业政策；
并列三项任务
-/
def check_2591f34581ed_20 : Rule := ⟨"人力资源社会保障、教育等部门", "推动职业院校建设", "深化校企合作", ["落实各民族创业扶持和毕业生就业政策"]⟩
theorem rule_2591f34581ed_20 (x : Record) :
    review check_2591f34581ed_20 x = .missing ↔ gap check_2591f34581ed_20 x :=
  missing_iff check_2591f34581ed_20 x
example : tests check_2591f34581ed_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省民族团结进步示范区建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501692389cc0318b8
原文节选
第二十五条（节选）　发展改革、财政、卫生健康、教育、文化和旅游、民政、民族事务、社会科学等部门和单位应当支持高等院校、科研机构和社会组织开展示范区建设理论研究、民族文化研究和学术交流等活动，扶持民族理论研究和民族学学科建设，促进优秀成果转化应用。
并列三项任务
-/
def check_2591f34581ed_25 : Rule := ⟨"发展改革、财政、卫生健康、教育、文化和旅游、民政、民族事务、社会科学等部门和单位", "支持高等院校、科研机构和社会组织开展示范区建设理论研究、民族文化研究和学术交流等活动", "扶持民族理论研究和民族学学科建设", ["促进优秀成果转化应用"]⟩
theorem rule_2591f34581ed_25 (x : Record) :
    review check_2591f34581ed_25 x = .missing ↔ gap check_2591f34581ed_25 x :=
  missing_iff check_2591f34581ed_25 x
example : tests check_2591f34581ed_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省民族团结进步示范区建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501692389cc0318b8
原文节选
第三十八条（节选）　县级以上人民政府应当加大民族乡、少数民族聚居村农村劳动力转移力度，鼓励创业带动就业；
并列两项任务
-/
def check_2591f34581ed_38 : Rule := ⟨"县级以上人民政府", "加大民族乡、少数民族聚居村农村劳动力转移力度", "鼓励创业带动就业", []⟩
theorem rule_2591f34581ed_38 (x : Record) :
    review check_2591f34581ed_38 x = .missing ↔ gap check_2591f34581ed_38 x :=
  missing_iff check_2591f34581ed_38 x
example : tests check_2591f34581ed_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省民族团结进步示范区建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501692389cc0318b8
原文节选
第三十九条（节选）　卫生健康、市场监管等部门应当强化医疗卫生与健康保障工作，加强基层医疗卫生服务体系建设，改善乡村医生的执业环境，保障农村药品供应，提高医疗卫生服务能力，完善边境地区卫生安全联防联控机制；
并列六项任务
-/
def check_2591f34581ed_39 : Rule := ⟨"卫生健康、市场监管等部门", "强化医疗卫生与健康保障工作", "加强基层医疗卫生服务体系建设", ["改善乡村医生的执业环境", "保障农村药品供应", "提高医疗卫生服务能力", "完善边境地区卫生安全联防联控机制"]⟩
theorem rule_2591f34581ed_39 (x : Record) :
    review check_2591f34581ed_39 x = .missing ↔ gap check_2591f34581ed_39 x :=
  missing_iff check_2591f34581ed_39 x
example : tests check_2591f34581ed_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文节选
第十七条（节选）　有关机场管理部门应当加强宣传教育和监督检查，做好鸟害防治工作。
并列两项任务
-/
def check_bbc689f75d0d_17 : Rule := ⟨"有关机场管理部门", "加强宣传教育和监督检查", "做好鸟害防治工作", []⟩
theorem rule_bbc689f75d0d_17 (x : Record) :
    review check_bbc689f75d0d_17 x = .missing ↔ gap check_bbc689f75d0d_17 x :=
  missing_iff check_bbc689f75d0d_17 x
example : tests check_bbc689f75d0d_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fcd7f530de
原文节选
第二十六条（节选）　气象、水利、林业、国土资源等部门应当加强城市和乡村以及江河流域、水库库区等重点区域气象灾害监测，建立综合临近预警系统，加强对突发暴雨、强对流天气等监测、预警和雷电灾害、地质灾害、高火险天气的监测、预报。
并列三项任务
-/
def check_f9edccf1ee61_26 : Rule := ⟨"气象、水利、林业、国土资源等部门", "加强城市和乡村以及江河流域、水库库区等重点区域气象灾害监测", "建立综合临近预警系统", ["加强对突发暴雨、强对流天气等监测、预警和雷电灾害、地质灾害、高火险天气的监测、预报"]⟩
theorem rule_f9edccf1ee61_26 (x : Record) :
    review check_f9edccf1ee61_26 x = .missing ↔ gap check_f9edccf1ee61_26 x :=
  missing_iff check_f9edccf1ee61_26 x
example : tests check_f9edccf1ee61_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192942e46173782
原文节选
第三十三条（节选）　县级以上人民政府水行政主管部门应当加强水土保持情况的监督检查，建立在建项目定期检查和汛前检查制度；
并列两项任务
-/
def check_abd02babb14d_33 : Rule := ⟨"县级以上人民政府水行政主管部门", "加强水土保持情况的监督检查", "建立在建项目定期检查和汛前检查制度", []⟩
theorem rule_abd02babb14d_33 (x : Record) :
    review check_abd02babb14d_33 x = .missing ↔ gap check_abd02babb14d_33 x :=
  missing_iff check_abd02babb14d_33 x
example : tests check_abd02babb14d_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019addde29743146
原文节选
第三十二条（节选）　国家机关、企业事业单位和社会组织应当支持、配合法律援助机构和法律援助人员开展法律援助工作，提供便利条件。
并列两项任务
-/
def check_88ed7bdd31cf_32 : Rule := ⟨"国家机关、企业事业单位和社会组织", "支持、配合法律援助机构和法律援助人员开展法律援助工作", "提供便利条件", []⟩
theorem rule_88ed7bdd31cf_32 (x : Record) :
    review check_88ed7bdd31cf_32 x = .missing ↔ gap check_88ed7bdd31cf_32 x :=
  missing_iff check_88ed7bdd31cf_32 x
example : tests check_88ed7bdd31cf_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第十三条（节选）　新闻、广播、电视等单位应当开展公益性的消防安全宣传教育，普及消防安全常识。
并列两项任务
-/
def check_0495550ab552_13 : Rule := ⟨"新闻、广播、电视等单位", "开展公益性的消防安全宣传教育", "普及消防安全常识", []⟩
theorem rule_0495550ab552_13 (x : Record) :
    review check_0495550ab552_13 x = .missing ↔ gap check_0495550ab552_13 x :=
  missing_iff check_0495550ab552_13 x
example : tests check_0495550ab552_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第十四条（节选）　机关、团体、企业、事业等单位应当落实消防安全责任，改善消防安全条件，接受消防救援机构和公安派出所的监督检查，协助火灾事故调查。
并列四项任务
-/
def check_0495550ab552_14 : Rule := ⟨"机关、团体、企业、事业等单位", "落实消防安全责任", "改善消防安全条件", ["接受消防救援机构和公安派出所的监督检查", "协助火灾事故调查"]⟩
theorem rule_0495550ab552_14 (x : Record) :
    review check_0495550ab552_14 x = .missing ↔ gap check_0495550ab552_14 x :=
  missing_iff check_0495550ab552_14 x
example : tests check_0495550ab552_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第十八条（节选）　供水、供电、供气、通信等单位应当加强对有关公共消防设施的维护、管理，保障其正常使用。
并列两项任务
-/
def check_0495550ab552_18 : Rule := ⟨"供水、供电、供气、通信等单位", "加强对有关公共消防设施的维护、管理", "保障其正常使用", []⟩
theorem rule_0495550ab552_18 (x : Record) :
    review check_0495550ab552_18 x = .missing ↔ gap check_0495550ab552_18 x :=
  missing_iff check_0495550ab552_18 x
example : tests check_0495550ab552_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第五十一条（节选）　省人民政府水行政主管部门应当加强调水工程的管理，制定调水计划，实施水量统一调度。
并列三项任务
-/
def check_d6c95ee6fdca_51 : Rule := ⟨"省人民政府水行政主管部门", "加强调水工程的管理", "制定调水计划", ["实施水量统一调度"]⟩
theorem rule_d6c95ee6fdca_51 (x : Record) :
    review check_d6c95ee6fdca_51 x = .missing ↔ gap check_d6c95ee6fdca_51 x :=
  missing_iff check_d6c95ee6fdca_51 x
example : tests check_d6c95ee6fdca_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第六十四条（节选）　有关县级人民政府应当加快实施农业、工业和城乡节水技术改造，提高水资源利用效率。
并列两项任务
-/
def check_d6c95ee6fdca_64 : Rule := ⟨"有关县级人民政府", "加快实施农业、工业和城乡节水技术改造", "提高水资源利用效率", []⟩
theorem rule_d6c95ee6fdca_64 (x : Record) :
    review check_d6c95ee6fdca_64 x = .missing ↔ gap check_d6c95ee6fdca_64 x :=
  missing_iff check_d6c95ee6fdca_64 x
example : tests check_d6c95ee6fdca_64 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第七十一条（节选）　昆明市滇池管理部门应当建立健全滇池流域综合管理信息系统，提升滇池保护治理水平。
并列两项任务
-/
def check_d6c95ee6fdca_71 : Rule := ⟨"昆明市滇池管理部门", "建立健全滇池流域综合管理信息系统", "提升滇池保护治理水平", []⟩
theorem rule_d6c95ee6fdca_71 (x : Record) :
    review check_d6c95ee6fdca_71 x = .missing ↔ gap check_d6c95ee6fdca_71 x :=
  missing_iff check_d6c95ee6fdca_71 x
example : tests check_d6c95ee6fdca_71 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文节选
第二十条（节选）　县级以上人民政府水行政主管部门应当合理配置牛栏江流域水资源，提高水资源综合利用率；
并列两项任务
-/
def check_2acda9c27ecf_20 : Rule := ⟨"县级以上人民政府水行政主管部门", "合理配置牛栏江流域水资源", "提高水资源综合利用率", []⟩
theorem rule_2acda9c27ecf_20 (x : Record) :
    review check_2acda9c27ecf_20 x = .missing ↔ gap check_2acda9c27ecf_20 x :=
  missing_iff check_2acda9c27ecf_20 x
example : tests check_2acda9c27ecf_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第二十五条（节选）　市、区人民政府应当制定措施，支持和推广、应用太阳能等可再生能源和新型墙体材料；
并列两项任务
-/
def check_b9e686adc1df_25 : Rule := ⟨"市、区人民政府", "制定措施", "支持和推广、应用太阳能等可再生能源和新型墙体材料", []⟩
theorem rule_b9e686adc1df_25 (x : Record) :
    review check_b9e686adc1df_25 x = .missing ↔ gap check_b9e686adc1df_25 x :=
  missing_iff check_b9e686adc1df_25 x
example : tests check_b9e686adc1df_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第三十一条（节选）　县级以上人民政府应当加强生物多样性保护，强化生物多样性保护工作协调机制；
并列两项任务
-/
def check_7c44ac69deaa_31 : Rule := ⟨"县级以上人民政府", "加强生物多样性保护", "强化生物多样性保护工作协调机制", []⟩
theorem rule_7c44ac69deaa_31 (x : Record) :
    review check_7c44ac69deaa_31 x = .missing ↔ gap check_7c44ac69deaa_31 x :=
  missing_iff check_7c44ac69deaa_31 x
example : tests check_7c44ac69deaa_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第六十条（节选）　县级以上人民政府住房城乡建设主管部门和有关部门应当推动绿色建筑、装配式建筑、节能建筑发展，推动超低能耗、低碳建筑规模化发展，促进绿色建材推广使用，推广新型建造方式，推进既有建筑节能降碳改造，鼓励使用新型墙体材料、节能设备和节水器具等。
并列六项任务
-/
def check_7c44ac69deaa_60 : Rule := ⟨"县级以上人民政府住房城乡建设主管部门和有关部门", "推动绿色建筑、装配式建筑、节能建筑发展", "推动超低能耗、低碳建筑规模化发展", ["促进绿色建材推广使用", "推广新型建造方式", "推进既有建筑节能降碳改造", "鼓励使用新型墙体材料、节能设备和节水器具等"]⟩
theorem rule_7c44ac69deaa_60 (x : Record) :
    review check_7c44ac69deaa_60 x = .missing ↔ gap check_7c44ac69deaa_60 x :=
  missing_iff check_7c44ac69deaa_60 x
example : tests check_7c44ac69deaa_60 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第六十二条（节选）　各级人民政府和有关部门、单位应当采取措施鼓励发展生态旅游产业，引导当地村（居）民、旅游者及旅游从业人员增强生态环境保护意识。
并列两项任务
-/
def check_7c44ac69deaa_62 : Rule := ⟨"各级人民政府和有关部门、单位", "采取措施鼓励发展生态旅游产业", "引导当地村（居）民、旅游者及旅游从业人员增强生态环境保护意识", []⟩
theorem rule_7c44ac69deaa_62 (x : Record) :
    review check_7c44ac69deaa_62 x = .missing ↔ gap check_7c44ac69deaa_62 x :=
  missing_iff check_7c44ac69deaa_62 x
example : tests check_7c44ac69deaa_62 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第十四条（节选）　人民法院应当健全诉讼与非诉讼矛盾纠纷解决方式的衔接工作机制，完善诉前委派调解、委托调解与人民调解的衔接工作机制，推进与行政机关、调解组织、仲裁和公证机构在程序安排、效力确认、生效法律文书执行等方面的有机衔接，加强对人民调解的业务指导。
并列四项任务
-/
def check_107e7062defb_14 : Rule := ⟨"人民法院", "健全诉讼与非诉讼矛盾纠纷解决方式的衔接工作机制", "完善诉前委派调解、委托调解与人民调解的衔接工作机制", ["推进与行政机关、调解组织、仲裁和公证机构在程序安排、效力确认、生效法律文书执行等方面的有机衔接", "加强对人民调解的业务指导"]⟩
theorem rule_107e7062defb_14 (x : Record) :
    review check_107e7062defb_14 x = .missing ↔ gap check_107e7062defb_14 x :=
  missing_iff check_107e7062defb_14 x
example : tests check_107e7062defb_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第四十五条（节选）　有关国家机关、人民团体和其他组织应当优化调解员队伍结构，推动调解员专业化建设，发展调解工作志愿者队伍，完善调解员培训机制。
并列四项任务
-/
def check_107e7062defb_45 : Rule := ⟨"有关国家机关、人民团体和其他组织", "优化调解员队伍结构", "推动调解员专业化建设", ["发展调解工作志愿者队伍", "完善调解员培训机制"]⟩
theorem rule_107e7062defb_45 (x : Record) :
    review check_107e7062defb_45 x = .missing ↔ gap check_107e7062defb_45 x :=
  missing_iff check_107e7062defb_45 x
example : tests check_107e7062defb_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第四十八条（节选）　司法行政部门、有关行业主管部门应当建立健全调解组织名册管理制度，加强对调解组织和调解员的监督管理。
并列两项任务
-/
def check_107e7062defb_48 : Rule := ⟨"司法行政部门、有关行业主管部门", "建立健全调解组织名册管理制度", "加强对调解组织和调解员的监督管理", []⟩
theorem rule_107e7062defb_48 (x : Record) :
    review check_107e7062defb_48 x = .missing ↔ gap check_107e7062defb_48 x :=
  missing_iff check_107e7062defb_48 x
example : tests check_107e7062defb_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第三十九条（节选）　社会信用信息提供单位、公共信用信息机构应当履行信息安全管理职责，建立社会信用信息安全管理机制以及保密制度，保障信息安全。
并列三项任务
-/
def check_646339c1cae0_39 : Rule := ⟨"社会信用信息提供单位、公共信用信息机构", "履行信息安全管理职责", "建立社会信用信息安全管理机制以及保密制度", ["保障信息安全"]⟩
theorem rule_646339c1cae0_39 (x : Record) :
    review check_646339c1cae0_39 x = .missing ↔ gap check_646339c1cae0_39 x :=
  missing_iff check_646339c1cae0_39 x
example : tests check_646339c1cae0_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f989a7f15
原文节选
第七条（节选）　社会治安综合治理委员会应当设立办事机构，配备专职工作人员。
并列两项任务
-/
def check_7782c8f83ee5_7 : Rule := ⟨"社会治安综合治理委员会", "设立办事机构", "配备专职工作人员", []⟩
theorem rule_7782c8f83ee5_7 (x : Record) :
    review check_7782c8f83ee5_7 x = .missing ↔ gap check_7782c8f83ee5_7 x :=
  missing_iff check_7782c8f83ee5_7 x
example : tests check_7782c8f83ee5_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第十六条（节选）　县级人民政府及其有关部门、乡镇人民政府、街道办事处、村（居）民委员会应当采取措施，加强对村（居）民、流动人口的禁毒宣传教育。
并列两项任务
-/
def check_0b7bf317dc4a_16 : Rule := ⟨"县级人民政府及其有关部门、乡镇人民政府、街道办事处、村（居）民委员会", "采取措施", "加强对村（居）民、流动人口的禁毒宣传教育", []⟩
theorem rule_0b7bf317dc4a_16 (x : Record) :
    review check_0b7bf317dc4a_16 x = .missing ↔ gap check_0b7bf317dc4a_16 x :=
  missing_iff check_0b7bf317dc4a_16 x
example : tests check_0b7bf317dc4a_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da04e218eb
原文节选
第十三条（节选）　农业、科技等部门和科学技术协会应当加强农村科技培训，建立农业科技试验、示范基地，促进农业先进实用技术的推广、普及和应用，倡导科学文明的生产和生活方式。
并列四项任务
-/
def check_38bcbcf0f3e8_13 : Rule := ⟨"农业、科技等部门和科学技术协会", "加强农村科技培训", "建立农业科技试验、示范基地", ["促进农业先进实用技术的推广、普及和应用", "倡导科学文明的生产和生活方式"]⟩
theorem rule_38bcbcf0f3e8_13 (x : Record) :
    review check_38bcbcf0f3e8_13 x = .missing ↔ gap check_38bcbcf0f3e8_13 x :=
  missing_iff check_38bcbcf0f3e8_13 x
example : tests check_38bcbcf0f3e8_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940a9bd435b0
原文节选
第二十一条（节选）　县级以上人民政府应当建立稳定支持公益型科研院所的机制，加大财政投入力度；
并列两项任务
-/
def check_44be6c3b5df0_21 : Rule := ⟨"县级以上人民政府", "建立稳定支持公益型科研院所的机制", "加大财政投入力度", []⟩
theorem rule_44be6c3b5df0_21 (x : Record) :
    review check_44be6c3b5df0_21 x = .missing ↔ gap check_44be6c3b5df0_21 x :=
  missing_iff check_44be6c3b5df0_21 x
example : tests check_44be6c3b5df0_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1bc2d20ae
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处、村（居）民委员会应当明确责任人，做好辖区内突发事件应对的有关工作。
并列两项任务
-/
def check_52075afc5d6d_5 : Rule := ⟨"乡（镇）人民政府、街道办事处、村（居）民委员会", "明确责任人", "做好辖区内突发事件应对的有关工作", []⟩
theorem rule_52075afc5d6d_5 (x : Record) :
    review check_52075afc5d6d_5 x = .missing ↔ gap check_52075afc5d6d_5 x :=
  missing_iff check_52075afc5d6d_5 x
example : tests check_52075afc5d6d_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1bc2d20ae
原文节选
第三十二条（节选）　通信管理部门应当组织、协调电信运营企业，优先保障应对突发事件通信系统畅通；
并列两项任务
-/
def check_52075afc5d6d_32 : Rule := ⟨"通信管理部门", "组织、协调电信运营企业", "优先保障应对突发事件通信系统畅通", []⟩
theorem rule_52075afc5d6d_32 (x : Record) :
    review check_52075afc5d6d_32 x = .missing ↔ gap check_52075afc5d6d_32 x :=
  missing_iff check_52075afc5d6d_32 x
example : tests check_52075afc5d6d_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46aafa036ecb
原文节选
第十五条（节选）　国家机关、社会团体、企业事业单位和其他组织应当加强统计基础工作，建立健全原始统计记录、统计台账和统计资料审核、评估、交接及档案管理等制度。
并列两项任务
-/
def check_db7f0d5d78cf_15 : Rule := ⟨"国家机关、社会团体、企业事业单位和其他组织", "加强统计基础工作", "建立健全原始统计记录、统计台账和统计资料审核、评估、交接及档案管理等制度", []⟩
theorem rule_db7f0d5d78cf_15 (x : Record) :
    review check_db7f0d5d78cf_15 x = .missing ↔ gap check_db7f0d5d78cf_15 x :=
  missing_iff check_db7f0d5d78cf_15 x
example : tests check_db7f0d5d78cf_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省绿化造林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d6f799e9148e
原文节选
第二十二条（节选）　煤炭、造纸、人造板和林化工等以木竹为原（材）料的企业应当安排资金，建立人工原（材）料林基地。
并列两项任务
-/
def check_7b28f62dd237_22 : Rule := ⟨"煤炭、造纸、人造板和林化工等以木竹为原（材）料的企业", "安排资金", "建立人工原（材）料林基地", []⟩
theorem rule_7b28f62dd237_22 (x : Record) :
    review check_7b28f62dd237_22 x = .missing ↔ gap check_7b28f62dd237_22 x :=
  missing_iff check_7b28f62dd237_22 x
example : tests check_7b28f62dd237_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第四十七条（节选）　财政、民政、医疗保障等部门、单位应当执行社会保障政策，加强相关社会保险、社会救助、社会福利等政策衔接，保障感染者和病人的基本生活、基本医疗。
并列三项任务
-/
def check_e18947a3f914_47 : Rule := ⟨"财政、民政、医疗保障等部门、单位", "执行社会保障政策", "加强相关社会保险、社会救助、社会福利等政策衔接", ["保障感染者和病人的基本生活、基本医疗"]⟩
theorem rule_e18947a3f914_47 (x : Record) :
    review check_e18947a3f914_47 x = .missing ↔ gap check_e18947a3f914_47 x :=
  missing_iff check_e18947a3f914_47 x
example : tests check_e18947a3f914_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文节选
第十二条（节选）　省、有关州市县人民政府应当安排资金扶持花卉产业的基础性研究和花卉科技创新体系建设，推进花卉科技成果转化，提升花卉产品市场竞争力和产业综合实力，支持建立技术创新联盟，培育创新型花卉企业。
并列五项任务
-/
def check_a9c82b6ba4c4_12 : Rule := ⟨"省、有关州市县人民政府", "安排资金扶持花卉产业的基础性研究和花卉科技创新体系建设", "推进花卉科技成果转化", ["提升花卉产品市场竞争力和产业综合实力", "支持建立技术创新联盟", "培育创新型花卉企业"]⟩
theorem rule_a9c82b6ba4c4_12 (x : Record) :
    review check_a9c82b6ba4c4_12 x = .missing ↔ gap check_a9c82b6ba4c4_12 x :=
  missing_iff check_a9c82b6ba4c4_12 x
example : tests check_a9c82b6ba4c4_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文节选
第十三条（节选）　省农业、林业行政主管部门应当建立花卉种质资源库，定期公布本省重点保护和可供利用的花卉种质资源目录，做好花卉种质资源的收集、鉴定、登记、保存和推荐使用工作。
并列三项任务
-/
def check_a9c82b6ba4c4_13 : Rule := ⟨"省农业、林业行政主管部门", "建立花卉种质资源库", "定期公布本省重点保护和可供利用的花卉种质资源目录", ["做好花卉种质资源的收集、鉴定、登记、保存和推荐使用工作"]⟩
theorem rule_a9c82b6ba4c4_13 (x : Record) :
    review check_a9c82b6ba4c4_13 x = .missing ↔ gap check_a9c82b6ba4c4_13 x :=
  missing_iff check_a9c82b6ba4c4_13 x
example : tests check_a9c82b6ba4c4_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文节选
第十五条（节选）　省、有关州市县人民政府应当加强花卉主产区、花卉产业园区建设，引导企业、专业合作组织和农民进入花卉主产区、花卉产业园区聚集发展；
并列两项任务
-/
def check_a9c82b6ba4c4_15 : Rule := ⟨"省、有关州市县人民政府", "加强花卉主产区、花卉产业园区建设", "引导企业、专业合作组织和农民进入花卉主产区、花卉产业园区聚集发展", []⟩
theorem rule_a9c82b6ba4c4_15 (x : Record) :
    review check_a9c82b6ba4c4_15 x = .missing ↔ gap check_a9c82b6ba4c4_15 x :=
  missing_iff check_a9c82b6ba4c4_15 x
example : tests check_a9c82b6ba4c4_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文节选
第二十三条（节选）　省、有关州市县花卉产业管理机构应当扶持企业、院校、科研机构和个人培育花卉新品种，鼓励与国外育种者联合育种。
并列两项任务
-/
def check_a9c82b6ba4c4_23 : Rule := ⟨"省、有关州市县花卉产业管理机构", "扶持企业、院校、科研机构和个人培育花卉新品种", "鼓励与国外育种者联合育种", []⟩
theorem rule_a9c82b6ba4c4_23 (x : Record) :
    review check_a9c82b6ba4c4_23 x = .missing ↔ gap check_a9c82b6ba4c4_23 x :=
  missing_iff check_a9c82b6ba4c4_23 x
example : tests check_a9c82b6ba4c4_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文节选
第三十五条（节选）　省、有关州市县人民政府应当建立和完善花卉市场风险的防范机制，加强风险预测和风险提示。
并列两项任务
-/
def check_a9c82b6ba4c4_35 : Rule := ⟨"省、有关州市县人民政府", "建立和完善花卉市场风险的防范机制", "加强风险预测和风险提示", []⟩
theorem rule_a9c82b6ba4c4_35 (x : Record) :
    review check_a9c82b6ba4c4_35 x = .missing ↔ gap check_a9c82b6ba4c4_35 x :=
  missing_iff check_a9c82b6ba4c4_35 x
example : tests check_a9c82b6ba4c4_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文节选
第二十六条（节选）　铁路运输企业应当加强铁路营业线施工组织和安全管理，健全分级管理制度，加强安全管控，保障营业线施工安全。
并列四项任务
-/
def check_89d26a5e34bd_26 : Rule := ⟨"铁路运输企业", "加强铁路营业线施工组织和安全管理", "健全分级管理制度", ["加强安全管控", "保障营业线施工安全"]⟩
theorem rule_89d26a5e34bd_26 (x : Record) :
    review check_89d26a5e34bd_26 x = .missing ↔ gap check_89d26a5e34bd_26 x :=
  missing_iff check_89d26a5e34bd_26 x
example : tests check_89d26a5e34bd_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文节选
第三十七条（节选）　当地人民政府应当采取应急措施，组织做好交通疏导、秩序维护、安全保障等工作。
并列两项任务
-/
def check_89d26a5e34bd_37 : Rule := ⟨"当地人民政府", "采取应急措施", "组织做好交通疏导、秩序维护、安全保障等工作", []⟩
theorem rule_89d26a5e34bd_37 (x : Record) :
    review check_89d26a5e34bd_37 x = .missing ↔ gap check_89d26a5e34bd_37 x :=
  missing_iff check_89d26a5e34bd_37 x
example : tests check_89d26a5e34bd_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第五十二条（节选）　管理机构应当组织开展阳宗海保护区内主要出入湖河道截污、治污、疏浚、河道交界断面水质达标等保护工作，开展河道（岸）保洁、绿化、美化等景观改善工作。
并列两项任务
-/
def check_a6c1c93fcfac_52 : Rule := ⟨"管理机构", "组织开展阳宗海保护区内主要出入湖河道截污、治污、疏浚、河道交界断面水质达标等保护工作", "开展河道（岸）保洁、绿化、美化等景观改善工作", []⟩
theorem rule_a6c1c93fcfac_52 (x : Record) :
    review check_a6c1c93fcfac_52 x = .missing ↔ gap check_a6c1c93fcfac_52 x :=
  missing_iff check_a6c1c93fcfac_52 x
example : tests check_a6c1c93fcfac_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df95441e74
原文节选
第二十五条（节选）　各级文化馆（文化站）、图书馆、博物馆、科技馆等公共文化机构应当开展非物质文化遗产的宣传、展示、传播等工作，普及非物质文化遗产保护知识。
并列两项任务
-/
def check_f5ea3bef7e3b_25 : Rule := ⟨"各级文化馆（文化站）、图书馆、博物馆、科技馆等公共文化机构", "开展非物质文化遗产的宣传、展示、传播等工作", "普及非物质文化遗产保护知识", []⟩
theorem rule_f5ea3bef7e3b_25 (x : Record) :
    review check_f5ea3bef7e3b_25 x = .missing ↔ gap check_f5ea3bef7e3b_25 x :=
  missing_iff check_f5ea3bef7e3b_25 x
example : tests check_f5ea3bef7e3b_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
