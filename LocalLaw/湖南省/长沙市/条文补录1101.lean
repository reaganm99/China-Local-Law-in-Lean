import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第五条（节选）　市人民代表大会及其常务委员会应当加强对地方立法工作的组织协调，健全地方立法工作机制，发挥在地方立法工作中的主导作用。
并列三项任务
-/
def check_d3f3ca786257_5 : Rule := ⟨"市人民代表大会及其常务委员会", "加强对地方立法工作的组织协调", "健全地方立法工作机制", ["发挥在地方立法工作中的主导作用"]⟩
theorem rule_d3f3ca786257_5 (x : Record) :
    review check_d3f3ca786257_5 x = .missing ↔ gap check_d3f3ca786257_5 x :=
  missing_iff check_d3f3ca786257_5 x
example : tests check_d3f3ca786257_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第五十五条（节选）　地方性法规实施机关应当做好地方性法规的宣传和培训工作，提高地方性法规的实施效果。
并列两项任务
-/
def check_d3f3ca786257_55 : Rule := ⟨"地方性法规实施机关", "做好地方性法规的宣传和培训工作", "提高地方性法规的实施效果", []⟩
theorem rule_d3f3ca786257_55 (x : Record) :
    review check_d3f3ca786257_55 x = .missing ↔ gap check_d3f3ca786257_55 x :=
  missing_iff check_d3f3ca786257_55 x
example : tests check_d3f3ca786257_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a43dba384ee5
原文节选
第九条（节选）　市、县（市、区）人民政府应当建立中国—非洲经贸博览会城市服务保障机制，发挥平台作用，扩大开放合作。
并列三项任务
-/
def check_3f2aa6336533_9 : Rule := ⟨"市、县（市、区）人民政府", "建立中国—非洲经贸博览会城市服务保障机制", "发挥平台作用", ["扩大开放合作"]⟩
theorem rule_3f2aa6336533_9 (x : Record) :
    review check_3f2aa6336533_9 x = .missing ↔ gap check_3f2aa6336533_9 x :=
  missing_iff check_3f2aa6336533_9 x
example : tests check_3f2aa6336533_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a43dba384ee5
原文节选
第十五条（节选）　市、县（市、区）人民政府以及有关部门应当推动会展与商贸、文化、旅游、体育等领域融合发展，深化资源共享，扩大会展溢出效应。
并列三项任务
-/
def check_3f2aa6336533_15 : Rule := ⟨"市、县（市、区）人民政府以及有关部门", "推动会展与商贸、文化、旅游、体育等领域融合发展", "深化资源共享", ["扩大会展溢出效应"]⟩
theorem rule_3f2aa6336533_15 (x : Record) :
    review check_3f2aa6336533_15 x = .missing ↔ gap check_3f2aa6336533_15 x :=
  missing_iff check_3f2aa6336533_15 x
example : tests check_3f2aa6336533_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a43dba384ee5
原文节选
第十六条（节选）　市、县（市、区）人民政府应当建立大型会展活动综合保障和分级响应机制，组织、协调有关部门做好会展活动报批备案、安全生产、安全保卫、交通疏导、市场监管、广告宣传、公共卫生、应急处置、通关便利、知识产权保护等方面工作，保障会展活动有序实施。
并列三项任务
-/
def check_3f2aa6336533_16 : Rule := ⟨"市、县（市、区）人民政府", "建立大型会展活动综合保障和分级响应机制", "组织、协调有关部门做好会展活动报批备案、安全生产、安全保卫、交通疏导、市场监管、广告宣传、公共卫生、应急处置、通关便利、知识产权保护等方面工作", ["保障会展活动有序实施"]⟩
theorem rule_3f2aa6336533_16 (x : Record) :
    review check_3f2aa6336533_16 x = .missing ↔ gap check_3f2aa6336533_16 x :=
  missing_iff check_3f2aa6336533_16 x
example : tests check_3f2aa6336533_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a43dba384ee5
原文节选
第二十条（节选）　市、县（市、区）人民政府应当完善会展业知识产权保护机制，支持会展企业通过专利申请、商标注册等方式，保护会展名称、标识等无形资产。
并列三项任务
-/
def check_3f2aa6336533_20 : Rule := ⟨"市、县（市、区）人民政府", "完善会展业知识产权保护机制", "支持会展企业通过专利申请、商标注册等方式", ["保护会展名称、标识等无形资产"]⟩
theorem rule_3f2aa6336533_20 (x : Record) :
    review check_3f2aa6336533_20 x = .missing ↔ gap check_3f2aa6336533_20 x :=
  missing_iff check_3f2aa6336533_20 x
