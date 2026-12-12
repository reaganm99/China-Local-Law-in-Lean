import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第六条（节选）　学生监护人应当依法履行监护职责，加强对学生的安全教育和管理。
并列两项任务
-/
def check_7833e3d77cd0_6 : Rule := ⟨"学生监护人", "依法履行监护职责", "加强对学生的安全教育和管理", []⟩
theorem rule_7833e3d77cd0_6 (x : Record) :
    review check_7833e3d77cd0_6 x = .missing ↔ gap check_7833e3d77cd0_6 x :=
  missing_iff check_7833e3d77cd0_6 x
example : tests check_7833e3d77cd0_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文节选
第十一条（节选）　市、区人民政府应当统筹使用就业、人才发展等资金，支持人力资源服务业发展。
并列两项任务
-/
def check_c217686a9158_11 : Rule := ⟨"市、区人民政府", "统筹使用就业、人才发展等资金", "支持人力资源服务业发展", []⟩
theorem rule_c217686a9158_11 (x : Record) :
    review check_c217686a9158_11 x = .missing ↔ gap check_c217686a9158_11 x :=
  missing_iff check_c217686a9158_11 x
example : tests check_c217686a9158_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文节选
第十七条（节选）　市、区人力资源主管部门应当建立健全人力资源市场供求数据信息采集发布机制、人才需求预测预警机制，编制急需紧缺人才目录。
并列两项任务
-/
def check_c217686a9158_17 : Rule := ⟨"市、区人力资源主管部门", "建立健全人力资源市场供求数据信息采集发布机制、人才需求预测预警机制", "编制急需紧缺人才目录", []⟩
theorem rule_c217686a9158_17 (x : Record) :
    review check_c217686a9158_17 x = .missing ↔ gap check_c217686a9158_17 x :=
  missing_iff check_c217686a9158_17 x
example : tests check_c217686a9158_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文节选
第三十二条（节选）　市、区人力资源主管部门应当建立健全人力资源市场监督管理体系，健全随机抽取检查对象、随机选派执法人员、抽查事项及查处结果及时向社会公开的监督管理机制，采取日常检查、年度报告、信息共享、举报投诉调查等方式，加强对经营性人力资源服务机构的事中事后监督管理。
并列四项任务
-/
def check_c217686a9158_32 : Rule := ⟨"市、区人力资源主管部门", "建立健全人力资源市场监督管理体系", "健全随机抽取检查对象、随机选派执法人员、抽查事项及查处结果及时向社会公开的监督管理机制", ["采取日常检查、年度报告、信息共享、举报投诉调查等方式", "加强对经营性人力资源服务机构的事中事后监督管理"]⟩
theorem rule_c217686a9158_32 (x : Record) :
    review check_c217686a9158_32 x = .missing ↔ gap check_c217686a9158_32 x :=
  missing_iff check_c217686a9158_32 x
example : tests check_c217686a9158_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
原文节选
第十九条（节选）　司法机关和有关部门应当依法履行职责，保护人民调解员的合法权益。
并列两项任务
-/
def check_48547aa4c076_19 : Rule := ⟨"司法机关和有关部门", "依法履行职责", "保护人民调解员的合法权益", []⟩
theorem rule_48547aa4c076_19 (x : Record) :
    review check_48547aa4c076_19 x = .missing ↔ gap check_48547aa4c076_19 x :=
  missing_iff check_48547aa4c076_19 x
example : tests check_48547aa4c076_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市人民防空条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fffed6e6a36
原文节选
第三十三条（节选）　市、区人民政府应当加强人民防空预定的疏散地建设，做好城市疏散人口安置和物资储运、供应的准备工作。
并列两项任务
-/
def check_5ddc593e2fa8_33 : Rule := ⟨"市、区人民政府", "加强人民防空预定的疏散地建设", "做好城市疏散人口安置和物资储运、供应的准备工作", []⟩
theorem rule_5ddc593e2fa8_33 (x : Record) :
    review check_5ddc593e2fa8_33 x = .missing ↔ gap check_5ddc593e2fa8_33 x :=
  missing_iff check_5ddc593e2fa8_33 x
example : tests check_5ddc593e2fa8_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
原文节选
第十六条（节选）　市、区人民政府应当深化知识产权保护工作体制机制改革，加强知识产权执法能力建设，推进行政保护与司法保护相衔接，健全跨区域执法协作，完善知识产权纠纷多元化解机制和快速维权援助机制。
并列五项任务
-/
def check_eea03cf3f952_16 : Rule := ⟨"市、区人民政府", "深化知识产权保护工作体制机制改革", "加强知识产权执法能力建设", ["推进行政保护与司法保护相衔接", "健全跨区域执法协作", "完善知识产权纠纷多元化解机制和快速维权援助机制"]⟩
theorem rule_eea03cf3f952_16 (x : Record) :
    review check_eea03cf3f952_16 x = .missing ↔ gap check_eea03cf3f952_16 x :=
  missing_iff check_eea03cf3f952_16 x
example : tests check_eea03cf3f952_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市促进革命老区发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281ea36aee
原文节选
第二十二条（节选）　市、区人民政府应当建立对口帮扶机制，协调和组织国家机关、企业事业单位、驻汉部队、社会团体以及个人，参与革命老区对口帮扶活动。
并列三项任务
-/
def check_c3fad2fc045b_22 : Rule := ⟨"市、区人民政府", "建立对口帮扶机制", "协调和组织国家机关、企业事业单位、驻汉部队、社会团体以及个人", ["参与革命老区对口帮扶活动"]⟩
theorem rule_c3fad2fc045b_22 (x : Record) :
    review check_c3fad2fc045b_22 x = .missing ↔ gap check_c3fad2fc045b_22 x :=
  missing_iff check_c3fad2fc045b_22 x
example : tests check_c3fad2fc045b_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文节选
第六条（节选）　市、区人民政府应当推广科学、安全和适宜的全民健身项目和方法，支持高等院校和科学研究机构开展全民健身科学研究。
并列两项任务
-/
def check_bb68b8c52b37_6 : Rule := ⟨"市、区人民政府", "推广科学、安全和适宜的全民健身项目和方法", "支持高等院校和科学研究机构开展全民健身科学研究", []⟩
theorem rule_bb68b8c52b37_6 (x : Record) :
    review check_bb68b8c52b37_6 x = .missing ↔ gap check_bb68b8c52b37_6 x :=
  missing_iff check_bb68b8c52b37_6 x
example : tests check_bb68b8c52b37_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文节选
第二十五条（节选）　体育场地设施管理者、经营者应当建立安全管理制度，保障公民健身活动安全；
并列两项任务
-/
def check_bb68b8c52b37_25 : Rule := ⟨"体育场地设施管理者、经营者", "建立安全管理制度", "保障公民健身活动安全", []⟩
theorem rule_bb68b8c52b37_25 (x : Record) :
    review check_bb68b8c52b37_25 x = .missing ↔ gap check_bb68b8c52b37_25 x :=
  missing_iff check_bb68b8c52b37_25 x
example : tests check_bb68b8c52b37_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第五十九条（节选）　市、区人民政府应当制定养老服务产业发展扶持政策，引导和支持市场主体发挥作用，扩大多层次、多样化、个性化养老服务和产品供给。
并列三项任务
-/
def check_44df46b30abd_59 : Rule := ⟨"市、区人民政府", "制定养老服务产业发展扶持政策", "引导和支持市场主体发挥作用", ["扩大多层次、多样化、个性化养老服务和产品供给"]⟩
theorem rule_44df46b30abd_59 (x : Record) :
    review check_44df46b30abd_59 x = .missing ↔ gap check_44df46b30abd_59 x :=
  missing_iff check_44df46b30abd_59 x
