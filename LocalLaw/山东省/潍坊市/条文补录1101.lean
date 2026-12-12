import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《潍坊市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对优化营商环境工作的领导，建立健全协调机制，明确优化营商环境工作的主管部门。
并列三项任务
-/
def check_a219ed69cdee_3 : Rule := ⟨"市、县（市、区）人民政府", "加强对优化营商环境工作的领导", "建立健全协调机制", ["明确优化营商环境工作的主管部门"]⟩
theorem rule_a219ed69cdee_3 (x : Record) :
    review check_a219ed69cdee_3 x = .missing ↔ gap check_a219ed69cdee_3 x :=
  missing_iff check_a219ed69cdee_3 x
example : tests check_a219ed69cdee_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880
原文节选
第十条（节选）　市、县（市、区）人民政府应当建立和完善政府性融资担保体系，建立健全资本补充机制和风险补偿机制。
并列两项任务
-/
def check_a219ed69cdee_10 : Rule := ⟨"市、县（市、区）人民政府", "建立和完善政府性融资担保体系", "建立健全资本补充机制和风险补偿机制", []⟩
theorem rule_a219ed69cdee_10 (x : Record) :
    review check_a219ed69cdee_10 x = .missing ↔ gap check_a219ed69cdee_10 x :=
  missing_iff check_a219ed69cdee_10 x
example : tests check_a219ed69cdee_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880
原文节选
第十一条（节选）　市、县（市、区）人民政府应当建立完善对市场主体创新创业的扶持政策和激励措施，统筹安排各类专项资金，提供创新创业孵化服务。
并列三项任务
-/
def check_a219ed69cdee_11 : Rule := ⟨"市、县（市、区）人民政府", "建立完善对市场主体创新创业的扶持政策和激励措施", "统筹安排各类专项资金", ["提供创新创业孵化服务"]⟩
theorem rule_a219ed69cdee_11 (x : Record) :
    review check_a219ed69cdee_11 x = .missing ↔ gap check_a219ed69cdee_11 x :=
  missing_iff check_a219ed69cdee_11 x
example : tests check_a219ed69cdee_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880
原文节选
第十四条（节选）　市、县（市、区）人民政府及有关部门应当完善工作流程，及时处理行业协会商会提出的意见、建议。
并列两项任务
-/
def check_a219ed69cdee_14 : Rule := ⟨"市、县（市、区）人民政府及有关部门", "完善工作流程", "及时处理行业协会商会提出的意见、建议", []⟩
theorem rule_a219ed69cdee_14 (x : Record) :
    review check_a219ed69cdee_14 x = .missing ↔ gap check_a219ed69cdee_14 x :=
  missing_iff check_a219ed69cdee_14 x
example : tests check_a219ed69cdee_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880
原文节选
第二十四条（节选）　人力资源社会保障部门应当完善公共就业服务体系，整合就业服务资源，健全余缺调剂机制，支持劳动者灵活就业、市场主体共享用工。
并列四项任务
-/
def check_a219ed69cdee_24 : Rule := ⟨"人力资源社会保障部门", "完善公共就业服务体系", "整合就业服务资源", ["健全余缺调剂机制", "支持劳动者灵活就业、市场主体共享用工"]⟩
theorem rule_a219ed69cdee_24 (x : Record) :
    review check_a219ed69cdee_24 x = .missing ↔ gap check_a219ed69cdee_24 x :=
  missing_iff check_a219ed69cdee_24 x
example : tests check_a219ed69cdee_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市会展业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bac5fa3562aed
原文节选
第六条（节选）　市、县（市、区）人民政府应当建立会展业发展领导协调机制，研究解决会展业发展的重大问题，协调重大会展活动的组织实施、服务保障、规范管理等工作。
并列三项任务
-/
def check_f2fc287c1390_6 : Rule := ⟨"市、县（市、区）人民政府", "建立会展业发展领导协调机制", "研究解决会展业发展的重大问题", ["协调重大会展活动的组织实施、服务保障、规范管理等工作"]⟩
theorem rule_f2fc287c1390_6 (x : Record) :
    review check_f2fc287c1390_6 x = .missing ↔ gap check_f2fc287c1390_6 x :=
  missing_iff check_f2fc287c1390_6 x