example : tests check_3f2aa6336533_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市促进工程机械产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019324b5685c6b51
原文节选
第五条（节选）　市、相关县（市、区）人民政府有关部门应当推动银企对接，引导银行等金融机构对工程机械企业融资加大信贷投放力度，加强对工程机械企业科技创新和技术改造升级的中长期信贷支持；
并列三项任务
-/
def check_7b42d3e9c05b_5 : Rule := ⟨"市、相关县（市、区）人民政府有关部门", "推动银企对接", "引导银行等金融机构对工程机械企业融资加大信贷投放力度", ["加强对工程机械企业科技创新和技术改造升级的中长期信贷支持"]⟩
theorem rule_7b42d3e9c05b_5 (x : Record) :
    review check_7b42d3e9c05b_5 x = .missing ↔ gap check_7b42d3e9c05b_5 x :=
  missing_iff check_7b42d3e9c05b_5 x
example : tests check_7b42d3e9c05b_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市促进工程机械产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019324b5685c6b51
原文节选
第十二条（节选）　市、相关县（市、区）人民政府及有关部门应当加大工程机械产业人才的培养、引进和使用力度，加强研发人才、经营管理人才和技术技能人才队伍建设。
并列两项任务
-/
def check_7b42d3e9c05b_12 : Rule := ⟨"市、相关县（市、区）人民政府及有关部门", "加大工程机械产业人才的培养、引进和使用力度", "加强研发人才、经营管理人才和技术技能人才队伍建设", []⟩
theorem rule_7b42d3e9c05b_12 (x : Record) :
    review check_7b42d3e9c05b_12 x = .missing ↔ gap check_7b42d3e9c05b_12 x :=
  missing_iff check_7b42d3e9c05b_12 x
example : tests check_7b42d3e9c05b_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市促进工程机械产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019324b5685c6b51
原文节选
第十三条（节选）　市、相关县（市、区）人民政府有关部门、工业园区管理机构应当建立常态化的政企沟通机制，听取工程机械企业的意见和诉求，帮助工程机械企业解决生产经营中遇到的困难和问题。
并列三项任务
-/
def check_7b42d3e9c05b_13 : Rule := ⟨"市、相关县（市、区）人民政府有关部门、工业园区管理机构", "建立常态化的政企沟通机制", "听取工程机械企业的意见和诉求", ["帮助工程机械企业解决生产经营中遇到的困难和问题"]⟩
theorem rule_7b42d3e9c05b_13 (x : Record) :
    review check_7b42d3e9c05b_13 x = .missing ↔ gap check_7b42d3e9c05b_13 x :=
  missing_iff check_7b42d3e9c05b_13 x
example : tests check_7b42d3e9c05b_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文节选
第四条（节选）　市、区县（市）人民政府应当建立由公安、农业（畜牧）、城市管理、卫生、住房和城乡建设、工商、财政、发改（价格）等行政管理部门参加的养犬管理协调工作机制，组织协调本辖区内的养犬管理工作，并保障本级养犬管理工作经费。
并列三项任务
-/
def check_ec363f4c69fb_4 : Rule := ⟨"市、区县（市）人民政府", "建立由公安、农业（畜牧）、城市管理、卫生、住房和城乡建设、工商、财政、发改（价格）等行政管理部门参加的养犬管理协调工作机制", "组织协调本辖区内的养犬管理工作", ["并保障本级养犬管理工作经费"]⟩
theorem rule_ec363f4c69fb_4 (x : Record) :
    review check_ec363f4c69fb_4 x = .missing ↔ gap check_ec363f4c69fb_4 x :=
  missing_iff check_ec363f4c69fb_4 x
example : tests check_ec363f4c69fb_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a
原文节选
第六条（节选）　乡镇人民政府应当加强村民住宅建设管理服务工作队伍建设，提高村民住宅建设管理服务工作水平。
并列两项任务
-/
def check_3b7e8ad42dc8_6 : Rule := ⟨"乡镇人民政府", "加强村民住宅建设管理服务工作队伍建设", "提高村民住宅建设管理服务工作水平", []⟩
theorem rule_3b7e8ad42dc8_6 (x : Record) :
    review check_3b7e8ad42dc8_6 x = .missing ↔ gap check_3b7e8ad42dc8_6 x :=
  missing_iff check_3b7e8ad42dc8_6 x