example : tests check_44df46b30abd_59 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第六十三条（节选）　市、区人民政府应当支持老年人组织、志愿服务组织、志愿者等社会力量开展老年人关爱互助活动，引导低龄健康老年人参与养老服务。
并列两项任务
-/
def check_44df46b30abd_63 : Rule := ⟨"市、区人民政府", "支持老年人组织、志愿服务组织、志愿者等社会力量开展老年人关爱互助活动", "引导低龄健康老年人参与养老服务", []⟩
theorem rule_44df46b30abd_63 (x : Record) :
    review check_44df46b30abd_63 x = .missing ↔ gap check_44df46b30abd_63 x :=
  missing_iff check_44df46b30abd_63 x
example : tests check_44df46b30abd_63 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第六十六条（节选）　市、区人民政府应当建立健全养老服务综合监督管理制度，加强养老服务组织的运营情况、服务质量、安全管理、财政资金使用等监督管理。
并列两项任务
-/
def check_44df46b30abd_66 : Rule := ⟨"市、区人民政府", "建立健全养老服务综合监督管理制度", "加强养老服务组织的运营情况、服务质量、安全管理、财政资金使用等监督管理", []⟩
theorem rule_44df46b30abd_66 (x : Record) :
    review check_44df46b30abd_66 x = .missing ↔ gap check_44df46b30abd_66 x :=
  missing_iff check_44df46b30abd_66 x
example : tests check_44df46b30abd_66 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223759d0823d2
原文节选
第二十二条（节选）　市、区人民政府应当制定相关措施，引导、支持符合环保要求、有一定规模和经营规范的企业发展连锁经营，开展便民、快捷的回收服务。
并列三项任务
-/
def check_365204189779_22 : Rule := ⟨"市、区人民政府", "制定相关措施", "引导、支持符合环保要求、有一定规模和经营规范的企业发展连锁经营", ["开展便民、快捷的回收服务"]⟩
theorem rule_365204189779_22 (x : Record) :
    review check_365204189779_22 x = .missing ↔ gap check_365204189779_22 x :=
  missing_iff check_365204189779_22 x
example : tests check_365204189779_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第九条（节选）　市人民政府应当制定措施，鼓励发展与历史文化风貌街区和优秀历史建筑保护相适应的文化、旅游等产业。
并列两项任务
-/
def check_a8199ea501d2_9 : Rule := ⟨"市人民政府", "制定措施", "鼓励发展与历史文化风貌街区和优秀历史建筑保护相适应的文化、旅游等产业", []⟩
theorem rule_a8199ea501d2_9 (x : Record) :
    review check_a8199ea501d2_9 x = .missing ↔ gap check_a8199ea501d2_9 x :=
  missing_iff check_a8199ea501d2_9 x
example : tests check_a8199ea501d2_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文节选
第四十四条（节选）　生态环境、自然资源、建设主管部门应当组织开展建设用地土壤污染状况调查，督促相关责任人开展监测，采取相应的风险管控措施，实施土壤污染治理。
并列四项任务
-/
def check_e1a445aef35f_44 : Rule := ⟨"生态环境、自然资源、建设主管部门", "组织开展建设用地土壤污染状况调查", "督促相关责任人开展监测", ["采取相应的风险管控措施", "实施土壤污染治理"]⟩
theorem rule_e1a445aef35f_44 (x : Record) :
    review check_e1a445aef35f_44 x = .missing ↔ gap check_e1a445aef35f_44 x :=
  missing_iff check_e1a445aef35f_44 x
example : tests check_e1a445aef35f_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文节选
第十五条（节选）　公园管理机构应当加强绿化养护管理，保护古树名木、文物古迹；
并列两项任务
-/
def check_2312fd1bb6b7_15 : Rule := ⟨"公园管理机构", "加强绿化养护管理", "保护古树名木、文物古迹", []⟩
theorem rule_2312fd1bb6b7_15 (x : Record) :
    review check_2312fd1bb6b7_15 x = .missing ↔ gap check_2312fd1bb6b7_15 x :=
  missing_iff check_2312fd1bb6b7_15 x
example : tests check_2312fd1bb6b7_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第三十条（节选）　市、区人民政府应当推进建设用地使用权地上、地表、地下分层设立、分层供应，完善地价计收规则等土地利用政策，鼓励土地立体综合开发。
并列三项任务
-/
def check_88e8154fb0b1_30 : Rule := ⟨"市、区人民政府", "推进建设用地使用权地上、地表、地下分层设立、分层供应", "完善地价计收规则等土地利用政策", ["鼓励土地立体综合开发"]⟩
theorem rule_88e8154fb0b1_30 (x : Record) :
    review check_88e8154fb0b1_30 x = .missing ↔ gap check_88e8154fb0b1_30 x :=
  missing_iff check_88e8154fb0b1_30 x
example : tests check_88e8154fb0b1_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5
原文节选
第二十四条（节选）　节水监管机构应当指导非居民用水户采用节约用水技术、工艺和设施设备，增加循环用水次数，提高水的重复利用率。
并列三项任务
-/
def check_6282b8a740fe_24 : Rule := ⟨"节水监管机构", "指导非居民用水户采用节约用水技术、工艺和设施设备", "增加循环用水次数", ["提高水的重复利用率"]⟩
theorem rule_6282b8a740fe_24 (x : Record) :
    review check_6282b8a740fe_24 x = .missing ↔ gap check_6282b8a740fe_24 x :=
  missing_iff check_6282b8a740fe_24 x
example : tests check_6282b8a740fe_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第八条（节选）　市、区人民政府应当引导基本生态控制线范围内的单位和个人发展都市农业、生态旅游等项目，建设宜居、宜业、宜游的美丽乡村，促进生产、生活和生态空间的合理布局。
并列三项任务
-/
def check_2d0221cc7fc0_8 : Rule := ⟨"市、区人民政府", "引导基本生态控制线范围内的单位和个人发展都市农业、生态旅游等项目", "建设宜居、宜业、宜游的美丽乡村", ["促进生产、生活和生态空间的合理布局"]⟩
theorem rule_2d0221cc7fc0_8 (x : Record) :
    review check_2d0221cc7fc0_8 x = .missing ↔ gap check_2d0221cc7fc0_8 x :=
  missing_iff check_2d0221cc7fc0_8 x
example : tests check_2d0221cc7fc0_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第四十四条（节选）　有关国家机关、人民团体和其他社会组织应当建立健全调解员培训机制，定期组织业务培训，推动调解员专业化建设。
并列三项任务
-/
def check_a15f76180be2_44 : Rule := ⟨"有关国家机关、人民团体和其他社会组织", "建立健全调解员培训机制", "定期组织业务培训", ["推动调解员专业化建设"]⟩
theorem rule_a15f76180be2_44 (x : Record) :
    review check_a15f76180be2_44 x = .missing ↔ gap check_a15f76180be2_44 x :=
  missing_iff check_a15f76180be2_44 x
example : tests check_a15f76180be2_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第九条（节选）　市、区人民政府应当开展残疾预防工作，普及残疾预防知识，建立残疾报告制度，健全新生儿缺陷预防和早期发现、早期治疗机制，提高人口素质和预防残疾发生。
并列五项任务
-/
def check_088f7da97324_9 : Rule := ⟨"市、区人民政府", "开展残疾预防工作", "普及残疾预防知识", ["建立残疾报告制度", "健全新生儿缺陷预防和早期发现、早期治疗机制", "提高人口素质和预防残疾发生"]⟩
theorem rule_088f7da97324_9 (x : Record) :
    review check_088f7da97324_9 x = .missing ↔ gap check_088f7da97324_9 x :=
  missing_iff check_088f7da97324_9 x