example : tests check_f2fc287c1390_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第五十二条（节选）　市人民代表大会及其常务委员会应当完善立法工作机制，采取立法工作专班等形式，加强对法规项目立法进程的统筹协调和法规内容的审核把关，提高地方立法质量和效率。
并列四项任务
-/
def check_644c50a64345_52 : Rule := ⟨"市人民代表大会及其常务委员会", "完善立法工作机制", "采取立法工作专班等形式", ["加强对法规项目立法进程的统筹协调和法规内容的审核把关", "提高地方立法质量和效率"]⟩
theorem rule_644c50a64345_52 (x : Record) :
    review check_644c50a64345_52 x = .missing ↔ gap check_644c50a64345_52 x :=
  missing_iff check_644c50a64345_52 x
example : tests check_644c50a64345_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第三十八条（节选）　相关行业主管部门应当组织传统工匠职业技能认定，建立传统工匠等级评定体系。
并列两项任务
-/
def check_25ca18dd5896_38 : Rule := ⟨"相关行业主管部门", "组织传统工匠职业技能认定", "建立传统工匠等级评定体系", []⟩
theorem rule_25ca18dd5896_38 (x : Record) :
    review check_25ca18dd5896_38 x = .missing ↔ gap check_25ca18dd5896_38 x :=
  missing_iff check_25ca18dd5896_38 x
example : tests check_25ca18dd5896_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市古树后备资源保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131a726b1dc7
原文节选
第十一条（节选）　市、县（市、区）人民政府及其有关部门应当加强对古树后备资源保护的科学研究，推广应用科研成果，加强宣传教育，普及保护知识，提高保护和管理水平。
并列五项任务
-/
def check_a93356ec1a65_11 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强对古树后备资源保护的科学研究", "推广应用科研成果", ["加强宣传教育", "普及保护知识", "提高保护和管理水平"]⟩
theorem rule_a93356ec1a65_11 (x : Record) :
    review check_a93356ec1a65_11 x = .missing ↔ gap check_a93356ec1a65_11 x :=
  missing_iff check_a93356ec1a65_11 x
example : tests check_a93356ec1a65_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第二十条（节选）　县（市、区）人民政府应当制定计划，加快已建成城镇居住区公共服务设施的适老化无障碍改造，推进老旧小区的坡道、楼梯扶手、电梯等与老年人日常生活密切相关的生活服务设施的改造和安装。
并列三项任务
-/
def check_00a3dc253861_20 : Rule := ⟨"县（市、区）人民政府", "制定计划", "加快已建成城镇居住区公共服务设施的适老化无障碍改造", ["推进老旧小区的坡道、楼梯扶手、电梯等与老年人日常生活密切相关的生活服务设施的改造和安装"]⟩
theorem rule_00a3dc253861_20 (x : Record) :
    review check_00a3dc253861_20 x = .missing ↔ gap check_00a3dc253861_20 x :=
  missing_iff check_00a3dc253861_20 x
example : tests check_00a3dc253861_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当整合养老服务、医疗卫生等资源，统筹推进覆盖城乡的养老服务网络。
并列两项任务
-/
def check_00a3dc253861_24 : Rule := ⟨"市、县（市、区）人民政府", "整合养老服务、医疗卫生等资源", "统筹推进覆盖城乡的养老服务网络", []⟩
theorem rule_00a3dc253861_24 (x : Record) :
    review check_00a3dc253861_24 x = .missing ↔ gap check_00a3dc253861_24 x :=
  missing_iff check_00a3dc253861_24 x