example : tests check_3b7e8ad42dc8_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第十八条（节选）　有关行政管理部门应当加强对历史文化街区的保护，完善街区内的基础设施和公用设施，改善人居环境。
并列三项任务
-/
def check_8cd18d6a2722_18 : Rule := ⟨"有关行政管理部门", "加强对历史文化街区的保护", "完善街区内的基础设施和公用设施", ["改善人居环境"]⟩
theorem rule_8cd18d6a2722_18 (x : Record) :
    review check_8cd18d6a2722_18 x = .missing ↔ gap check_8cd18d6a2722_18 x :=
  missing_iff check_8cd18d6a2722_18 x
example : tests check_8cd18d6a2722_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第四条（节选）　市人民政府应当保障城市公共客运的优先发展，鼓励社会资本投资城市公共客运，依法保护合法经营，引导和鼓励规模经营。
并列四项任务
-/
def check_186f49e2f736_4 : Rule := ⟨"市人民政府", "保障城市公共客运的优先发展", "鼓励社会资本投资城市公共客运", ["依法保护合法经营", "引导和鼓励规模经营"]⟩
theorem rule_186f49e2f736_4 (x : Record) :
    review check_186f49e2f736_4 x = .missing ↔ gap check_186f49e2f736_4 x :=
  missing_iff check_186f49e2f736_4 x
example : tests check_186f49e2f736_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第二十四条（节选）　市、区人民政府应当加强对犬只及其它宠物的管理，定期组织公安、畜牧、卫生等部门对无证的犬只进行清理。
并列两项任务
-/
def check_936d43f730bf_24 : Rule := ⟨"市、区人民政府", "加强对犬只及其它宠物的管理", "定期组织公安、畜牧、卫生等部门对无证的犬只进行清理", []⟩
theorem rule_936d43f730bf_24 (x : Record) :
    review check_936d43f730bf_24 x = .missing ↔ gap check_936d43f730bf_24 x :=
  missing_iff check_936d43f730bf_24 x
example : tests check_936d43f730bf_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第二十九条（节选）　浏阳市人民政府应当加强对近现代重要史迹的研究和宣传，推动自然生态旅游、历史文化旅游、民俗风情旅游相融合。
并列两项任务
-/
def check_23dc8af0ed94_29 : Rule := ⟨"浏阳市人民政府", "加强对近现代重要史迹的研究和宣传", "推动自然生态旅游、历史文化旅游、民俗风情旅游相融合", []⟩
theorem rule_23dc8af0ed94_29 (x : Record) :
    review check_23dc8af0ed94_29 x = .missing ↔ gap check_23dc8af0ed94_29 x :=
  missing_iff check_23dc8af0ed94_29 x
example : tests check_23dc8af0ed94_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第三十七条（节选）　浏阳市人民政府应当加强大围山区域内环境卫生基础设施建设，建立科学合理的生活垃圾分类、收集、处置模式，推进生活垃圾的无害化处理。
并列三项任务
-/
def check_23dc8af0ed94_37 : Rule := ⟨"浏阳市人民政府", "加强大围山区域内环境卫生基础设施建设", "建立科学合理的生活垃圾分类、收集、处置模式", ["推进生活垃圾的无害化处理"]⟩
theorem rule_23dc8af0ed94_37 (x : Record) :
    review check_23dc8af0ed94_37 x = .missing ↔ gap check_23dc8af0ed94_37 x :=
  missing_iff check_23dc8af0ed94_37 x
example : tests check_23dc8af0ed94_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第十三条（节选）　民政行政主管部门以及街道办事处、乡镇人民政府应当加强居家养老服务设施的公益宣传，做好居家养老服务设施选址的解释工作。
并列两项任务
-/
def check_74641ee329ee_13 : Rule := ⟨"民政行政主管部门以及街道办事处、乡镇人民政府", "加强居家养老服务设施的公益宣传", "做好居家养老服务设施选址的解释工作", []⟩
theorem rule_74641ee329ee_13 (x : Record) :
    review check_74641ee329ee_13 x = .missing ↔ gap check_74641ee329ee_13 x :=
  missing_iff check_74641ee329ee_13 x