example : tests check_088f7da97324_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第三十三条（节选）　市、区人民政府有关部门应当支持社会兴办精神残疾和智力残疾工疗机构、推拿保健机构等福利性机构，安排残疾人就业。
并列两项任务
-/
def check_088f7da97324_33 : Rule := ⟨"市、区人民政府有关部门", "支持社会兴办精神残疾和智力残疾工疗机构、推拿保健机构等福利性机构", "安排残疾人就业", []⟩
theorem rule_088f7da97324_33 (x : Record) :
    review check_088f7da97324_33 x = .missing ↔ gap check_088f7da97324_33 x :=
  missing_iff check_088f7da97324_33 x
example : tests check_088f7da97324_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第二十六条（节选）　市、区人民政府应当建立健全城乡生活垃圾分类投放、收集、运输和处理体系，实行城乡生活垃圾减量化、资源化、无害化处理。
并列两项任务
-/
def check_adeab8e113c9_26 : Rule := ⟨"市、区人民政府", "建立健全城乡生活垃圾分类投放、收集、运输和处理体系", "实行城乡生活垃圾减量化、资源化、无害化处理", []⟩
theorem rule_adeab8e113c9_26 (x : Record) :
    review check_adeab8e113c9_26 x = .missing ↔ gap check_adeab8e113c9_26 x :=
  missing_iff check_adeab8e113c9_26 x
example : tests check_adeab8e113c9_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第二十七条（节选）　市、区人民政府应当组织自然资源、城乡建设、生态环境、水行政等部门治理并消除府澴河流域内的黑臭水体，建立长效管护机制。
并列两项任务
-/
def check_adeab8e113c9_27 : Rule := ⟨"市、区人民政府", "组织自然资源、城乡建设、生态环境、水行政等部门治理并消除府澴河流域内的黑臭水体", "建立长效管护机制", []⟩
theorem rule_adeab8e113c9_27 (x : Record) :
    review check_adeab8e113c9_27 x = .missing ↔ gap check_adeab8e113c9_27 x :=
  missing_iff check_adeab8e113c9_27 x
example : tests check_adeab8e113c9_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第三十一条（节选）　市、区人民政府应当建立健全府澴河流域生态保护长效机制，组织实施小流域综合治理，提升流域生态环境质量。
并列三项任务
-/
def check_adeab8e113c9_31 : Rule := ⟨"市、区人民政府", "建立健全府澴河流域生态保护长效机制", "组织实施小流域综合治理", ["提升流域生态环境质量"]⟩
theorem rule_adeab8e113c9_31 (x : Record) :
    review check_adeab8e113c9_31 x = .missing ↔ gap check_adeab8e113c9_31 x :=
  missing_iff check_adeab8e113c9_31 x
example : tests check_adeab8e113c9_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第七条（节选）　国家机关、企业事业单位、社会团体以及其他社会组织应当支持志愿服务活动，维护志愿者、志愿服务组织的合法权益。
并列两项任务
-/
def check_365b5dc7a592_7 : Rule := ⟨"国家机关、企业事业单位、社会团体以及其他社会组织", "支持志愿服务活动", "维护志愿者、志愿服务组织的合法权益", []⟩
theorem rule_365b5dc7a592_7 (x : Record) :
    review check_365b5dc7a592_7 x = .missing ↔ gap check_365b5dc7a592_7 x :=
  missing_iff check_365b5dc7a592_7 x
example : tests check_365b5dc7a592_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第三十三条（节选）　市、区人民政府及其相关部门应当采取措施，引导、支持志愿服务培训体系的建设和运转。
并列两项任务
-/
def check_365b5dc7a592_33 : Rule := ⟨"市、区人民政府及其相关部门", "采取措施", "引导、支持志愿服务培训体系的建设和运转", []⟩
theorem rule_365b5dc7a592_33 (x : Record) :
    review check_365b5dc7a592_33 x = .missing ↔ gap check_365b5dc7a592_33 x :=
  missing_iff check_365b5dc7a592_33 x
example : tests check_365b5dc7a592_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第三十八条（节选）　建设主管部门应当加强既有建筑幕墙使用安全的监督管理，督促房屋安全责任人做好既有建筑幕墙的日常维护和检修工作。
并列两项任务
-/
def check_de65460be91e_38 : Rule := ⟨"建设主管部门", "加强既有建筑幕墙使用安全的监督管理", "督促房屋安全责任人做好既有建筑幕墙的日常维护和检修工作", []⟩
theorem rule_de65460be91e_38 (x : Record) :
    review check_de65460be91e_38 x = .missing ↔ gap check_de65460be91e_38 x :=
  missing_iff check_de65460be91e_38 x
example : tests check_de65460be91e_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第四十三条（节选）　市、区人民政府应当编制房屋安全应急预案，定期组织应急处置培训和应急演练。
并列两项任务
-/
def check_de65460be91e_43 : Rule := ⟨"市、区人民政府", "编制房屋安全应急预案", "定期组织应急处置培训和应急演练", []⟩
theorem rule_de65460be91e_43 (x : Record) :
    review check_de65460be91e_43 x = .missing ↔ gap check_de65460be91e_43 x :=
  missing_iff check_de65460be91e_43 x
example : tests check_de65460be91e_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第四十六条（节选）　市、区房屋主管部门应当指导街道办事处、乡（镇）人民政府开展房屋安全使用常识普及工作，提高村民的房屋使用安全意识。
并列两项任务
-/
def check_de65460be91e_46 : Rule := ⟨"市、区房屋主管部门", "指导街道办事处、乡（镇）人民政府开展房屋安全使用常识普及工作", "提高村民的房屋使用安全意识", []⟩
theorem rule_de65460be91e_46 (x : Record) :
    review check_de65460be91e_46 x = .missing ↔ gap check_de65460be91e_46 x :=
  missing_iff check_de65460be91e_46 x
example : tests check_de65460be91e_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文节选
第三十七条（节选）　卫生健康、教育等部门应当建立健全托育服务监督管理机制、投诉举报处理机制、守信激励和失信惩戒机制，加强对托育服务组织的事中事后监督管理。
并列两项任务
-/
def check_a361da0f0272_37 : Rule := ⟨"卫生健康、教育等部门", "建立健全托育服务监督管理机制、投诉举报处理机制、守信激励和失信惩戒机制", "加强对托育服务组织的事中事后监督管理", []⟩
theorem rule_a361da0f0272_37 (x : Record) :
    review check_a361da0f0272_37 x = .missing ↔ gap check_a361da0f0272_37 x :=
  missing_iff check_a361da0f0272_37 x
example : tests check_a361da0f0272_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第十七条（节选）　市、区人民政府及其有关部门应当鼓励民营企业持续加大研发投入，提升科技创新能力，支持民营企业承担科技计划项目、建设重大创新平台、培育技术创新人才。
并列三项任务
-/
def check_0a33ebb02b22_17 : Rule := ⟨"市、区人民政府及其有关部门", "鼓励民营企业持续加大研发投入", "提升科技创新能力", ["支持民营企业承担科技计划项目、建设重大创新平台、培育技术创新人才"]⟩
theorem rule_0a33ebb02b22_17 (x : Record) :
    review check_0a33ebb02b22_17 x = .missing ↔ gap check_0a33ebb02b22_17 x :=
  missing_iff check_0a33ebb02b22_17 x
example : tests check_0a33ebb02b22_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第二十五条（节选）　市人民政府应当建立健全与科技创新中心建设相匹配的人才培养、发现、引进、使用、评价、激励、流动机制，加强科技创新人才队伍建设。
并列两项任务
-/
def check_0a33ebb02b22_25 : Rule := ⟨"市人民政府", "建立健全与科技创新中心建设相匹配的人才培养、发现、引进、使用、评价、激励、流动机制", "加强科技创新人才队伍建设", []⟩
theorem rule_0a33ebb02b22_25 (x : Record) :
    review check_0a33ebb02b22_25 x = .missing ↔ gap check_0a33ebb02b22_25 x :=
  missing_iff check_0a33ebb02b22_25 x