example : tests check_00a3dc253861_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第三十一条（节选）　市、县（市、区）人民政府及其有关部门应当推广符合老年人需求特点的人工智能、虚拟现实等新兴技术，推进智能可穿戴设备、便携式健康监测设备、智能养老监护设备、家庭服务机器人等智能养老服务产品在居家和社区养老服务中的应用。
并列两项任务
-/
def check_00a3dc253861_31 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "推广符合老年人需求特点的人工智能、虚拟现实等新兴技术", "推进智能可穿戴设备、便携式健康监测设备、智能养老监护设备、家庭服务机器人等智能养老服务产品在居家和社区养老服务中的应用", []⟩
theorem rule_00a3dc253861_31 (x : Record) :
    review check_00a3dc253861_31 x = .missing ↔ gap check_00a3dc253861_31 x :=
  missing_iff check_00a3dc253861_31 x
example : tests check_00a3dc253861_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当鼓励、引导养老机构利用自身设施、服务资源和服务队伍，开展居家和社区养老服务。
并列两项任务
-/
def check_00a3dc253861_32 : Rule := ⟨"市、县（市、区）人民政府", "鼓励、引导养老机构利用自身设施、服务资源和服务队伍", "开展居家和社区养老服务", []⟩
theorem rule_00a3dc253861_32 (x : Record) :
    review check_00a3dc253861_32 x = .missing ↔ gap check_00a3dc253861_32 x :=
  missing_iff check_00a3dc253861_32 x
example : tests check_00a3dc253861_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当推动国有经济在养老基础设施领域布局，引导国有资本参与居家和社区养老服务。
并列两项任务
-/
def check_00a3dc253861_36 : Rule := ⟨"市、县（市、区）人民政府", "推动国有经济在养老基础设施领域布局", "引导国有资本参与居家和社区养老服务", []⟩
theorem rule_00a3dc253861_36 (x : Record) :
    review check_00a3dc253861_36 x = .missing ↔ gap check_00a3dc253861_36 x :=
  missing_iff check_00a3dc253861_36 x
example : tests check_00a3dc253861_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市志愿服务规定》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e072919484aa6
原文节选
第五条（节选）　市、县（市、区）人民政府应当统筹社会组织孵化、培训资源，建立志愿服务组织孵化基地和培训基地。
并列两项任务
-/
def check_b454a8964a22_5 : Rule := ⟨"市、县（市、区）人民政府", "统筹社会组织孵化、培训资源", "建立志愿服务组织孵化基地和培训基地", []⟩
theorem rule_b454a8964a22_5 (x : Record) :
    review check_b454a8964a22_5 x = .missing ↔ gap check_b454a8964a22_5 x :=
  missing_iff check_b454a8964a22_5 x
example : tests check_b454a8964a22_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当明确文物执法机构及其职能，配备相应的文物专业人员。
并列两项任务
-/
def check_5ff8c5397f83_29 : Rule := ⟨"市、县（市、区）人民政府", "明确文物执法机构及其职能", "配备相应的文物专业人员", []⟩
theorem rule_5ff8c5397f83_29 (x : Record) :
    review check_5ff8c5397f83_29 x = .missing ↔ gap check_5ff8c5397f83_29 x :=
  missing_iff check_5ff8c5397f83_29 x
example : tests check_5ff8c5397f83_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文节选
第六条（节选）　市、沿海县级市人民政府应当加强对海岸带保护、利用与管理工作的组织领导和统筹协调，研究解决海岸带保护工作中的重大问题。
并列两项任务
-/
def check_52b38420a9d9_6 : Rule := ⟨"市、沿海县级市人民政府", "加强对海岸带保护、利用与管理工作的组织领导和统筹协调", "研究解决海岸带保护工作中的重大问题", []⟩
theorem rule_52b38420a9d9_6 (x : Record) :
    review check_52b38420a9d9_6 x = .missing ↔ gap check_52b38420a9d9_6 x :=
  missing_iff check_52b38420a9d9_6 x
