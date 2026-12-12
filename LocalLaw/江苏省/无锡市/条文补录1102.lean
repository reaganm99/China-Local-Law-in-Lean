import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第五十六条（节选）　市、县级市、区人民政府应当完善科技、金融、产业结合发展机制，加大资源条件保障和政策扶持力度，健全覆盖科技创新创业全周期、全链条的融资支持体系，引导金融机构、投资机构等面向科技创新主体和科技创新活动需求，提供投资、贷款、担保、保险、上市等各类专业化服务。
并列五项任务
-/
def check_89eadd110cc4_56 : Rule := ⟨"市、县级市、区人民政府", "完善科技、金融、产业结合发展机制", "加大资源条件保障和政策扶持力度", ["健全覆盖科技创新创业全周期、全链条的融资支持体系", "引导金融机构、投资机构等面向科技创新主体和科技创新活动需求", "提供投资、贷款、担保、保险、上市等各类专业化服务"]⟩
theorem rule_89eadd110cc4_56 (x : Record) :
    review check_89eadd110cc4_56 x = .missing ↔ gap check_89eadd110cc4_56 x :=
  missing_iff check_89eadd110cc4_56 x
example : tests check_89eadd110cc4_56 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第五十八条（节选）　市、县级市、区人民政府应当加大科技创业投资引导资金投入，运用阶段参股、奖励补贴和风险补偿等政策，鼓励社会资本投资支持早期创业科技项目和科技型中小微企业。
并列三项任务
-/
def check_89eadd110cc4_58 : Rule := ⟨"市、县级市、区人民政府", "加大科技创业投资引导资金投入", "运用阶段参股、奖励补贴和风险补偿等政策", ["鼓励社会资本投资支持早期创业科技项目和科技型中小微企业"]⟩
theorem rule_89eadd110cc4_58 (x : Record) :
    review check_89eadd110cc4_58 x = .missing ↔ gap check_89eadd110cc4_58 x :=
  missing_iff check_89eadd110cc4_58 x
example : tests check_89eadd110cc4_58 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
原文节选
第三十条（节选）　市、县级市、区人民政府应当健全严重精神障碍患者服务管理工作机制，组织开展患者的早期发现、登记报告、看护照料、救治救助等工作，明确有关部门职责分工以及保障措施。
并列三项任务
-/
def check_e19c0cc1029a_30 : Rule := ⟨"市、县级市、区人民政府", "健全严重精神障碍患者服务管理工作机制", "组织开展患者的早期发现、登记报告、看护照料、救治救助等工作", ["明确有关部门职责分工以及保障措施"]⟩
theorem rule_e19c0cc1029a_30 (x : Record) :
    review check_e19c0cc1029a_30 x = .missing ↔ gap check_e19c0cc1029a_30 x :=
  missing_iff check_e19c0cc1029a_30 x
example : tests check_e19c0cc1029a_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
原文节选
第三十六条（节选）　市、县级市人民政府应当完善基本医疗保险机制，优化对精神卫生专科医疗机构的结付方式，支持和改进精神卫生服务工作。
并列三项任务
-/
def check_e19c0cc1029a_36 : Rule := ⟨"市、县级市人民政府", "完善基本医疗保险机制", "优化对精神卫生专科医疗机构的结付方式", ["支持和改进精神卫生服务工作"]⟩
theorem rule_e19c0cc1029a_36 (x : Record) :
    review check_e19c0cc1029a_36 x = .missing ↔ gap check_e19c0cc1029a_36 x :=
  missing_iff check_e19c0cc1029a_36 x
example : tests check_e19c0cc1029a_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
原文节选
第三十七条（节选）　市、县级市、区人民政府应当加强精神卫生从业人员队伍建设，鼓励和支持高等学校、职业学校开设精神、心理、康复等相关专业，支持精神卫生专科医疗机构设立实习实训基地，促进精神卫生专业人才的培养。
并列四项任务
-/
def check_e19c0cc1029a_37 : Rule := ⟨"市、县级市、区人民政府", "加强精神卫生从业人员队伍建设", "鼓励和支持高等学校、职业学校开设精神、心理、康复等相关专业", ["支持精神卫生专科医疗机构设立实习实训基地", "促进精神卫生专业人才的培养"]⟩
theorem rule_e19c0cc1029a_37 (x : Record) :
    review check_e19c0cc1029a_37 x = .missing ↔ gap check_e19c0cc1029a_37 x :=
  missing_iff check_e19c0cc1029a_37 x