example : tests check_74641ee329ee_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第四十三条（节选）　市、区县（市）民政行政主管等有关部门应当完善居家养老服务投诉举报机制，受理并处理有关投诉和举报，保障老年人的合法权益，维护居家养老服务的正常秩序。
并列四项任务
-/
def check_74641ee329ee_43 : Rule := ⟨"市、区县（市）民政行政主管等有关部门", "完善居家养老服务投诉举报机制", "受理并处理有关投诉和举报", ["保障老年人的合法权益", "维护居家养老服务的正常秩序"]⟩
theorem rule_74641ee329ee_43 (x : Record) :
    review check_74641ee329ee_43 x = .missing ↔ gap check_74641ee329ee_43 x :=
  missing_iff check_74641ee329ee_43 x
example : tests check_74641ee329ee_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第八条（节选）　国家机关、企业事业单位、人民团体以及其他社会组织应当建立健全内部治安保卫机制，落实各项内部安全防范措施。
并列两项任务
-/
def check_0031ec4127a1_8 : Rule := ⟨"国家机关、企业事业单位、人民团体以及其他社会组织", "建立健全内部治安保卫机制", "落实各项内部安全防范措施", []⟩
theorem rule_0031ec4127a1_8 (x : Record) :
    review check_0031ec4127a1_8 x = .missing ↔ gap check_0031ec4127a1_8 x :=
  missing_iff check_0031ec4127a1_8 x
example : tests check_0031ec4127a1_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第十一条（节选）　市、区县（市）人民政府应当建立健全应急处置联动机制，建设突发事件应急指挥系统，完善各类突发事件应急预案，定期开展应急演练。
并列四项任务
-/
def check_0031ec4127a1_11 : Rule := ⟨"市、区县（市）人民政府", "建立健全应急处置联动机制", "建设突发事件应急指挥系统", ["完善各类突发事件应急预案", "定期开展应急演练"]⟩
theorem rule_0031ec4127a1_11 (x : Record) :
    review check_0031ec4127a1_11 x = .missing ↔ gap check_0031ec4127a1_11 x :=
  missing_iff check_0031ec4127a1_11 x
example : tests check_0031ec4127a1_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第十二条（节选）　市、区县（市）平安建设组织协调机构及成员单位应当组织开展平安文化建设，推进社会主义核心价值观教育、法治文化教育和安全教育。
并列两项任务
-/
def check_0031ec4127a1_12 : Rule := ⟨"市、区县（市）平安建设组织协调机构及成员单位", "组织开展平安文化建设", "推进社会主义核心价值观教育、法治文化教育和安全教育", []⟩
theorem rule_0031ec4127a1_12 (x : Record) :
    review check_0031ec4127a1_12 x = .missing ↔ gap check_0031ec4127a1_12 x :=
  missing_iff check_0031ec4127a1_12 x
example : tests check_0031ec4127a1_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第三十二条（节选）　市、区县（市）人民政府应当建立健全打击治理电信网络诈骗协调工作机制，统筹本地区打击治理电信网络诈骗工作。
并列两项任务
-/
def check_0031ec4127a1_32 : Rule := ⟨"市、区县（市）人民政府", "建立健全打击治理电信网络诈骗协调工作机制", "统筹本地区打击治理电信网络诈骗工作", []⟩
theorem rule_0031ec4127a1_32 (x : Record) :
    review check_0031ec4127a1_32 x = .missing ↔ gap check_0031ec4127a1_32 x :=
  missing_iff check_0031ec4127a1_32 x
example : tests check_0031ec4127a1_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第三十五条（节选）　市、区县（市）平安建设组织协调机构应当建立健全矛盾纠纷多元化解机制，发挥调解、仲裁、公证、行政复议、行政裁决、诉讼等作用，促进社会矛盾纠纷及时有效化解。
并列三项任务
-/
def check_0031ec4127a1_35 : Rule := ⟨"市、区县（市）平安建设组织协调机构", "建立健全矛盾纠纷多元化解机制", "发挥调解、仲裁、公证、行政复议、行政裁决、诉讼等作用", ["促进社会矛盾纠纷及时有效化解"]⟩
theorem rule_0031ec4127a1_35 (x : Record) :
    review check_0031ec4127a1_35 x = .missing ↔ gap check_0031ec4127a1_35 x :=
  missing_iff check_0031ec4127a1_35 x