example : tests check_52b38420a9d9_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文节选
第十一条（节选）　市、县（市、区）人民政府及有关单位应当加强海岸带保护宣传教育工作，提高全社会的保护意识。
并列两项任务
-/
def check_52b38420a9d9_11 : Rule := ⟨"市、县（市、区）人民政府及有关单位", "加强海岸带保护宣传教育工作", "提高全社会的保护意识", []⟩
theorem rule_52b38420a9d9_11 (x : Record) :
    review check_52b38420a9d9_11 x = .missing ↔ gap check_52b38420a9d9_11 x :=
  missing_iff check_52b38420a9d9_11 x
example : tests check_52b38420a9d9_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023dfc8f36839
原文节选
第十三条（节选）　市人民政府应当确定从事公益性海洋牧场开发和建设的国有投资主体，鼓励社会资本通过自主投资、与政府合作等方式参与公益性海洋牧场建设；
并列两项任务
-/
def check_ffb29b320ede_13 : Rule := ⟨"市人民政府", "确定从事公益性海洋牧场开发和建设的国有投资主体", "鼓励社会资本通过自主投资、与政府合作等方式参与公益性海洋牧场建设", []⟩
theorem rule_ffb29b320ede_13 (x : Record) :
    review check_ffb29b320ede_13 x = .missing ↔ gap check_ffb29b320ede_13 x :=
  missing_iff check_ffb29b320ede_13 x
example : tests check_ffb29b320ede_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023dfc8f36839
原文节选
第二十七条（节选）　市、沿海县级人民政府应当支持和引导发展休闲海钓俱乐部等模式，加强社会海钓船的规范管理。
并列两项任务
-/
def check_ffb29b320ede_27 : Rule := ⟨"市、沿海县级人民政府", "支持和引导发展休闲海钓俱乐部等模式", "加强社会海钓船的规范管理", []⟩
theorem rule_ffb29b320ede_27 (x : Record) :
    review check_ffb29b320ede_27 x = .missing ↔ gap check_ffb29b320ede_27 x :=
  missing_iff check_ffb29b320ede_27 x
example : tests check_ffb29b320ede_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市海绵城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f6a848711c5
原文节选
第六条（节选）　市、县（市、区）人民政府应当支持海绵城市相关产业发展，加强人才队伍建设，鼓励海绵城市科学技术研究和创新。
并列三项任务
-/
def check_4d56495935c9_6 : Rule := ⟨"市、县（市、区）人民政府", "支持海绵城市相关产业发展", "加强人才队伍建设", ["鼓励海绵城市科学技术研究和创新"]⟩
theorem rule_4d56495935c9_6 (x : Record) :
    review check_4d56495935c9_6 x = .missing ↔ gap check_4d56495935c9_6 x :=
  missing_iff check_4d56495935c9_6 x
example : tests check_4d56495935c9_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市海绵城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f6a848711c5
原文节选
第十六条（节选）　建设单位应当组织勘察、设计、施工、监理等相关参与单位，全面落实海绵城市建设相关标准和技术规范，保障海绵城市建设工程质量。
并列三项任务
-/
def check_4d56495935c9_16 : Rule := ⟨"建设单位", "组织勘察、设计、施工、监理等相关参与单位", "全面落实海绵城市建设相关标准和技术规范", ["保障海绵城市建设工程质量"]⟩
theorem rule_4d56495935c9_16 (x : Record) :
    review check_4d56495935c9_16 x = .missing ↔ gap check_4d56495935c9_16 x :=
  missing_iff check_4d56495935c9_16 x
example : tests check_4d56495935c9_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第十九条（节选）　机关、团体、企业事业单位、民办非企业单位、个体经济组织等单位应当依法履行单位消防安全职责，落实消防安全主体责任。
并列两项任务
-/
def check_7e65bc0b89c6_19 : Rule := ⟨"机关、团体、企业事业单位、民办非企业单位、个体经济组织等单位", "依法履行单位消防安全职责", "落实消防安全主体责任", []⟩
theorem rule_7e65bc0b89c6_19 (x : Record) :
    review check_7e65bc0b89c6_19 x = .missing ↔ gap check_7e65bc0b89c6_19 x :=
  missing_iff check_7e65bc0b89c6_19 x