example : tests check_e19c0cc1029a_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第十九条（节选）　市、县级市、区人民政府应当建立健全终身职业技能培训制度，支持常态化开展各类职业技能培训；
并列两项任务
-/
def check_1b9d89d6a25f_19 : Rule := ⟨"市、县级市、区人民政府", "建立健全终身职业技能培训制度", "支持常态化开展各类职业技能培训", []⟩
theorem rule_1b9d89d6a25f_19 (x : Record) :
    review check_1b9d89d6a25f_19 x = .missing ↔ gap check_1b9d89d6a25f_19 x :=
  missing_iff check_1b9d89d6a25f_19 x
example : tests check_1b9d89d6a25f_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第二十二条（节选）　市、县级市、区人民政府应当支持发展技工教育，完善高技能人才培养体系，提高高技能人才培养培训规模和质量。
并列三项任务
-/
def check_1b9d89d6a25f_22 : Rule := ⟨"市、县级市、区人民政府", "支持发展技工教育", "完善高技能人才培养体系", ["提高高技能人才培养培训规模和质量"]⟩
theorem rule_1b9d89d6a25f_22 (x : Record) :
    review check_1b9d89d6a25f_22 x = .missing ↔ gap check_1b9d89d6a25f_22 x :=
  missing_iff check_1b9d89d6a25f_22 x
example : tests check_1b9d89d6a25f_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第二十一条（节选）　市、县级市、区人民政府及其有关部门应当推进车联网技术和产品在公共交通、交通管控、智慧停车等领域的应用，提升智能交通服务水平和出行效率，保障出行安全。
并列三项任务
-/
def check_1449a441bb63_21 : Rule := ⟨"市、县级市、区人民政府及其有关部门", "推进车联网技术和产品在公共交通、交通管控、智慧停车等领域的应用", "提升智能交通服务水平和出行效率", ["保障出行安全"]⟩
theorem rule_1449a441bb63_21 (x : Record) :
    review check_1449a441bb63_21 x = .missing ↔ gap check_1449a441bb63_21 x :=
  missing_iff check_1449a441bb63_21 x
example : tests check_1449a441bb63_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第二十四条（节选）　市、县级市、区人民政府应当推动车联网技术创新，加强车联网技术基础研究、应用研究和技术成果转化，逐步完善产业技术创新体系和共性基础技术供给体系。
并列三项任务
-/
def check_1449a441bb63_24 : Rule := ⟨"市、县级市、区人民政府", "推动车联网技术创新", "加强车联网技术基础研究、应用研究和技术成果转化", ["逐步完善产业技术创新体系和共性基础技术供给体系"]⟩
theorem rule_1449a441bb63_24 (x : Record) :
    review check_1449a441bb63_24 x = .missing ↔ gap check_1449a441bb63_24 x :=
  missing_iff check_1449a441bb63_24 x
example : tests check_1449a441bb63_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第二十九条（节选）　市、县级市、区人民政府应当培育扶持车联网企业，支持车联网项目建设，促进车联网产业发展。
并列三项任务
-/
def check_1449a441bb63_29 : Rule := ⟨"市、县级市、区人民政府", "培育扶持车联网企业", "支持车联网项目建设", ["促进车联网产业发展"]⟩
theorem rule_1449a441bb63_29 (x : Record) :
    review check_1449a441bb63_29 x = .missing ↔ gap check_1449a441bb63_29 x :=
  missing_iff check_1449a441bb63_29 x
example : tests check_1449a441bb63_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第三十二条（节选）　市、县级市、区人民政府应当推进车联网企业梯度培育，引进和培育车联网领域龙头企业，支持中小企业与车联网领域龙头企业配套协作。
并列三项任务
-/
def check_1449a441bb63_32 : Rule := ⟨"市、县级市、区人民政府", "推进车联网企业梯度培育", "引进和培育车联网领域龙头企业", ["支持中小企业与车联网领域龙头企业配套协作"]⟩
theorem rule_1449a441bb63_32 (x : Record) :
    review check_1449a441bb63_32 x = .missing ↔ gap check_1449a441bb63_32 x :=
  missing_iff check_1449a441bb63_32 x
example : tests check_1449a441bb63_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第三十四条（节选）　市、县级市、区人民政府及其有关部门和单位应当加强车联网网络、数据、个人信息、车辆运行和应用服务的安全保护，组织推进、指导监督车联网安全保障工作。
并列两项任务
-/
def check_1449a441bb63_34 : Rule := ⟨"市、县级市、区人民政府及其有关部门和单位", "加强车联网网络、数据、个人信息、车辆运行和应用服务的安全保护", "组织推进、指导监督车联网安全保障工作", []⟩
theorem rule_1449a441bb63_34 (x : Record) :
    review check_1449a441bb63_34 x = .missing ↔ gap check_1449a441bb63_34 x :=
  missing_iff check_1449a441bb63_34 x