example : tests check_0031ec4127a1_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第三十七条（节选）　市、区县（市）人民政府应当建立健全行政调解工作机制，明确行政调解范围，规范行政调解程序。
并列三项任务
-/
def check_0031ec4127a1_37 : Rule := ⟨"市、区县（市）人民政府", "建立健全行政调解工作机制", "明确行政调解范围", ["规范行政调解程序"]⟩
theorem rule_0031ec4127a1_37 (x : Record) :
    review check_0031ec4127a1_37 x = .missing ↔ gap check_0031ec4127a1_37 x :=
  missing_iff check_0031ec4127a1_37 x
example : tests check_0031ec4127a1_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第三十九条（节选）　司法行政部门应当支持公证机构依法履行职责，充分发挥公证在矛盾纠纷多元化解中的作用。
并列两项任务
-/
def check_0031ec4127a1_39 : Rule := ⟨"司法行政部门", "支持公证机构依法履行职责", "充分发挥公证在矛盾纠纷多元化解中的作用", []⟩
theorem rule_0031ec4127a1_39 (x : Record) :
    review check_0031ec4127a1_39 x = .missing ↔ gap check_0031ec4127a1_39 x :=
  missing_iff check_0031ec4127a1_39 x
example : tests check_0031ec4127a1_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文节选
第十一条（节选）　餐饮行业协会应当加强自律，建立健全行业公约，引导餐饮服务经营者有效防止餐饮浪费。
并列三项任务
-/
def check_e183ce488332_11 : Rule := ⟨"餐饮行业协会", "加强自律", "建立健全行业公约", ["引导餐饮服务经营者有效防止餐饮浪费"]⟩
theorem rule_e183ce488332_11 (x : Record) :
    review check_e183ce488332_11 x = .missing ↔ gap check_e183ce488332_11 x :=
  missing_iff check_e183ce488332_11 x
example : tests check_e183ce488332_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ea78776d44
原文节选
第十四条（节选）　市、县（市、区）档案主管部门应当加强本行政区域档案信息化工作，推进数字档案馆、档案室建设。
并列两项任务
-/
def check_d59dc1d78fec_14 : Rule := ⟨"市、县（市、区）档案主管部门", "加强本行政区域档案信息化工作", "推进数字档案馆、档案室建设", []⟩
theorem rule_d59dc1d78fec_14 (x : Record) :
    review check_d59dc1d78fec_14 x = .missing ↔ gap check_d59dc1d78fec_14 x :=
  missing_iff check_d59dc1d78fec_14 x
example : tests check_d59dc1d78fec_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ea78776d44
原文节选
第十五条（节选）　市、县（市、区）档案主管部门应当加强档案执法队伍建设，加强档案监督检查，依法查处档案违法行为。
并列三项任务
-/
def check_d59dc1d78fec_15 : Rule := ⟨"市、县（市、区）档案主管部门", "加强档案执法队伍建设", "加强档案监督检查", ["依法查处档案违法行为"]⟩
theorem rule_d59dc1d78fec_15 (x : Record) :
    review check_d59dc1d78fec_15 x = .missing ↔ gap check_d59dc1d78fec_15 x :=
  missing_iff check_d59dc1d78fec_15 x
example : tests check_d59dc1d78fec_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文节选
第四条（节选）　市、区县（市）人民政府应当加强对殡葬管理工作的领导，建立健全殡葬管理工作协调机制，统筹、协调、督促和指导有关部门在各自职责范围内做好殡葬管理工作。
并列三项任务
-/
def check_7017398b2769_4 : Rule := ⟨"市、区县（市）人民政府", "加强对殡葬管理工作的领导", "建立健全殡葬管理工作协调机制", ["统筹、协调、督促和指导有关部门在各自职责范围内做好殡葬管理工作"]⟩
theorem rule_7017398b2769_4 (x : Record) :
    review check_7017398b2769_4 x = .missing ↔ gap check_7017398b2769_4 x :=
  missing_iff check_7017398b2769_4 x
