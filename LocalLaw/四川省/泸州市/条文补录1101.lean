import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
原文节选
第三十二条（节选）　山体修复治理责任人应当编制山体修复治理方案，报送市人民政府自然资源和规划行政主管部门。
并列两项任务
-/
def check_351d3dfb8959_32 : Rule := ⟨"山体修复治理责任人", "编制山体修复治理方案", "报送市人民政府自然资源和规划行政主管部门", []⟩
theorem rule_351d3dfb8959_32 (x : Record) :
    review check_351d3dfb8959_32 x = .missing ↔ gap check_351d3dfb8959_32 x :=
  missing_iff check_351d3dfb8959_32 x
example : tests check_351d3dfb8959_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泸州市加强基层社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191dee5c95a1b64
原文节选
第十三条（节选）　乡镇（街道）网格化工作机构应当建立工作规范，开展对网格员的工作考核。
并列两项任务
-/
def check_d6dd2227706e_13 : Rule := ⟨"乡镇（街道）网格化工作机构", "建立工作规范", "开展对网格员的工作考核", []⟩
theorem rule_d6dd2227706e_13 (x : Record) :
    review check_d6dd2227706e_13 x = .missing ↔ gap check_d6dd2227706e_13 x :=
  missing_iff check_d6dd2227706e_13 x
example : tests check_d6dd2227706e_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泸州市加强基层社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191dee5c95a1b64
原文节选
第二十一条（节选）　市、县（区）网格化工作机构应当建立健全网格员培训机制，开展常态化业务培训，提高网格员的综合素质和业务水平。
并列三项任务
-/
def check_d6dd2227706e_21 : Rule := ⟨"市、县（区）网格化工作机构", "建立健全网格员培训机制", "开展常态化业务培训", ["提高网格员的综合素质和业务水平"]⟩
theorem rule_d6dd2227706e_21 (x : Record) :
    review check_d6dd2227706e_21 x = .missing ↔ gap check_d6dd2227706e_21 x :=
  missing_iff check_d6dd2227706e_21 x
example : tests check_d6dd2227706e_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泸州市加强基层社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191dee5c95a1b64
原文节选
第二十二条（节选）　市、县（区）网格化工作机构应当加强信息化建设，推进网格化服务管理智能化平台的融合运行。
并列两项任务
-/
def check_d6dd2227706e_22 : Rule := ⟨"市、县（区）网格化工作机构", "加强信息化建设", "推进网格化服务管理智能化平台的融合运行", []⟩
theorem rule_d6dd2227706e_22 (x : Record) :
    review check_d6dd2227706e_22 x = .missing ↔ gap check_d6dd2227706e_22 x :=
  missing_iff check_d6dd2227706e_22 x
example : tests check_d6dd2227706e_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第八条（节选）　市、县（区）人民政府住房城乡建设主管部门应当公布举报方式，接受投诉和举报，并及时处理。
并列三项任务
-/
def check_05671ee0ffd9_8 : Rule := ⟨"市、县（区）人民政府住房城乡建设主管部门", "公布举报方式", "接受投诉和举报", ["并及时处理"]⟩
theorem rule_05671ee0ffd9_8 (x : Record) :
    review check_05671ee0ffd9_8 x = .missing ↔ gap check_05671ee0ffd9_8 x :=
  missing_iff check_05671ee0ffd9_8 x
example : tests check_05671ee0ffd9_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泸州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c488437bbf
原文节选
第二十三条（节选）　市、县（区）人民政府应当推动智慧农贸市场建设，建立农贸市场智慧监管平台。
并列两项任务
-/
def check_1ad7fd2212c1_23 : Rule := ⟨"市、县（区）人民政府", "推动智慧农贸市场建设", "建立农贸市场智慧监管平台", []⟩
theorem rule_1ad7fd2212c1_23 (x : Record) :
    review check_1ad7fd2212c1_23 x = .missing ↔ gap check_1ad7fd2212c1_23 x :=
  missing_iff check_1ad7fd2212c1_23 x
example : tests check_1ad7fd2212c1_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泸州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47
原文节选
第十一条（节选）　市、县（区）人民政府应当加强文化资源数字化建设，推进人工智能、大数据、物联网等高新技术在文化创作、文化旅游产品开发、虚拟景区（点）建设、文化遗产数字复建等文化旅游领域的应用。
并列两项任务
-/
def check_7794bf47bbd3_11 : Rule := ⟨"市、县（区）人民政府", "加强文化资源数字化建设", "推进人工智能、大数据、物联网等高新技术在文化创作、文化旅游产品开发、虚拟景区（点）建设、文化遗产数字复建等文化旅游领域的应用", []⟩
theorem rule_7794bf47bbd3_11 (x : Record) :
    review check_7794bf47bbd3_11 x = .missing ↔ gap check_7794bf47bbd3_11 x :=
  missing_iff check_7794bf47bbd3_11 x