example : tests check_7e65bc0b89c6_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第二十一条（节选）　行业组织应当加强行业自律管理，规范从业行为，提升服务质量。
并列三项任务
-/
def check_7e65bc0b89c6_21 : Rule := ⟨"行业组织", "加强行业自律管理", "规范从业行为", ["提升服务质量"]⟩
theorem rule_7e65bc0b89c6_21 (x : Record) :
    review check_7e65bc0b89c6_21 x = .missing ↔ gap check_7e65bc0b89c6_21 x :=
  missing_iff check_7e65bc0b89c6_21 x
example : tests check_7e65bc0b89c6_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第五十三条（节选）　住房和城乡建设主管部门应当公布物业服务清单，明确物业服务内容和标准。
并列两项任务
-/
def check_979647aa11db_53 : Rule := ⟨"住房和城乡建设主管部门", "公布物业服务清单", "明确物业服务内容和标准", []⟩
theorem rule_979647aa11db_53 (x : Record) :
    review check_979647aa11db_53 x = .missing ↔ gap check_979647aa11db_53 x :=
  missing_iff check_979647aa11db_53 x
example : tests check_979647aa11db_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文节选
第六条（节选）　电梯生产、经营、使用、维护保养单位以及检验检测机构和有关社会组织应当加强对电梯安全知识的宣传，引导社会公众正确使用电梯。
并列两项任务
-/
def check_fc4a37c559f5_6 : Rule := ⟨"电梯生产、经营、使用、维护保养单位以及检验检测机构和有关社会组织", "加强对电梯安全知识的宣传", "引导社会公众正确使用电梯", []⟩
theorem rule_fc4a37c559f5_6 (x : Record) :
    review check_fc4a37c559f5_6 x = .missing ↔ gap check_fc4a37c559f5_6 x :=
  missing_iff check_fc4a37c559f5_6 x
example : tests check_fc4a37c559f5_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市禁用限用剧毒高毒农药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707619a30800c0
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门应当加强对剧毒、高毒农药有关法律法规以及相关知识的宣传教育，提高公众安全意识和依法维权能力。
并列两项任务
-/
def check_0f345feee653_8 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强对剧毒、高毒农药有关法律法规以及相关知识的宣传教育", "提高公众安全意识和依法维权能力", []⟩
theorem rule_0f345feee653_8 (x : Record) :
    review check_0f345feee653_8 x = .missing ↔ gap check_0f345feee653_8 x :=
  missing_iff check_0f345feee653_8 x
example : tests check_0f345feee653_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市禁用限用剧毒高毒农药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707619a30800c0
原文节选
第二十一条（节选）　市、县（市、区）农业农村主管部门应当加强剧毒、高毒农药使用指导、服务工作，建立健全剧毒、高毒农药安全、合理使用制度，规范剧毒、高毒农药使用行为。
并列三项任务
-/
def check_0f345feee653_21 : Rule := ⟨"市、县（市、区）农业农村主管部门", "加强剧毒、高毒农药使用指导、服务工作", "建立健全剧毒、高毒农药安全、合理使用制度", ["规范剧毒、高毒农药使用行为"]⟩
theorem rule_0f345feee653_21 (x : Record) :
    review check_0f345feee653_21 x = .missing ↔ gap check_0f345feee653_21 x :=
  missing_iff check_0f345feee653_21 x
example : tests check_0f345feee653_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市禁用限用剧毒高毒农药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707619a30800c0
原文节选
第三十一条（节选）　农业农村、公安、市场监管等部门应当公布本部门的举报电话、通信地址、电子邮箱等，接受举报。
并列两项任务
-/
def check_0f345feee653_31 : Rule := ⟨"农业农村、公安、市场监管等部门", "公布本部门的举报电话、通信地址、电子邮箱等", "接受举报", []⟩
theorem rule_0f345feee653_31 (x : Record) :
    review check_0f345feee653_31 x = .missing ↔ gap check_0f345feee653_31 x :=
  missing_iff check_0f345feee653_31 x