example : tests check_0a33ebb02b22_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第三十一条（节选）　市、区人民政府及其有关部门应当健全促进科技成果转化及产业化的组织协调和政策协同机制，培育和发展技术交易市场，加强科技成果转化服务平台建设，促进创新主体加快科技成果转化，推动科技创新和产业创新深度融合。
并列五项任务
-/
def check_0a33ebb02b22_31 : Rule := ⟨"市、区人民政府及其有关部门", "健全促进科技成果转化及产业化的组织协调和政策协同机制", "培育和发展技术交易市场", ["加强科技成果转化服务平台建设", "促进创新主体加快科技成果转化", "推动科技创新和产业创新深度融合"]⟩
theorem rule_0a33ebb02b22_31 (x : Record) :
    review check_0a33ebb02b22_31 x = .missing ↔ gap check_0a33ebb02b22_31 x :=
  missing_iff check_0a33ebb02b22_31 x
example : tests check_0a33ebb02b22_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第三十四条（节选）　市、区人民政府及其有关部门应当加大应用场景开放力度，组织发布应用场景建设需求清单，支持开展新技术、新产品、新服务、新模式应用试验。
并列三项任务
-/
def check_0a33ebb02b22_34 : Rule := ⟨"市、区人民政府及其有关部门", "加大应用场景开放力度", "组织发布应用场景建设需求清单", ["支持开展新技术、新产品、新服务、新模式应用试验"]⟩
theorem rule_0a33ebb02b22_34 (x : Record) :
    review check_0a33ebb02b22_34 x = .missing ↔ gap check_0a33ebb02b22_34 x :=
  missing_iff check_0a33ebb02b22_34 x
example : tests check_0a33ebb02b22_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第三十五条（节选）　市、区人民政府应当加强科技园区发展建设，创新体制机制，完善基础设施，提高管理与服务水平，推动园区产业集聚，培育发展创新型产业集群。
并列六项任务
-/
def check_0a33ebb02b22_35 : Rule := ⟨"市、区人民政府", "加强科技园区发展建设", "创新体制机制", ["完善基础设施", "提高管理与服务水平", "推动园区产业集聚", "培育发展创新型产业集群"]⟩
theorem rule_0a33ebb02b22_35 (x : Record) :
    review check_0a33ebb02b22_35 x = .missing ↔ gap check_0a33ebb02b22_35 x :=
  missing_iff check_0a33ebb02b22_35 x
example : tests check_0a33ebb02b22_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第三十六条（节选）　市、区人民政府应当推动传统产业改造提升，促进优势产业、新兴产业发展壮大，加快布局未来产业；
并列三项任务
-/
def check_0a33ebb02b22_36 : Rule := ⟨"市、区人民政府", "推动传统产业改造提升", "促进优势产业、新兴产业发展壮大", ["加快布局未来产业"]⟩
theorem rule_0a33ebb02b22_36 (x : Record) :
    review check_0a33ebb02b22_36 x = .missing ↔ gap check_0a33ebb02b22_36 x :=
  missing_iff check_0a33ebb02b22_36 x
example : tests check_0a33ebb02b22_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第三十九条（节选）　市、区人民政府应当制定并落实科技创新股权投资激励奖补政策，支持股权投资基金投资初创期科技型企业。
并列两项任务
-/
def check_0a33ebb02b22_39 : Rule := ⟨"市、区人民政府", "制定并落实科技创新股权投资激励奖补政策", "支持股权投资基金投资初创期科技型企业", []⟩
theorem rule_0a33ebb02b22_39 (x : Record) :
    review check_0a33ebb02b22_39 x = .missing ↔ gap check_0a33ebb02b22_39 x :=
  missing_iff check_0a33ebb02b22_39 x
example : tests check_0a33ebb02b22_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第四十五条（节选）　市、区人民政府应当支持科技服务机构发展，支持技术经理人、创业孵化人才、知识产权人才等科技服务人才的培养和引进。
并列两项任务
-/
def check_0a33ebb02b22_45 : Rule := ⟨"市、区人民政府", "支持科技服务机构发展", "支持技术经理人、创业孵化人才、知识产权人才等科技服务人才的培养和引进", []⟩
theorem rule_0a33ebb02b22_45 (x : Record) :
    review check_0a33ebb02b22_45 x = .missing ↔ gap check_0a33ebb02b22_45 x :=
  missing_iff check_0a33ebb02b22_45 x
example : tests check_0a33ebb02b22_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第四十六条（节选）　市、区人民政府应当推进创新创业特色街区（园区、楼宇）和创新创业特色小镇建设，推动城市更新与创新创业融合发展。
并列两项任务
-/
def check_0a33ebb02b22_46 : Rule := ⟨"市、区人民政府", "推进创新创业特色街区（园区、楼宇）和创新创业特色小镇建设", "推动城市更新与创新创业融合发展", []⟩
theorem rule_0a33ebb02b22_46 (x : Record) :
    review check_0a33ebb02b22_46 x = .missing ↔ gap check_0a33ebb02b22_46 x :=
  missing_iff check_0a33ebb02b22_46 x
example : tests check_0a33ebb02b22_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第四十七条（节选）　市、区人民政府及其有关部门应当加强对科技型企业孵化器等创新创业载体的分类指导，实施动态管理，推动创新创业载体提升专业化精细化水平。
并列三项任务
-/
def check_0a33ebb02b22_47 : Rule := ⟨"市、区人民政府及其有关部门", "加强对科技型企业孵化器等创新创业载体的分类指导", "实施动态管理", ["推动创新创业载体提升专业化精细化水平"]⟩
theorem rule_0a33ebb02b22_47 (x : Record) :
    review check_0a33ebb02b22_47 x = .missing ↔ gap check_0a33ebb02b22_47 x :=
  missing_iff check_0a33ebb02b22_47 x
example : tests check_0a33ebb02b22_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第五十一条（节选）　市、区人民政府应当建立健全知识产权综合管理体制，完善知识产权创造、运用、保护、管理和服务机制。
并列两项任务
-/
def check_0a33ebb02b22_51 : Rule := ⟨"市、区人民政府", "建立健全知识产权综合管理体制", "完善知识产权创造、运用、保护、管理和服务机制", []⟩
theorem rule_0a33ebb02b22_51 (x : Record) :
    review check_0a33ebb02b22_51 x = .missing ↔ gap check_0a33ebb02b22_51 x :=
  missing_iff check_0a33ebb02b22_51 x
example : tests check_0a33ebb02b22_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第五十二条（节选）　市、区人民政府及其有关部门应当建立健全重点行业和领域的知识产权侵权行为快速查处机制，提高行政执法效率。
并列两项任务
-/
def check_0a33ebb02b22_52 : Rule := ⟨"市、区人民政府及其有关部门", "建立健全重点行业和领域的知识产权侵权行为快速查处机制", "提高行政执法效率", []⟩
theorem rule_0a33ebb02b22_52 (x : Record) :
    review check_0a33ebb02b22_52 x = .missing ↔ gap check_0a33ebb02b22_52 x :=
  missing_iff check_0a33ebb02b22_52 x
example : tests check_0a33ebb02b22_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第五十五条（节选）　市、区人民政府及其有关部门应当加强科研诚信建设，推进科技创新活动诚信管理。
并列两项任务
-/
def check_0a33ebb02b22_55 : Rule := ⟨"市、区人民政府及其有关部门", "加强科研诚信建设", "推进科技创新活动诚信管理", []⟩
theorem rule_0a33ebb02b22_55 (x : Record) :
    review check_0a33ebb02b22_55 x = .missing ↔ gap check_0a33ebb02b22_55 x :=
  missing_iff check_0a33ebb02b22_55 x