example : tests check_7794bf47bbd3_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泸州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47
原文节选
第十四条（节选）　市、县（区）人民政府应当加强长江文物和文化遗产等资源的系统保护和活化利用，发挥长江国家文化公园的文化教育、公共服务、旅游观光、休闲娱乐、科学研究等功能，推动长江航运、港口、桥梁、奇石文化等和旅游融合发展。
并列三项任务
-/
def check_7794bf47bbd3_14 : Rule := ⟨"市、县（区）人民政府", "加强长江文物和文化遗产等资源的系统保护和活化利用", "发挥长江国家文化公园的文化教育、公共服务、旅游观光、休闲娱乐、科学研究等功能", ["推动长江航运、港口、桥梁、奇石文化等和旅游融合发展"]⟩
theorem rule_7794bf47bbd3_14 (x : Record) :
    review check_7794bf47bbd3_14 x = .missing ↔ gap check_7794bf47bbd3_14 x :=
  missing_iff check_7794bf47bbd3_14 x
example : tests check_7794bf47bbd3_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泸州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47
原文节选
第十九条（节选）　市、县（区）人民政府应当加强文化遗产的保护传承和活化利用，引导将博物馆、考古遗址、历史风貌建筑、传统村落、名人故居故里、非遗体验基地和非遗工坊等纳入旅游线路。
并列两项任务
-/
def check_7794bf47bbd3_19 : Rule := ⟨"市、县（区）人民政府", "加强文化遗产的保护传承和活化利用", "引导将博物馆、考古遗址、历史风貌建筑、传统村落、名人故居故里、非遗体验基地和非遗工坊等纳入旅游线路", []⟩
theorem rule_7794bf47bbd3_19 (x : Record) :
    review check_7794bf47bbd3_19 x = .missing ↔ gap check_7794bf47bbd3_19 x :=
  missing_iff check_7794bf47bbd3_19 x
example : tests check_7794bf47bbd3_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泸州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47
原文节选
第二十条（节选）　市、县（区）人民政府应当建立完善激励机制，引导旅行社等市场主体创新经营模式和旅游产品，提高服务质量。
并列三项任务
-/
def check_7794bf47bbd3_20 : Rule := ⟨"市、县（区）人民政府", "建立完善激励机制", "引导旅行社等市场主体创新经营模式和旅游产品", ["提高服务质量"]⟩
theorem rule_7794bf47bbd3_20 (x : Record) :
    review check_7794bf47bbd3_20 x = .missing ↔ gap check_7794bf47bbd3_20 x :=
  missing_iff check_7794bf47bbd3_20 x
example : tests check_7794bf47bbd3_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泸州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47
原文节选
第二十九条（节选）　市、县（区）人民政府应当加强文化旅游价格监测分析，完善文化旅游市场服务评价体系，发布旅游者满意度调查报告。
并列三项任务
-/
def check_7794bf47bbd3_29 : Rule := ⟨"市、县（区）人民政府", "加强文化旅游价格监测分析", "完善文化旅游市场服务评价体系", ["发布旅游者满意度调查报告"]⟩
theorem rule_7794bf47bbd3_29 (x : Record) :
    review check_7794bf47bbd3_29 x = .missing ↔ gap check_7794bf47bbd3_29 x :=
  missing_iff check_7794bf47bbd3_29 x
example : tests check_7794bf47bbd3_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文节选
第二十条（节选）　县（区）人民政府住房城乡建设主管部门应当指导物业服务人建立健全质价相符、公开透明的物业服务模式，督促物业服务人依法履责、规范服务，维护业主的合法权益。
并列三项任务
-/
def check_a28ed77b1bf1_20 : Rule := ⟨"县（区）人民政府住房城乡建设主管部门", "指导物业服务人建立健全质价相符、公开透明的物业服务模式", "督促物业服务人依法履责、规范服务", ["维护业主的合法权益"]⟩
theorem rule_a28ed77b1bf1_20 (x : Record) :
    review check_a28ed77b1bf1_20 x = .missing ↔ gap check_a28ed77b1bf1_20 x :=
  missing_iff check_a28ed77b1bf1_20 x
example : tests check_a28ed77b1bf1_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泸州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
原文节选
第八条（节选）　单位、家庭和个人应当遵守生活垃圾分类管理的规定，依法履行生活垃圾源头减量和分类投放义务。
并列两项任务
-/
def check_9ddc0d9a03f8_8 : Rule := ⟨"单位、家庭和个人", "遵守生活垃圾分类管理的规定", "依法履行生活垃圾源头减量和分类投放义务", []⟩
theorem rule_9ddc0d9a03f8_8 (x : Record) :
    review check_9ddc0d9a03f8_8 x = .missing ↔ gap check_9ddc0d9a03f8_8 x :=
  missing_iff check_9ddc0d9a03f8_8 x