example : tests check_0f345feee653_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第三条（节选）　市、县（市、区）人民政府应当建立健全道路交通安全工作协调和信息共享机制，完善道路交通安全基础设施，保障道路交通安全经费投入。
并列三项任务
-/
def check_3b38080ff161_3 : Rule := ⟨"市、县（市、区）人民政府", "建立健全道路交通安全工作协调和信息共享机制", "完善道路交通安全基础设施", ["保障道路交通安全经费投入"]⟩
theorem rule_3b38080ff161_3 (x : Record) :
    review check_3b38080ff161_3 x = .missing ↔ gap check_3b38080ff161_3 x :=
  missing_iff check_3b38080ff161_3 x
example : tests check_3b38080ff161_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第五十四条（节选）　市、县(市、区)人民政府应当建立健全道路交通事故应急救援体系、道路交通事故应急专业队伍和专家队伍，完善公安、应急管理、卫生健康、交通运输、生态环境、气象、消防救援等部门联动的道路交通事故应急救援机制。
并列两项任务
-/
def check_3b38080ff161_54 : Rule := ⟨"市、县(市、区)人民政府", "建立健全道路交通事故应急救援体系、道路交通事故应急专业队伍和专家队伍", "完善公安、应急管理、卫生健康、交通运输、生态环境、气象、消防救援等部门联动的道路交通事故应急救援机制", []⟩
theorem rule_3b38080ff161_54 (x : Record) :
    review check_3b38080ff161_54 x = .missing ↔ gap check_3b38080ff161_54 x :=
  missing_iff check_3b38080ff161_54 x
example : tests check_3b38080ff161_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市防汛抗旱规定》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073327ca4efd
原文节选
第二条（节选）　市、县（市、区）人民政府应当加强防汛抗旱应急物资储备体系规划和建设，建立健全统一高效的应急物资储备、调用、共用共享等保障机制。
并列两项任务
-/
def check_a186eceadbeb_2 : Rule := ⟨"市、县（市、区）人民政府", "加强防汛抗旱应急物资储备体系规划和建设", "建立健全统一高效的应急物资储备、调用、共用共享等保障机制", []⟩
theorem rule_a186eceadbeb_2 (x : Record) :
    review check_a186eceadbeb_2 x = .missing ↔ gap check_a186eceadbeb_2 x :=
  missing_iff check_a186eceadbeb_2 x
example : tests check_a186eceadbeb_2 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市风筝文化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019153d9ae8f067f
原文节选
第六条（节选）　市、县（市、区）人民政府应当发挥相关产业基金、专项资金的引导作用，加大市场化运作力度，吸引社会资本参与风筝文化产业发展。
并列三项任务
-/
def check_167b85096c28_6 : Rule := ⟨"市、县（市、区）人民政府", "发挥相关产业基金、专项资金的引导作用", "加大市场化运作力度", ["吸引社会资本参与风筝文化产业发展"]⟩
theorem rule_167b85096c28_6 (x : Record) :
    review check_167b85096c28_6 x = .missing ↔ gap check_167b85096c28_6 x :=
  missing_iff check_167b85096c28_6 x
example : tests check_167b85096c28_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市风筝文化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019153d9ae8f067f
原文节选
第八条（节选）　市、县（市、区）人民政府及其相关部门应当支持风筝企业加大研发投入和创新力度，推动传统技艺与现代科技有机融合，培育具有创新带动能力、拥有自主知识产权和核心竞争力的龙头企业，加快发展风筝文化产业新质生产力。
并列四项任务
-/
def check_167b85096c28_8 : Rule := ⟨"市、县（市、区）人民政府及其相关部门", "支持风筝企业加大研发投入和创新力度", "推动传统技艺与现代科技有机融合", ["培育具有创新带动能力、拥有自主知识产权和核心竞争力的龙头企业", "加快发展风筝文化产业新质生产力"]⟩
theorem rule_167b85096c28_8 (x : Record) :
    review check_167b85096c28_8 x = .missing ↔ gap check_167b85096c28_8 x :=
  missing_iff check_167b85096c28_8 x