example : tests check_0a33ebb02b22_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第二十条（节选）　市、区人民政府及有关部门应当建立、健全文明行为奖励表彰制度，制定关爱道德模范、文明市民等文明人物的政策。
并列两项任务
-/
def check_5d0326d43d71_20 : Rule := ⟨"市、区人民政府及有关部门", "建立、健全文明行为奖励表彰制度", "制定关爱道德模范、文明市民等文明人物的政策", []⟩
theorem rule_5d0326d43d71_20 (x : Record) :
    review check_5d0326d43d71_20 x = .missing ↔ gap check_5d0326d43d71_20 x :=
  missing_iff check_5d0326d43d71_20 x
example : tests check_5d0326d43d71_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第二十二条（节选）　市、区人民政府及有关部门应当引导社会组织参与城市文明建设，采取措施培育各类社会公益、慈善组织，鼓励社会公益、慈善组织发挥其在文明行为促进中的作用。
并列三项任务
-/
def check_5d0326d43d71_22 : Rule := ⟨"市、区人民政府及有关部门", "引导社会组织参与城市文明建设", "采取措施培育各类社会公益、慈善组织", ["鼓励社会公益、慈善组织发挥其在文明行为促进中的作用"]⟩
theorem rule_5d0326d43d71_22 (x : Record) :
    review check_5d0326d43d71_22 x = .missing ↔ gap check_5d0326d43d71_22 x :=
  missing_iff check_5d0326d43d71_22 x
example : tests check_5d0326d43d71_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第三十二条（节选）　交通运输、旅游、园林和林业等部门应当组织有关单位在机场、码头、车站、地铁站、商场、公园、景区、游乐场所等公共场所，宣传、倡导文明出行、文明旅游。
并列两项任务
-/
def check_5d0326d43d71_32 : Rule := ⟨"交通运输、旅游、园林和林业等部门", "组织有关单位在机场、码头、车站、地铁站、商场、公园、景区、游乐场所等公共场所", "宣传、倡导文明出行、文明旅游", []⟩
theorem rule_5d0326d43d71_32 (x : Record) :
    review check_5d0326d43d71_32 x = .missing ↔ gap check_5d0326d43d71_32 x :=
  missing_iff check_5d0326d43d71_32 x
example : tests check_5d0326d43d71_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第五条（节选）　市、区人民政府其他有关部门应当依法履行各自职责，保障和促进旅游业的发展。
并列两项任务
-/
def check_8ae7d6606ffe_5 : Rule := ⟨"市、区人民政府其他有关部门", "依法履行各自职责", "保障和促进旅游业的发展", []⟩
theorem rule_8ae7d6606ffe_5 (x : Record) :
    review check_8ae7d6606ffe_5 x = .missing ↔ gap check_8ae7d6606ffe_5 x :=
  missing_iff check_8ae7d6606ffe_5 x
example : tests check_8ae7d6606ffe_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第九条（节选）　市人民政府应当加强旅游信息化建设，建立全市及区域性智慧旅游公共服务平台，健全旅游信息、咨询、救助等旅游公共服务体系。
并列三项任务
-/
def check_8ae7d6606ffe_9 : Rule := ⟨"市人民政府", "加强旅游信息化建设", "建立全市及区域性智慧旅游公共服务平台", ["健全旅游信息、咨询、救助等旅游公共服务体系"]⟩
theorem rule_8ae7d6606ffe_9 (x : Record) :
    review check_8ae7d6606ffe_9 x = .missing ↔ gap check_8ae7d6606ffe_9 x :=
  missing_iff check_8ae7d6606ffe_9 x
example : tests check_8ae7d6606ffe_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第九条（节选）　市、区人民政府应当支持智能网联汽车整车、关键零部件、研发服务、运输经营服务等相关产业链企业发展，支持搭建智能网联汽车测试、应用、管理、服务等平台，培育智能网联汽车产业发展生态，提升全产业链、全周期服务水平。
并列四项任务
-/
def check_b436d893e56e_9 : Rule := ⟨"市、区人民政府", "支持智能网联汽车整车、关键零部件、研发服务、运输经营服务等相关产业链企业发展", "支持搭建智能网联汽车测试、应用、管理、服务等平台", ["培育智能网联汽车产业发展生态", "提升全产业链、全周期服务水平"]⟩
theorem rule_b436d893e56e_9 (x : Record) :
    review check_b436d893e56e_9 x = .missing ↔ gap check_b436d893e56e_9 x :=
  missing_iff check_b436d893e56e_9 x
example : tests check_b436d893e56e_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第十三条（节选）　市、区人民政府应当支持智能网联汽车、智能交通、智慧城市深度融合，推动智能网联汽车相关智慧产业发展，构建实时动态感知、云端调度规划、高效精准决策的运营管理体系。
并列三项任务
-/
def check_b436d893e56e_13 : Rule := ⟨"市、区人民政府", "支持智能网联汽车、智能交通、智慧城市深度融合", "推动智能网联汽车相关智慧产业发展", ["构建实时动态感知、云端调度规划、高效精准决策的运营管理体系"]⟩
theorem rule_b436d893e56e_13 (x : Record) :
    review check_b436d893e56e_13 x = .missing ↔ gap check_b436d893e56e_13 x :=
  missing_iff check_b436d893e56e_13 x
example : tests check_b436d893e56e_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第十四条（节选）　市、区人民政府应当支持智能网联汽车有关数据依法合理有效利用，建立健全智能网联汽车产业链上下游数据开发利用的合作机制，鼓励开发数据服务产品。
并列三项任务
-/
def check_b436d893e56e_14 : Rule := ⟨"市、区人民政府", "支持智能网联汽车有关数据依法合理有效利用", "建立健全智能网联汽车产业链上下游数据开发利用的合作机制", ["鼓励开发数据服务产品"]⟩
theorem rule_b436d893e56e_14 (x : Record) :
    review check_b436d893e56e_14 x = .missing ↔ gap check_b436d893e56e_14 x :=
  missing_iff check_b436d893e56e_14 x
example : tests check_b436d893e56e_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第二十九条（节选）　市、区人民政府应当建立健全智能网联汽车安全保障体系，加强车辆运行、应用服务、网络、数据和个人信息等安全管理和保护。
并列两项任务
-/
def check_b436d893e56e_29 : Rule := ⟨"市、区人民政府", "建立健全智能网联汽车安全保障体系", "加强车辆运行、应用服务、网络、数据和个人信息等安全管理和保护", []⟩
theorem rule_b436d893e56e_29 (x : Record) :
    review check_b436d893e56e_29 x = .missing ↔ gap check_b436d893e56e_29 x :=
  missing_iff check_b436d893e56e_29 x
example : tests check_b436d893e56e_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第三条（节选）　国家机关、社会团体、企业事业单位、基层群众性自治组织、学校和其他社会组织以及家庭和成年公民应当依法履行保护、教育未成年人的责任，优化未成年人成长环境，保障未成年人合法权益。
并列三项任务
-/
def check_486b456528a5_3 : Rule := ⟨"国家机关、社会团体、企业事业单位、基层群众性自治组织、学校和其他社会组织以及家庭和成年公民", "依法履行保护、教育未成年人的责任", "优化未成年人成长环境", ["保障未成年人合法权益"]⟩
theorem rule_486b456528a5_3 (x : Record) :
    review check_486b456528a5_3 x = .missing ↔ gap check_486b456528a5_3 x :=
  missing_iff check_486b456528a5_3 x