example : tests check_7017398b2769_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第二十三条（节选）　市、区、县（市）人民政府应当加强农业灌溉的节水管理，组织修建节水灌溉工程设施，改造原有非节水灌溉工程设施，推广喷灌、滴灌、渗灌等节水灌溉技术，提高灌溉水的有效利用率。
并列五项任务
-/
def check_93c037c72ffe_23 : Rule := ⟨"市、区、县（市）人民政府", "加强农业灌溉的节水管理", "组织修建节水灌溉工程设施", ["改造原有非节水灌溉工程设施", "推广喷灌、滴灌、渗灌等节水灌溉技术", "提高灌溉水的有效利用率"]⟩
theorem rule_93c037c72ffe_23 (x : Record) :
    review check_93c037c72ffe_23 x = .missing ↔ gap check_93c037c72ffe_23 x :=
  missing_iff check_93c037c72ffe_23 x
example : tests check_93c037c72ffe_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第三十三条（节选）　市、区、县（市）人民政府应当加强饮用水备用水源的规划、建设和保护，保障饮用水安全。
并列两项任务
-/
def check_93c037c72ffe_33 : Rule := ⟨"市、区、县（市）人民政府", "加强饮用水备用水源的规划、建设和保护", "保障饮用水安全", []⟩
theorem rule_93c037c72ffe_33 (x : Record) :
    review check_93c037c72ffe_33 x = .missing ↔ gap check_93c037c72ffe_33 x :=
  missing_iff check_93c037c72ffe_33 x
example : tests check_93c037c72ffe_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第三十九条（节选）　市、区、县（市）人民政府应当加强水工程及设施保护，划定保护范围，明确权属关系，落实管理维护责任。
并列四项任务
-/
def check_93c037c72ffe_39 : Rule := ⟨"市、区、县（市）人民政府", "加强水工程及设施保护", "划定保护范围", ["明确权属关系", "落实管理维护责任"]⟩
theorem rule_93c037c72ffe_39 (x : Record) :
    review check_93c037c72ffe_39 x = .missing ↔ gap check_93c037c72ffe_39 x :=
  missing_iff check_93c037c72ffe_39 x
example : tests check_93c037c72ffe_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第四十条（节选）　市、区、县（市）人民政府应当加强水资源信息系统建设，逐步完善水资源保护监测评估体系。
并列两项任务
-/
def check_93c037c72ffe_40 : Rule := ⟨"市、区、县（市）人民政府", "加强水资源信息系统建设", "逐步完善水资源保护监测评估体系", []⟩
theorem rule_93c037c72ffe_40 (x : Record) :
    review check_93c037c72ffe_40 x = .missing ↔ gap check_93c037c72ffe_40 x :=
  missing_iff check_93c037c72ffe_40 x
example : tests check_93c037c72ffe_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第二十七条（节选）　市、区县（市）人民政府应当制定具体方案，促进再生水利用率逐步提高。
并列两项任务
-/
def check_4f541893adba_27 : Rule := ⟨"市、区县（市）人民政府", "制定具体方案", "促进再生水利用率逐步提高", []⟩
theorem rule_4f541893adba_27 (x : Record) :
    review check_4f541893adba_27 x = .missing ↔ gap check_4f541893adba_27 x :=
  missing_iff check_4f541893adba_27 x
example : tests check_4f541893adba_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市炭河里遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb11a1dd776b
原文节选
第二十三条（节选）　水行政主管部门和黄材水库灌区管理机构应当加强对河道、水库的监测，采取有效措施预防水流环境对遗址本体的影响。
并列两项任务
-/
def check_fe561022b93d_23 : Rule := ⟨"水行政主管部门和黄材水库灌区管理机构", "加强对河道、水库的监测", "采取有效措施预防水流环境对遗址本体的影响", []⟩
theorem rule_fe561022b93d_23 (x : Record) :
    review check_fe561022b93d_23 x = .missing ↔ gap check_fe561022b93d_23 x :=
  missing_iff check_fe561022b93d_23 x
example : tests check_fe561022b93d_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市烟花爆竹安全生产与产业引导条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86dcfe4208db
原文节选
第三十六条（节选）　浏阳市、宁乡市人民政府应当支持本区域内烟花爆竹检验检测机构的发展和创新，鼓励企业建立出厂检验检测室，维护烟花爆竹检验检测公平竞争秩序。
并列三项任务
-/
def check_414fb8b19e32_36 : Rule := ⟨"浏阳市、宁乡市人民政府", "支持本区域内烟花爆竹检验检测机构的发展和创新", "鼓励企业建立出厂检验检测室", ["维护烟花爆竹检验检测公平竞争秩序"]⟩
theorem rule_414fb8b19e32_36 (x : Record) :
    review check_414fb8b19e32_36 x = .missing ↔ gap check_414fb8b19e32_36 x :=
  missing_iff check_414fb8b19e32_36 x