example : tests check_9ddc0d9a03f8_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泸州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
原文节选
第二十七条（节选）　市、县（区）人民政府农业农村、商务等有关部门应当加强对果蔬生产基地、农贸市场、菜市场、超市等场所的管理，组织净菜上市和洁净农副产品进城。
并列两项任务
-/
def check_9ddc0d9a03f8_27 : Rule := ⟨"市、县（区）人民政府农业农村、商务等有关部门", "加强对果蔬生产基地、农贸市场、菜市场、超市等场所的管理", "组织净菜上市和洁净农副产品进城", []⟩
theorem rule_9ddc0d9a03f8_27 (x : Record) :
    review check_9ddc0d9a03f8_27 x = .missing ↔ gap check_9ddc0d9a03f8_27 x :=
  missing_iff check_9ddc0d9a03f8_27 x
example : tests check_9ddc0d9a03f8_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泸州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
原文节选
第三十条（节选）　市、县（区）人民政府环境卫生主管部门应当建立和完善生活垃圾分类管理监督检查制度，加强对生活垃圾分类投放单位和个人、管理责任人以及收集、运输、处理单位相关活动的监督检查。
并列两项任务
-/
def check_9ddc0d9a03f8_30 : Rule := ⟨"市、县（区）人民政府环境卫生主管部门", "建立和完善生活垃圾分类管理监督检查制度", "加强对生活垃圾分类投放单位和个人、管理责任人以及收集、运输、处理单位相关活动的监督检查", []⟩
theorem rule_9ddc0d9a03f8_30 (x : Record) :
    review check_9ddc0d9a03f8_30 x = .missing ↔ gap check_9ddc0d9a03f8_30 x :=
  missing_iff check_9ddc0d9a03f8_30 x
example : tests check_9ddc0d9a03f8_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第二十一条（节选）　市、县（区）人民政府应当采取措施，保护与白酒历史文化相关的泸州糯红高粱的生产；
并列两项任务
-/
def check_98c468a8704c_21 : Rule := ⟨"市、县（区）人民政府", "采取措施", "保护与白酒历史文化相关的泸州糯红高粱的生产", []⟩
theorem rule_98c468a8704c_21 (x : Record) :
    review check_98c468a8704c_21 x = .missing ↔ gap check_98c468a8704c_21 x :=
  missing_iff check_98c468a8704c_21 x
example : tests check_98c468a8704c_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文节选
第九条（节选）　市、县（区）人民政府应当建立健全红色资源保护传承多元投入机制，鼓励社会资本通过捐赠、资助、志愿服务、技术支持、依法设立基金等方式参与红色资源保护传承工作。
并列两项任务
-/
def check_4236045c0ac9_9 : Rule := ⟨"市、县（区）人民政府", "建立健全红色资源保护传承多元投入机制", "鼓励社会资本通过捐赠、资助、志愿服务、技术支持、依法设立基金等方式参与红色资源保护传承工作", []⟩
theorem rule_4236045c0ac9_9 (x : Record) :
    review check_4236045c0ac9_9 x = .missing ↔ gap check_4236045c0ac9_9 x :=
  missing_iff check_4236045c0ac9_9 x
example : tests check_4236045c0ac9_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文节选
第二十三条（节选）　市、县（区）人民政府应当开展红色资源保护状况监测和评估，组织制定和实施红色资源安全事故防范和应急预案，采取措施防御火灾、洪水、地震等灾害影响。
并列三项任务
-/
def check_4236045c0ac9_23 : Rule := ⟨"市、县（区）人民政府", "开展红色资源保护状况监测和评估", "组织制定和实施红色资源安全事故防范和应急预案", ["采取措施防御火灾、洪水、地震等灾害影响"]⟩
theorem rule_4236045c0ac9_23 (x : Record) :
    review check_4236045c0ac9_23 x = .missing ↔ gap check_4236045c0ac9_23 x :=
  missing_iff check_4236045c0ac9_23 x
example : tests check_4236045c0ac9_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文节选
第三十九条（节选）　市、县（区）人民政府应当加强红色资源保护传承领域人才培养和队伍建设，组织开展管理人员、保护修复人员、讲解人员业务能力培训，提高职业素养和服务能力。
并列三项任务
-/
def check_4236045c0ac9_39 : Rule := ⟨"市、县（区）人民政府", "加强红色资源保护传承领域人才培养和队伍建设", "组织开展管理人员、保护修复人员、讲解人员业务能力培训", ["提高职业素养和服务能力"]⟩
theorem rule_4236045c0ac9_39 (x : Record) :
    review check_4236045c0ac9_39 x = .missing ↔ gap check_4236045c0ac9_39 x :=
  missing_iff check_4236045c0ac9_39 x
example : tests check_4236045c0ac9_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