example : tests check_486b456528a5_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第二十七条（节选）　市、区人民政府应当保障专门学校的办学条件，采取购买社会服务、依法减免有关税费等方式扶持民办学校教育事业的发展。
并列两项任务
-/
def check_486b456528a5_27 : Rule := ⟨"市、区人民政府", "保障专门学校的办学条件", "采取购买社会服务、依法减免有关税费等方式扶持民办学校教育事业的发展", []⟩
theorem rule_486b456528a5_27 (x : Record) :
    review check_486b456528a5_27 x = .missing ↔ gap check_486b456528a5_27 x :=
  missing_iff check_486b456528a5_27 x
example : tests check_486b456528a5_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181821b26290182237298e623c8
原文节选
第二十三条（节选）　市、区人民政府应当加强水土保持的监测工作，建立健全水土保持监测机构，完善监测网络体系。
并列三项任务
-/
def check_e86d94a9dbed_23 : Rule := ⟨"市、区人民政府", "加强水土保持的监测工作", "建立健全水土保持监测机构", ["完善监测网络体系"]⟩
theorem rule_e86d94a9dbed_23 (x : Record) :
    review check_e86d94a9dbed_23 x = .missing ↔ gap check_e86d94a9dbed_23 x :=
  missing_iff check_e86d94a9dbed_23 x
example : tests check_e86d94a9dbed_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第十五条（节选）　市、区人民政府应当采取措施鼓励建设小型雨水集流和储水设施，提高水资源利用效率。
并列两项任务
-/
def check_41e768e84e07_15 : Rule := ⟨"市、区人民政府", "采取措施鼓励建设小型雨水集流和储水设施", "提高水资源利用效率", []⟩
theorem rule_41e768e84e07_15 (x : Record) :
    review check_41e768e84e07_15 x = .missing ↔ gap check_41e768e84e07_15 x :=
  missing_iff check_41e768e84e07_15 x
example : tests check_41e768e84e07_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第二十一条（节选）　市、区人民政府应当采取措施扶持节水灌溉企业和其他组织，推广农业节水灌溉技术和节水灌溉设备的应用，推进灌区节水改造，发展节水灌溉产业，提高水的利用效率。
并列五项任务
-/
def check_41e768e84e07_21 : Rule := ⟨"市、区人民政府", "采取措施扶持节水灌溉企业和其他组织", "推广农业节水灌溉技术和节水灌溉设备的应用", ["推进灌区节水改造", "发展节水灌溉产业", "提高水的利用效率"]⟩
theorem rule_41e768e84e07_21 (x : Record) :
    review check_41e768e84e07_21 x = .missing ↔ gap check_41e768e84e07_21 x :=
  missing_iff check_41e768e84e07_21 x
example : tests check_41e768e84e07_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第三十四条（节选）　市、区人民政府应当加快城乡饮水工程建设，推进城乡供水统一管理，保障城乡居民饮用水水质和水量。
并列三项任务
-/
def check_41e768e84e07_34 : Rule := ⟨"市、区人民政府", "加快城乡饮水工程建设", "推进城乡供水统一管理", ["保障城乡居民饮用水水质和水量"]⟩
theorem rule_41e768e84e07_34 (x : Record) :
    review check_41e768e84e07_34 x = .missing ↔ gap check_41e768e84e07_34 x :=
  missing_iff check_41e768e84e07_34 x
example : tests check_41e768e84e07_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第四十条（节选）　市、区人民政府应当统筹安排，设立湖泊整治专项资金用于湖泊整治工作，并建立稳定的专项资金增长机制。
并列三项任务
-/
def check_41e768e84e07_40 : Rule := ⟨"市、区人民政府", "统筹安排", "设立湖泊整治专项资金用于湖泊整治工作", ["并建立稳定的专项资金增长机制"]⟩
theorem rule_41e768e84e07_40 (x : Record) :
    review check_41e768e84e07_40 x = .missing ↔ gap check_41e768e84e07_40 x :=
  missing_iff check_41e768e84e07_40 x
example : tests check_41e768e84e07_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市汉剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b116ff51bf0
原文节选
第十八条（节选）　市、区人民政府及其教育、文化、人力资源等部门应当加强汉剧艺术人才培养教育工作，完善人才培养、引进、管理、使用体制机制，制定汉剧艺术人才规划和培训计划，支持汉剧院团、高等学校、中等职业学校等培养汉剧艺术人才。
并列四项任务
-/
def check_2113465f2545_18 : Rule := ⟨"市、区人民政府及其教育、文化、人力资源等部门", "加强汉剧艺术人才培养教育工作", "完善人才培养、引进、管理、使用体制机制", ["制定汉剧艺术人才规划和培训计划", "支持汉剧院团、高等学校、中等职业学校等培养汉剧艺术人才"]⟩
theorem rule_2113465f2545_18 (x : Record) :
    review check_2113465f2545_18 x = .missing ↔ gap check_2113465f2545_18 x :=
  missing_iff check_2113465f2545_18 x
example : tests check_2113465f2545_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市汉剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b116ff51bf0
原文节选
第二十三条（节选）　市、区人民政府应当支持汉剧院团建设和发展，发挥其在汉剧保护传承中的载体作用。
并列两项任务
-/
def check_2113465f2545_23 : Rule := ⟨"市、区人民政府", "支持汉剧院团建设和发展", "发挥其在汉剧保护传承中的载体作用", []⟩
theorem rule_2113465f2545_23 (x : Record) :
    review check_2113465f2545_23 x = .missing ↔ gap check_2113465f2545_23 x :=
  missing_iff check_2113465f2545_23 x
example : tests check_2113465f2545_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
原文节选
第四条（节选）　市律师协会应当协助法律援助机构开展法律援助工作，支持律师依法办理法律援助案件，维护律师在开展法律援助工作中的合法权益。
并列三项任务
-/
def check_f08b8d734dc0_4 : Rule := ⟨"市律师协会", "协助法律援助机构开展法律援助工作", "支持律师依法办理法律援助案件", ["维护律师在开展法律援助工作中的合法权益"]⟩
theorem rule_f08b8d734dc0_4 (x : Record) :
    review check_f08b8d734dc0_4 x = .missing ↔ gap check_f08b8d734dc0_4 x :=
  missing_iff check_f08b8d734dc0_4 x
example : tests check_f08b8d734dc0_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第三十三条（节选）　测绘成果的生产、使用和保管单位应当建立测绘成果及资料档案管理制度，加强测绘成果管理基础设施建设和现代技术的应用，保障测绘成果的完整和安全。
并列三项任务
-/
def check_b34aa2023799_33 : Rule := ⟨"测绘成果的生产、使用和保管单位", "建立测绘成果及资料档案管理制度", "加强测绘成果管理基础设施建设和现代技术的应用", ["保障测绘成果的完整和安全"]⟩
theorem rule_b34aa2023799_33 (x : Record) :
    review check_b34aa2023799_33 x = .missing ↔ gap check_b34aa2023799_33 x :=
  missing_iff check_b34aa2023799_33 x
example : tests check_b34aa2023799_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第四十二条（节选）　市、区人民政府应当建立由城市管理、发展改革、国土规划、城乡建设、质量技术监督、安全生产监督、工商行政管理、公安、交通运输、环境保护等部门参加的燃气监督管理协调机制，研究解决与燃气事业发展、燃气监督管理相关的重大问题。
并列两项任务
-/
def check_6d4f35d209c5_42 : Rule := ⟨"市、区人民政府", "建立由城市管理、发展改革、国土规划、城乡建设、质量技术监督、安全生产监督、工商行政管理、公安、交通运输、环境保护等部门参加的燃气监督管理协调机制", "研究解决与燃气事业发展、燃气监督管理相关的重大问题", []⟩
theorem rule_6d4f35d209c5_42 (x : Record) :
    review check_6d4f35d209c5_42 x = .missing ↔ gap check_6d4f35d209c5_42 x :=
  missing_iff check_6d4f35d209c5_42 x