example : tests check_1449a441bb63_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第四十五条（节选）　市、县级市、区人民政府及其有关部门应当安排车联网发展资金和产业专项资金，建立多元化的投融资机制，引导社会资本参与车联网发展。
并列三项任务
-/
def check_1449a441bb63_45 : Rule := ⟨"市、县级市、区人民政府及其有关部门", "安排车联网发展资金和产业专项资金", "建立多元化的投融资机制", ["引导社会资本参与车联网发展"]⟩
theorem rule_1449a441bb63_45 (x : Record) :
    review check_1449a441bb63_45 x = .missing ↔ gap check_1449a441bb63_45 x :=
  missing_iff check_1449a441bb63_45 x
example : tests check_1449a441bb63_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a521e15381ce0
原文节选
第十二条（节选）　市文化旅游主管部门应当制定实施涵盖编剧、表演等各领域的锡剧青年人才培养计划，推动建成专业能力强、层次结构合理的优秀青年演职员队伍；
并列两项任务
-/
def check_dfae19bd5462_12 : Rule := ⟨"市文化旅游主管部门", "制定实施涵盖编剧、表演等各领域的锡剧青年人才培养计划", "推动建成专业能力强、层次结构合理的优秀青年演职员队伍", []⟩
theorem rule_dfae19bd5462_12 (x : Record) :
    review check_dfae19bd5462_12 x = .missing ↔ gap check_dfae19bd5462_12 x :=
  missing_iff check_dfae19bd5462_12 x
example : tests check_dfae19bd5462_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a521e15381ce0
原文节选
第十三条（节选）　市人民政府及其教育、文化旅游主管部门应当加强锡剧后备人才培养，支持本地区的普通高等学校和文化艺术类职业学校申请开设锡剧相关专业，建立完善不同层次学校贯通培养机制；
并列三项任务
-/
def check_dfae19bd5462_13 : Rule := ⟨"市人民政府及其教育、文化旅游主管部门", "加强锡剧后备人才培养", "支持本地区的普通高等学校和文化艺术类职业学校申请开设锡剧相关专业", ["建立完善不同层次学校贯通培养机制"]⟩
theorem rule_dfae19bd5462_13 (x : Record) :
    review check_dfae19bd5462_13 x = .missing ↔ gap check_dfae19bd5462_13 x :=
  missing_iff check_dfae19bd5462_13 x
example : tests check_dfae19bd5462_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a521e15381ce0
原文节选
第十七条（节选）　市、县级市、区人民政府及其教育、文化旅游主管部门应当推进落实锡剧校园普及，建设锡剧特色传承学校，推广小锡班、锡剧社团模式，支持中小学校将锡剧纳入音乐课程和艺术类展演项目，开设锡剧校本课程，组织开展锡剧研学活动。
并列六项任务
-/
def check_dfae19bd5462_17 : Rule := ⟨"市、县级市、区人民政府及其教育、文化旅游主管部门", "推进落实锡剧校园普及", "建设锡剧特色传承学校", ["推广小锡班、锡剧社团模式", "支持中小学校将锡剧纳入音乐课程和艺术类展演项目", "开设锡剧校本课程", "组织开展锡剧研学活动"]⟩
theorem rule_dfae19bd5462_17 (x : Record) :
    review check_dfae19bd5462_17 x = .missing ↔ gap check_dfae19bd5462_17 x :=
  missing_iff check_dfae19bd5462_17 x
example : tests check_dfae19bd5462_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c68ce80758
原文节选
第十四条（节选）　国有公司、企业、事业单位应当建立健全各项管理制度，加强对高级管理人员以及财务、供应、销售等重要岗位人员的管理和监督。
并列两项任务
-/
def check_5aa3f0165e47_14 : Rule := ⟨"国有公司、企业、事业单位", "建立健全各项管理制度", "加强对高级管理人员以及财务、供应、销售等重要岗位人员的管理和监督", []⟩
theorem rule_5aa3f0165e47_14 (x : Record) :
    review check_5aa3f0165e47_14 x = .missing ↔ gap check_5aa3f0165e47_14 x :=
  missing_iff check_5aa3f0165e47_14 x
example : tests check_5aa3f0165e47_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