example : tests check_414fb8b19e32_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市烟花爆竹安全生产与产业引导条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86dcfe4208db
原文节选
第四十三条（节选）　长沙市及浏阳市、宁乡市人民政府应当加强与周边烟花爆竹产区的合作，推动湘赣烟花爆竹安全生产示范区建设。
并列两项任务
-/
def check_414fb8b19e32_43 : Rule := ⟨"长沙市及浏阳市、宁乡市人民政府", "加强与周边烟花爆竹产区的合作", "推动湘赣烟花爆竹安全生产示范区建设", []⟩
theorem rule_414fb8b19e32_43 (x : Record) :
    review check_414fb8b19e32_43 x = .missing ↔ gap check_414fb8b19e32_43 x :=
  missing_iff check_414fb8b19e32_43 x
example : tests check_414fb8b19e32_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市爱国卫生工作若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfce57d943e56
原文节选
第六条（节选）　国家机关、社会团体、企业事业单位及其他组织应当建立健全爱国卫生管理制度，组织本单位职工参加爱国卫生活动。
并列两项任务
-/
def check_372cb2d91895_6 : Rule := ⟨"国家机关、社会团体、企业事业单位及其他组织", "建立健全爱国卫生管理制度", "组织本单位职工参加爱国卫生活动", []⟩
theorem rule_372cb2d91895_6 (x : Record) :
    review check_372cb2d91895_6 x = .missing ↔ gap check_372cb2d91895_6 x :=
  missing_iff check_372cb2d91895_6 x
example : tests check_372cb2d91895_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市爱国卫生工作若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfce57d943e56
原文节选
第九条（节选）　市、区县（市）人民政府应当建立健全城乡环境卫生长效管理机制，持续推进城中村、城乡结合部、车站、建筑工地等重点区域的环境卫生整治；
并列两项任务
-/
def check_372cb2d91895_9 : Rule := ⟨"市、区县（市）人民政府", "建立健全城乡环境卫生长效管理机制", "持续推进城中村、城乡结合部、车站、建筑工地等重点区域的环境卫生整治", []⟩
theorem rule_372cb2d91895_9 (x : Record) :
    review check_372cb2d91895_9 x = .missing ↔ gap check_372cb2d91895_9 x :=
  missing_iff check_372cb2d91895_9 x
example : tests check_372cb2d91895_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第十四条（节选）　市人民政府应当建立健全本行政区域内生活垃圾跨区域处理阶梯式计费和跨区域处理环境补偿等制度，促进生活垃圾源头减量。
并列两项任务
-/
def check_9a13eacbc090_14 : Rule := ⟨"市人民政府", "建立健全本行政区域内生活垃圾跨区域处理阶梯式计费和跨区域处理环境补偿等制度", "促进生活垃圾源头减量", []⟩
theorem rule_9a13eacbc090_14 (x : Record) :
    review check_9a13eacbc090_14 x = .missing ↔ gap check_9a13eacbc090_14 x :=
  missing_iff check_9a13eacbc090_14 x
example : tests check_9a13eacbc090_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市自动驾驶汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4
原文节选
第六条（节选）　市和县（市、区）人民政府应当统筹运用财政性资金、产业发展基金等，支持自动驾驶汽车技术创新、推广应用、标准制定、基础设施建设等事项。
并列两项任务
-/
def check_4f34282a3343_6 : Rule := ⟨"市和县（市、区）人民政府", "统筹运用财政性资金、产业发展基金等", "支持自动驾驶汽车技术创新、推广应用、标准制定、基础设施建设等事项", []⟩
theorem rule_4f34282a3343_6 (x : Record) :
    review check_4f34282a3343_6 x = .missing ↔ gap check_4f34282a3343_6 x :=
  missing_iff check_4f34282a3343_6 x
example : tests check_4f34282a3343_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市自动驾驶汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4
原文节选
第十七条（节选）　市和县（市、区）人民政府应当支持自动驾驶汽车与智慧交通、智慧城市深度融合，构建实时动态感知、协同决策规划、远程控制与管理的运营管理体系。
并列两项任务
-/
def check_4f34282a3343_17 : Rule := ⟨"市和县（市、区）人民政府", "支持自动驾驶汽车与智慧交通、智慧城市深度融合", "构建实时动态感知、协同决策规划、远程控制与管理的运营管理体系", []⟩
theorem rule_4f34282a3343_17 (x : Record) :
    review check_4f34282a3343_17 x = .missing ↔ gap check_4f34282a3343_17 x :=
  missing_iff check_4f34282a3343_17 x