example : tests check_6d4f35d209c5_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第九条（节选）　市、区人民政府应当制定和实施环境卫生专项规划，组织开展城乡环境卫生整治，加强环境卫生基础设施建设，建立长效管理机制，提高城乡环境卫生治理水平。
并列五项任务
-/
def check_bdb807bda002_9 : Rule := ⟨"市、区人民政府", "制定和实施环境卫生专项规划", "组织开展城乡环境卫生整治", ["加强环境卫生基础设施建设", "建立长效管理机制", "提高城乡环境卫生治理水平"]⟩
theorem rule_bdb807bda002_9 (x : Record) :
    review check_bdb807bda002_9 x = .missing ↔ gap check_bdb807bda002_9 x :=
  missing_iff check_bdb807bda002_9 x
example : tests check_bdb807bda002_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第十二条（节选）　市、区人民政府应当制定农村改厕规划和年度工作计划，明确相关部门职责，推进农村改厕工作。
并列三项任务
-/
def check_bdb807bda002_12 : Rule := ⟨"市、区人民政府", "制定农村改厕规划和年度工作计划", "明确相关部门职责", ["推进农村改厕工作"]⟩
theorem rule_bdb807bda002_12 (x : Record) :
    review check_bdb807bda002_12 x = .missing ↔ gap check_bdb807bda002_12 x :=
  missing_iff check_bdb807bda002_12 x
example : tests check_bdb807bda002_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第十三条（节选）　市、区城管部门应当加强城乡生活垃圾收集、运输、处置设施建设，推进生活垃圾分类投放、收运和无害化处理。
并列两项任务
-/
def check_bdb807bda002_13 : Rule := ⟨"市、区城管部门", "加强城乡生活垃圾收集、运输、处置设施建设", "推进生活垃圾分类投放、收运和无害化处理", []⟩
theorem rule_bdb807bda002_13 (x : Record) :
    review check_bdb807bda002_13 x = .missing ↔ gap check_bdb807bda002_13 x :=
  missing_iff check_bdb807bda002_13 x
example : tests check_bdb807bda002_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第十四条（节选）　市、区水务、环保、城乡建设等部门应当加强城乡生活污水处理设施建设，推进城乡因地制宜建立污水处理系统，提高城乡生活污水处理能力。
并列三项任务
-/
def check_bdb807bda002_14 : Rule := ⟨"市、区水务、环保、城乡建设等部门", "加强城乡生活污水处理设施建设", "推进城乡因地制宜建立污水处理系统", ["提高城乡生活污水处理能力"]⟩
theorem rule_bdb807bda002_14 (x : Record) :
    review check_bdb807bda002_14 x = .missing ↔ gap check_bdb807bda002_14 x :=
  missing_iff check_bdb807bda002_14 x
example : tests check_bdb807bda002_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第十六条（节选）　农业部门应当指导农业生产经营者规范施用、控制化学肥料和农药，监督动物养殖场所的病死动物和动物排泄物的无害化处理。
并列两项任务
-/
def check_bdb807bda002_16 : Rule := ⟨"农业部门", "指导农业生产经营者规范施用、控制化学肥料和农药", "监督动物养殖场所的病死动物和动物排泄物的无害化处理", []⟩
theorem rule_bdb807bda002_16 (x : Record) :
    review check_bdb807bda002_16 x = .missing ↔ gap check_bdb807bda002_16 x :=
  missing_iff check_bdb807bda002_16 x
example : tests check_bdb807bda002_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第十八条（节选）　市、区食品监督管理部门应当建立健全食品安全全程监管工作机制，加强对食品生产经营者的监管，保障食品安全。
并列三项任务
-/
def check_bdb807bda002_18 : Rule := ⟨"市、区食品监督管理部门", "建立健全食品安全全程监管工作机制", "加强对食品生产经营者的监管", ["保障食品安全"]⟩
theorem rule_bdb807bda002_18 (x : Record) :
    review check_bdb807bda002_18 x = .missing ↔ gap check_bdb807bda002_18 x :=
  missing_iff check_bdb807bda002_18 x
example : tests check_bdb807bda002_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第二十二条（节选）　市、区卫生主管部门应当完善卫生服务体系，健全疾病预防控制网络，加强疾病监测与管理，实施免疫规划，加强妇幼保健，提高居民人均期望寿命和健康水平。
并列六项任务
-/
def check_bdb807bda002_22 : Rule := ⟨"市、区卫生主管部门", "完善卫生服务体系", "健全疾病预防控制网络", ["加强疾病监测与管理", "实施免疫规划", "加强妇幼保健", "提高居民人均期望寿命和健康水平"]⟩
theorem rule_bdb807bda002_22 (x : Record) :
    review check_bdb807bda002_22 x = .missing ↔ gap check_bdb807bda002_22 x :=
  missing_iff check_bdb807bda002_22 x
example : tests check_bdb807bda002_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第二十九条（节选）　市房屋主管部门应当建立健全业主电子投票系统，免费提供给业主投票使用。
并列两项任务
-/
def check_e20e554c4e88_29 : Rule := ⟨"市房屋主管部门", "建立健全业主电子投票系统", "免费提供给业主投票使用", []⟩
theorem rule_e20e554c4e88_29 (x : Record) :
    review check_e20e554c4e88_29 x = .missing ↔ gap check_e20e554c4e88_29 x :=
  missing_iff check_e20e554c4e88_29 x
example : tests check_e20e554c4e88_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第四十七条（节选）　市、区人民政府应当建立保障性住房物业服务费补偿机制，制定并落实补贴政策。
并列两项任务
-/
def check_e20e554c4e88_47 : Rule := ⟨"市、区人民政府", "建立保障性住房物业服务费补偿机制", "制定并落实补贴政策", []⟩
theorem rule_e20e554c4e88_47 (x : Record) :
    review check_e20e554c4e88_47 x = .missing ↔ gap check_e20e554c4e88_47 x :=
  missing_iff check_e20e554c4e88_47 x
example : tests check_e20e554c4e88_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第五十四条（节选）　物业服务企业应当开展依法文明养犬的宣传、引导，制止、记录违法养犬行为并及时向公安机关等有关部门报告。
并列两项任务
-/
def check_e20e554c4e88_54 : Rule := ⟨"物业服务企业", "开展依法文明养犬的宣传、引导", "制止、记录违法养犬行为并及时向公安机关等有关部门报告", []⟩
theorem rule_e20e554c4e88_54 (x : Record) :
    review check_e20e554c4e88_54 x = .missing ↔ gap check_e20e554c4e88_54 x :=
  missing_iff check_e20e554c4e88_54 x
example : tests check_e20e554c4e88_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第六十二条（节选）　供水经营单位应当保障物业的消防用水，配合相关专业机构对消防设施进行维修、保养和检测。
并列两项任务
-/
def check_e20e554c4e88_62 : Rule := ⟨"供水经营单位", "保障物业的消防用水", "配合相关专业机构对消防设施进行维修、保养和检测", []⟩
theorem rule_e20e554c4e88_62 (x : Record) :
    review check_e20e554c4e88_62 x = .missing ↔ gap check_e20e554c4e88_62 x :=
  missing_iff check_e20e554c4e88_62 x
example : tests check_e20e554c4e88_62 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886a41eb2e0122
原文节选
第四条（节选）　市、区人民政府应当建立献血工作联席会议制度，研究解决献血工作中的重大问题。
并列两项任务
-/
def check_6e3473c9354e_4 : Rule := ⟨"市、区人民政府", "建立献血工作联席会议制度", "研究解决献血工作中的重大问题", []⟩
theorem rule_6e3473c9354e_4 (x : Record) :
    review check_6e3473c9354e_4 x = .missing ↔ gap check_6e3473c9354e_4 x :=
  missing_iff check_6e3473c9354e_4 x