example : tests check_167b85096c28_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市风筝文化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019153d9ae8f067f
原文节选
第十一条（节选）　市、县（市、区）人民政府及其相关部门应当加强对风筝文化产业从业者的数字技能培训，培育新的应用场景和新业态、新模式。
并列两项任务
-/
def check_167b85096c28_11 : Rule := ⟨"市、县（市、区）人民政府及其相关部门", "加强对风筝文化产业从业者的数字技能培训", "培育新的应用场景和新业态、新模式", []⟩
theorem rule_167b85096c28_11 (x : Record) :
    review check_167b85096c28_11 x = .missing ↔ gap check_167b85096c28_11 x :=
  missing_iff check_167b85096c28_11 x
example : tests check_167b85096c28_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市风筝文化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019153d9ae8f067f
原文节选
第十九条（节选）　市、县（市、区）人民政府应当加强风筝类博物馆建设与管理，推动智慧风筝博物馆建设和博物馆馆藏数字化应用。
并列两项任务
-/
def check_167b85096c28_19 : Rule := ⟨"市、县（市、区）人民政府", "加强风筝类博物馆建设与管理", "推动智慧风筝博物馆建设和博物馆馆藏数字化应用", []⟩
theorem rule_167b85096c28_19 (x : Record) :
    review check_167b85096c28_19 x = .missing ↔ gap check_167b85096c28_19 x :=
  missing_iff check_167b85096c28_19 x
example : tests check_167b85096c28_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市风筝文化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019153d9ae8f067f
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当建立风筝文化产业品牌建设与保护机制，加强对企业品牌和产品品牌的培育、保护和运用。
并列两项任务
-/
def check_167b85096c28_23 : Rule := ⟨"市、县（市、区）人民政府", "建立风筝文化产业品牌建设与保护机制", "加强对企业品牌和产品品牌的培育、保护和运用", []⟩
theorem rule_167b85096c28_23 (x : Record) :
    review check_167b85096c28_23 x = .missing ↔ gap check_167b85096c28_23 x :=
  missing_iff check_167b85096c28_23 x
example : tests check_167b85096c28_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市风筝文化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019153d9ae8f067f
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当加强潍坊风筝标准化建设，完善标准体系，指导和监督生产经营者按照标准开展生产经营。
并列三项任务
-/
def check_167b85096c28_24 : Rule := ⟨"市、县（市、区）人民政府", "加强潍坊风筝标准化建设", "完善标准体系", ["指导和监督生产经营者按照标准开展生产经营"]⟩
theorem rule_167b85096c28_24 (x : Record) :
    review check_167b85096c28_24 x = .missing ↔ gap check_167b85096c28_24 x :=
  missing_iff check_167b85096c28_24 x
example : tests check_167b85096c28_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潍坊市风筝文化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019153d9ae8f067f
原文节选
第二十六条（节选）　市、县（市、区）人民政府市场监督管理、新闻出版等相关部门应当加强对风筝文化产业品牌的保护，推动开展跨区域执法协作，依法查处侵犯知识产权的违法行为，维护权利人的合法权益。
并列四项任务
-/
def check_167b85096c28_26 : Rule := ⟨"市、县（市、区）人民政府市场监督管理、新闻出版等相关部门", "加强对风筝文化产业品牌的保护", "推动开展跨区域执法协作", ["依法查处侵犯知识产权的违法行为", "维护权利人的合法权益"]⟩
theorem rule_167b85096c28_26 (x : Record) :
    review check_167b85096c28_26 x = .missing ↔ gap check_167b85096c28_26 x :=
  missing_iff check_167b85096c28_26 x
example : tests check_167b85096c28_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