example : tests check_4f34282a3343_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市自动驾驶汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4
原文节选
第二十七条（节选）　市网络安全和信息化、工业和信息化、公安、交通运输、数据、消防救援等部门应当建立自动驾驶汽车安全管理联动机制，构建覆盖自动驾驶汽车生产企业、电子零部件供应商、网络运营商、服务提供商等产业链关键环节的安全责任体系，完善风险评估、等级测评、监测预警、应急响应等机制。
并列三项任务
-/
def check_4f34282a3343_27 : Rule := ⟨"市网络安全和信息化、工业和信息化、公安、交通运输、数据、消防救援等部门", "建立自动驾驶汽车安全管理联动机制", "构建覆盖自动驾驶汽车生产企业、电子零部件供应商、网络运营商、服务提供商等产业链关键环节的安全责任体系", ["完善风险评估、等级测评、监测预警、应急响应等机制"]⟩
theorem rule_4f34282a3343_27 (x : Record) :
    review check_4f34282a3343_27 x = .missing ↔ gap check_4f34282a3343_27 x :=
  missing_iff check_4f34282a3343_27 x
example : tests check_4f34282a3343_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817db085877
原文节选
第二十二条（节选）　市、区、县（市）蔬菜行政主管部门应当推广和应用新技术，采取多种形式对基地生产经营者进行技术指导和技术培训，提高蔬菜基地生产经营者安全生产意识和科学种菜水平。
并列三项任务
-/
def check_3da03c6a3dc5_22 : Rule := ⟨"市、区、县（市）蔬菜行政主管部门", "推广和应用新技术", "采取多种形式对基地生产经营者进行技术指导和技术培训", ["提高蔬菜基地生产经营者安全生产意识和科学种菜水平"]⟩
theorem rule_3da03c6a3dc5_22 (x : Record) :
    review check_3da03c6a3dc5_22 x = .missing ↔ gap check_3da03c6a3dc5_22 x :=
  missing_iff check_3da03c6a3dc5_22 x
example : tests check_3da03c6a3dc5_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817db085877
原文节选
第二十四条（节选）　市、区、县（市）人民政府应当加强蔬菜市场建设和蔬菜市场应急供应的调控，扶持建设多元化的蔬菜流通服务体系，引导蔬菜基地与蔬菜批发市场、农贸市场、大型连锁超市等实现产销对接，鼓励发展蔬菜连锁经营、直供配送、电子商务等新型流通业态。
并列四项任务
-/
def check_3da03c6a3dc5_24 : Rule := ⟨"市、区、县（市）人民政府", "加强蔬菜市场建设和蔬菜市场应急供应的调控", "扶持建设多元化的蔬菜流通服务体系", ["引导蔬菜基地与蔬菜批发市场、农贸市场、大型连锁超市等实现产销对接", "鼓励发展蔬菜连锁经营、直供配送、电子商务等新型流通业态"]⟩
theorem rule_3da03c6a3dc5_24 (x : Record) :
    review check_3da03c6a3dc5_24 x = .missing ↔ gap check_3da03c6a3dc5_24 x :=
  missing_iff check_3da03c6a3dc5_24 x
example : tests check_3da03c6a3dc5_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第二十七条（节选）　轨道交通建设单位、施工单位应当建立安全生产预警和应急协调机制，建立健全事故预防、报告和处理制度，编制综合预案、专项预案和现场应急处置方案，并组织全员培训和演练，实行建设项目安全监测动态管理。
并列五项任务
-/
def check_22e2bec29548_27 : Rule := ⟨"轨道交通建设单位、施工单位", "建立安全生产预警和应急协调机制", "建立健全事故预防、报告和处理制度", ["编制综合预案、专项预案和现场应急处置方案", "并组织全员培训和演练", "实行建设项目安全监测动态管理"]⟩
theorem rule_22e2bec29548_27 (x : Record) :
    review check_22e2bec29548_27 x = .missing ↔ gap check_22e2bec29548_27 x :=
  missing_iff check_22e2bec29548_27 x
example : tests check_22e2bec29548_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