example : tests check_6e3473c9354e_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
原文节选
第十六条（节选）　农业农村主管部门、林业主管部门应当支持种质资源研发、植物新品种培育和育种材料创新，鼓励完成育种的单位和个人依法申请植物新品种权。
并列两项任务
-/
def check_be4e22bd5afe_16 : Rule := ⟨"农业农村主管部门、林业主管部门", "支持种质资源研发、植物新品种培育和育种材料创新", "鼓励完成育种的单位和个人依法申请植物新品种权", []⟩
theorem rule_be4e22bd5afe_16 (x : Record) :
    review check_be4e22bd5afe_16 x = .missing ↔ gap check_be4e22bd5afe_16 x :=
  missing_iff check_be4e22bd5afe_16 x
example : tests check_be4e22bd5afe_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
原文节选
第十八条（节选）　市、区人民政府应当完善知识产权转移转化机制，促进科技创新与产业创新融合。
并列两项任务
-/
def check_be4e22bd5afe_18 : Rule := ⟨"市、区人民政府", "完善知识产权转移转化机制", "促进科技创新与产业创新融合", []⟩
theorem rule_be4e22bd5afe_18 (x : Record) :
    review check_be4e22bd5afe_18 x = .missing ↔ gap check_be4e22bd5afe_18 x :=
  missing_iff check_be4e22bd5afe_18 x
example : tests check_be4e22bd5afe_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文节选
第四十五条（节选）　市、区人民政府应当统筹社会资源，加强戒毒人员的就业和社会保障工作，鼓励和支持社会组织、企业事业单位和个人参与戒毒人员就业服务工作。
并列三项任务
-/
def check_88dc54c14d2b_45 : Rule := ⟨"市、区人民政府", "统筹社会资源", "加强戒毒人员的就业和社会保障工作", ["鼓励和支持社会组织、企业事业单位和个人参与戒毒人员就业服务工作"]⟩
theorem rule_88dc54c14d2b_45 (x : Record) :
    review check_88dc54c14d2b_45 x = .missing ↔ gap check_88dc54c14d2b_45 x :=
  missing_iff check_88dc54c14d2b_45 x
example : tests check_88dc54c14d2b_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第十八条（节选）　市、区人民政府应当采取措施，加强科技创新人才、科技创新团队的培养和引进，改善科学技术人员的工作条件，提高科学技术人员待遇。
并列四项任务
-/
def check_7255433f243b_18 : Rule := ⟨"市、区人民政府", "采取措施", "加强科技创新人才、科技创新团队的培养和引进", ["改善科学技术人员的工作条件", "提高科学技术人员待遇"]⟩
theorem rule_7255433f243b_18 (x : Record) :
    review check_7255433f243b_18 x = .missing ↔ gap check_7255433f243b_18 x :=
  missing_iff check_7255433f243b_18 x
example : tests check_7255433f243b_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c
原文节选
第十二条（节选）　市、区人民政府应当建立健全开放、灵活、便捷的终身学习服务体系，完善注册学习、弹性学习和继续教育制度；
并列两项任务
-/
def check_f4d256f462ea_12 : Rule := ⟨"市、区人民政府", "建立健全开放、灵活、便捷的终身学习服务体系", "完善注册学习、弹性学习和继续教育制度", []⟩
theorem rule_f4d256f462ea_12 (x : Record) :
    review check_f4d256f462ea_12 x = .missing ↔ gap check_f4d256f462ea_12 x :=
  missing_iff check_f4d256f462ea_12 x
example : tests check_f4d256f462ea_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c
原文节选
第十九条（节选）　残疾人联合会以及教育、人力资源、民政等部门应当支持残疾人参加各类教育培训，提高残疾人职业技能和生活质量。
并列两项任务
-/
def check_f4d256f462ea_19 : Rule := ⟨"残疾人联合会以及教育、人力资源、民政等部门", "支持残疾人参加各类教育培训", "提高残疾人职业技能和生活质量", []⟩
theorem rule_f4d256f462ea_19 (x : Record) :
    review check_f4d256f462ea_19 x = .missing ↔ gap check_f4d256f462ea_19 x :=
  missing_iff check_f4d256f462ea_19 x
example : tests check_f4d256f462ea_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c
原文节选
第二十条（节选）　妇女联合会、工会以及教育等部门应当支持家长参加各类社区学校、家长学校等教育机构组织的学习活动，开展家庭教育宣传，普及家庭教育知识，推广家庭教育经验。
并列四项任务
-/
def check_f4d256f462ea_20 : Rule := ⟨"妇女联合会、工会以及教育等部门", "支持家长参加各类社区学校、家长学校等教育机构组织的学习活动", "开展家庭教育宣传", ["普及家庭教育知识", "推广家庭教育经验"]⟩
theorem rule_f4d256f462ea_20 (x : Record) :
    review check_f4d256f462ea_20 x = .missing ↔ gap check_f4d256f462ea_20 x :=
  missing_iff check_f4d256f462ea_20 x
example : tests check_f4d256f462ea_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第六条（节选）　公民、法人和其他组织应当支持轨道交通发展，保护轨道交通设施，维护轨道交通安全运营秩序。
并列三项任务
-/
def check_172e9ad8f38b_6 : Rule := ⟨"公民、法人和其他组织", "支持轨道交通发展", "保护轨道交通设施", ["维护轨道交通安全运营秩序"]⟩
theorem rule_172e9ad8f38b_6 (x : Record) :
    review check_172e9ad8f38b_6 x = .missing ↔ gap check_172e9ad8f38b_6 x :=
  missing_iff check_172e9ad8f38b_6 x
example : tests check_172e9ad8f38b_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文节选
第二十三条（节选）　市、区卫生主管部门应当制定突发事件医疗应急预案，定期组织急救中心、急救站开展演练，提高院前医疗急救和突发事件紧急医疗救援能力。
并列三项任务
-/
def check_be3d90d59304_23 : Rule := ⟨"市、区卫生主管部门", "制定突发事件医疗应急预案", "定期组织急救中心、急救站开展演练", ["提高院前医疗急救和突发事件紧急医疗救援能力"]⟩
theorem rule_be3d90d59304_23 (x : Record) :
    review check_be3d90d59304_23 x = .missing ↔ gap check_be3d90d59304_23 x :=
  missing_iff check_be3d90d59304_23 x
example : tests check_be3d90d59304_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文节选
第七条（节选）　市、区人民政府应当加强非物质文化遗产保护工作的宣传，提高全社会非物质文化遗产保护意识。
并列两项任务
-/
def check_4d444733aee1_7 : Rule := ⟨"市、区人民政府", "加强非物质文化遗产保护工作的宣传", "提高全社会非物质文化遗产保护意识", []⟩
theorem rule_4d444733aee1_7 (x : Record) :
    review check_4d444733aee1_7 x = .missing ↔ gap check_4d444733aee1_7 x :=
  missing_iff check_4d444733aee1_7 x
example : tests check_4d444733aee1_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文节选
第十六条（节选）　文化主管部门应当建立记忆项目名录，组织开展调查，收集相关资料和实物，建立文字、图片、音像等资料档案库。
并列四项任务
-/
def check_4d444733aee1_16 : Rule := ⟨"文化主管部门", "建立记忆项目名录", "组织开展调查", ["收集相关资料和实物", "建立文字、图片、音像等资料档案库"]⟩
theorem rule_4d444733aee1_16 (x : Record) :
    review check_4d444733aee1_16 x = .missing ↔ gap check_4d444733aee1_16 x :=
  missing_iff check_4d444733aee1_16 x
example : tests check_4d444733aee1_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
