import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《上海口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e715700b375e
原文节选
第十六条（节选）　市口岸服务部门应当组织口岸查验机构和相关单位进驻集中通关服务场所联合办公，并建立日常运行协调机制，推进通关服务场所完善功能、优化服务。
并列三项任务
-/
def check_762eb46939fe_16 : Rule := ⟨"市口岸服务部门", "组织口岸查验机构和相关单位进驻集中通关服务场所联合办公", "并建立日常运行协调机制", ["推进通关服务场所完善功能、优化服务"]⟩
theorem rule_762eb46939fe_16 (x : Record) :
    review check_762eb46939fe_16 x = .missing ↔ gap check_762eb46939fe_16 x :=
  missing_iff check_762eb46939fe_16 x
example : tests check_762eb46939fe_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e715700b375e
原文节选
第二十一条（节选）　市口岸服务部门应当协调配合口岸查验机构创新区域通关监管模式，优化旅客、货物中转流程，扩大区域通关便利措施的适用范围。
并列三项任务
-/
def check_762eb46939fe_21 : Rule := ⟨"市口岸服务部门", "协调配合口岸查验机构创新区域通关监管模式", "优化旅客、货物中转流程", ["扩大区域通关便利措施的适用范围"]⟩
theorem rule_762eb46939fe_21 (x : Record) :
    review check_762eb46939fe_21 x = .missing ↔ gap check_762eb46939fe_21 x :=
  missing_iff check_762eb46939fe_21 x
example : tests check_762eb46939fe_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec3d072bf2
原文节选
第七条（节选）　市知识产权局和区（县）人民政府管理专利工作的部门（以下统称专利管理部门）以及其他有关行政部门应当指导企业、事业单位开展专利保护工作，引导企业、事业单位建立和完善专利管理制度。
并列两项任务
-/
def check_2bfa62861a85_7 : Rule := ⟨"市知识产权局和区（县）人民政府管理专利工作的部门（以下统称专利管理部门）以及其他有关行政部门", "指导企业、事业单位开展专利保护工作", "引导企业、事业单位建立和完善专利管理制度", []⟩
theorem rule_2bfa62861a85_7 (x : Record) :
    review check_2bfa62861a85_7 x = .missing ↔ gap check_2bfa62861a85_7 x :=
  missing_iff check_2bfa62861a85_7 x
example : tests check_2bfa62861a85_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第二十八条（节选）　市、区人民政府应当支持本地特色中药材品种选育和产地保护，扶持产业示范基地建设。
并列两项任务
-/
def check_081afdb5775d_28 : Rule := ⟨"市、区人民政府", "支持本地特色中药材品种选育和产地保护", "扶持产业示范基地建设", []⟩
theorem rule_081afdb5775d_28 (x : Record) :
    review check_081afdb5775d_28 x = .missing ↔ gap check_081afdb5775d_28 x :=
  missing_iff check_081afdb5775d_28 x
example : tests check_081afdb5775d_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第三十六条（节选）　市教育、人力资源社会保障、中医药管理等部门应当建立健全医教协同机制，推进中医药毕业后教育与专业学位教育相衔接，建立健全符合中医药特点的住院医师、专科医师规范化培训，提高中医医师中医思维和临床诊疗能力。
并列四项任务
-/
def check_081afdb5775d_36 : Rule := ⟨"市教育、人力资源社会保障、中医药管理等部门", "建立健全医教协同机制", "推进中医药毕业后教育与专业学位教育相衔接", ["建立健全符合中医药特点的住院医师、专科医师规范化培训", "提高中医医师中医思维和临床诊疗能力"]⟩
theorem rule_081afdb5775d_36 (x : Record) :
    review check_081afdb5775d_36 x = .missing ↔ gap check_081afdb5775d_36 x :=
  missing_iff check_081afdb5775d_36 x
example : tests check_081afdb5775d_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第三十九条（节选）　市人力资源社会保障、中医药管理部门应当建立健全名中医评选制度，开展名中医评选活动，发挥名中医在学术传承、人才培养中的引领作用。
并列三项任务
-/
def check_081afdb5775d_39 : Rule := ⟨"市人力资源社会保障、中医药管理部门", "建立健全名中医评选制度", "开展名中医评选活动", ["发挥名中医在学术传承、人才培养中的引领作用"]⟩
theorem rule_081afdb5775d_39 (x : Record) :
    review check_081afdb5775d_39 x = .missing ↔ gap check_081afdb5775d_39 x :=
  missing_iff check_081afdb5775d_39 x
example : tests check_081afdb5775d_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第四十二条（节选）　市科技部门与中医药管理部门应当建立协同联动的中医药科技规划和管理机制，建立符合中医药规律和特点的科研评价体系，完善中医药科研项目立项、评审、奖励、绩效评价机制，促进中医药创新发展。
并列四项任务
-/
def check_081afdb5775d_42 : Rule := ⟨"市科技部门与中医药管理部门", "建立协同联动的中医药科技规划和管理机制", "建立符合中医药规律和特点的科研评价体系", ["完善中医药科研项目立项、评审、奖励、绩效评价机制", "促进中医药创新发展"]⟩
theorem rule_081afdb5775d_42 (x : Record) :
    review check_081afdb5775d_42 x = .missing ↔ gap check_081afdb5775d_42 x :=
  missing_iff check_081afdb5775d_42 x
example : tests check_081afdb5775d_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第四十七条（节选）　市中医药管理、药品监管部门应当采取措施，支持有关专业机构和人员参与中医药国际标准和国际传统医学相关规则制定。
并列两项任务
-/
def check_081afdb5775d_47 : Rule := ⟨"市中医药管理、药品监管部门", "采取措施", "支持有关专业机构和人员参与中医药国际标准和国际传统医学相关规则制定", []⟩
theorem rule_081afdb5775d_47 (x : Record) :
    review check_081afdb5775d_47 x = .missing ↔ gap check_081afdb5775d_47 x :=
  missing_iff check_081afdb5775d_47 x
example : tests check_081afdb5775d_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第四十八条（节选）　市商务、中医药管理等部门应当培育具有核心竞争力的中医药服务贸易市场主体，推动中医药国际服务贸易平台建设，支持中医药企业开拓境外市场。
并列三项任务
-/
def check_081afdb5775d_48 : Rule := ⟨"市商务、中医药管理等部门", "培育具有核心竞争力的中医药服务贸易市场主体", "推动中医药国际服务贸易平台建设", ["支持中医药企业开拓境外市场"]⟩
theorem rule_081afdb5775d_48 (x : Record) :
    review check_081afdb5775d_48 x = .missing ↔ gap check_081afdb5775d_48 x :=
  missing_iff check_081afdb5775d_48 x
example : tests check_081afdb5775d_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市中华鲟保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201739dada33e1847
原文节选
第十二条（节选）　市渔业行政主管部门应当制定中华鲟增殖放流活动管理规定，规范增殖放流活动。
并列两项任务
-/
def check_33c7f98e845e_12 : Rule := ⟨"市渔业行政主管部门", "制定中华鲟增殖放流活动管理规定", "规范增殖放流活动", []⟩
theorem rule_33c7f98e845e_12 (x : Record) :
    review check_33c7f98e845e_12 x = .missing ↔ gap check_33c7f98e845e_12 x :=
  missing_iff check_33c7f98e845e_12 x
example : tests check_33c7f98e845e_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市中小学校学生伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc30c7d2b24
原文节选
第四条（节选）　各级教育行政部门应当加强对学校的管理，制定学校对学生安全保护的有关规定，指导和监督学校落实预防学生伤害事故的有关措施，指导和协调学生伤害事故的处理。
并列四项任务
-/
def check_911c981b2ee7_4 : Rule := ⟨"各级教育行政部门", "加强对学校的管理", "制定学校对学生安全保护的有关规定", ["指导和监督学校落实预防学生伤害事故的有关措施", "指导和协调学生伤害事故的处理"]⟩
theorem rule_911c981b2ee7_4 (x : Record) :
    review check_911c981b2ee7_4 x = .missing ↔ gap check_911c981b2ee7_4 x :=
  missing_iff check_911c981b2ee7_4 x
example : tests check_911c981b2ee7_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第十三条（节选）　市、相关区人民政府应当健全城乡一体的公共就业创业服务体系，完善城乡统一的就业统计和失业救助政策，推动形成平等竞争、规范有序、城乡一体的人力资源市场，统筹推进农村劳动力就业。
并列四项任务
-/
def check_94f4eb59eabd_13 : Rule := ⟨"市、相关区人民政府", "健全城乡一体的公共就业创业服务体系", "完善城乡统一的就业统计和失业救助政策", ["推动形成平等竞争、规范有序、城乡一体的人力资源市场", "统筹推进农村劳动力就业"]⟩
theorem rule_94f4eb59eabd_13 (x : Record) :
    review check_94f4eb59eabd_13 x = .missing ↔ gap check_94f4eb59eabd_13 x :=
  missing_iff check_94f4eb59eabd_13 x
example : tests check_94f4eb59eabd_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第二十五条（节选）　相关区人民政府应当编制乡村民宿发展规划，培育区域特色品牌，促进乡村民宿产业与相关产业融合发展。
并列三项任务
-/
def check_94f4eb59eabd_25 : Rule := ⟨"相关区人民政府", "编制乡村民宿发展规划", "培育区域特色品牌", ["促进乡村民宿产业与相关产业融合发展"]⟩
theorem rule_94f4eb59eabd_25 (x : Record) :
    review check_94f4eb59eabd_25 x = .missing ↔ gap check_94f4eb59eabd_25 x :=
  missing_iff check_94f4eb59eabd_25 x
example : tests check_94f4eb59eabd_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第二十七条（节选）　市、相关区人民政府应当强化科技、人才、用地等要素保障，加强横沙东滩等现代农业产业园规划和建设，推动科技研发、农业生产、加工物流、营销服务等向产业园集中，提升产业链、供应链现代化水平。
并列四项任务
-/
def check_94f4eb59eabd_27 : Rule := ⟨"市、相关区人民政府", "强化科技、人才、用地等要素保障", "加强横沙东滩等现代农业产业园规划和建设", ["推动科技研发、农业生产、加工物流、营销服务等向产业园集中", "提升产业链、供应链现代化水平"]⟩
theorem rule_94f4eb59eabd_27 (x : Record) :
    review check_94f4eb59eabd_27 x = .missing ↔ gap check_94f4eb59eabd_27 x :=
  missing_iff check_94f4eb59eabd_27 x
example : tests check_94f4eb59eabd_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第四十条（节选）　市、相关区人民政府应当加强基层群团组织建设，支持、规范和引导乡村社会组织发展。
并列两项任务
-/
def check_94f4eb59eabd_40 : Rule := ⟨"市、相关区人民政府", "加强基层群团组织建设", "支持、规范和引导乡村社会组织发展", []⟩
theorem rule_94f4eb59eabd_40 (x : Record) :
    review check_94f4eb59eabd_40 x = .missing ↔ gap check_94f4eb59eabd_40 x :=
  missing_iff check_94f4eb59eabd_40 x
example : tests check_94f4eb59eabd_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第四十六条（节选）　市、相关区人民政府应当实施乡村人才振兴项目，完善人才培养、引进、使用、激励措施，加强农业生产和经营、社会公共服务等各类农业农村人才队伍建设。
并列三项任务
-/
def check_94f4eb59eabd_46 : Rule := ⟨"市、相关区人民政府", "实施乡村人才振兴项目", "完善人才培养、引进、使用、激励措施", ["加强农业生产和经营、社会公共服务等各类农业农村人才队伍建设"]⟩
theorem rule_94f4eb59eabd_46 (x : Record) :
    review check_94f4eb59eabd_46 x = .missing ↔ gap check_94f4eb59eabd_46 x :=
  missing_iff check_94f4eb59eabd_46 x
example : tests check_94f4eb59eabd_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第四十七条（节选）　农业农村、教育、人力资源社会保障等部门应当加强农业技能培训，培育新型职业农民，加快培养农村创新创业带头人、农村电商人才、乡村手工业者和传统技艺人才、乡村建设工匠等。
并列三项任务
-/
def check_94f4eb59eabd_47 : Rule := ⟨"农业农村、教育、人力资源社会保障等部门", "加强农业技能培训", "培育新型职业农民", ["加快培养农村创新创业带头人、农村电商人才、乡村手工业者和传统技艺人才、乡村建设工匠等"]⟩
theorem rule_94f4eb59eabd_47 (x : Record) :
    review check_94f4eb59eabd_47 x = .missing ↔ gap check_94f4eb59eabd_47 x :=
  missing_iff check_94f4eb59eabd_47 x
example : tests check_94f4eb59eabd_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第四十九条（节选）　教育部门应当加强乡村教师队伍建设，统筹配置城乡师资，促进优秀师资向乡村流动，提高教师专业化水平。
并列四项任务
-/
def check_94f4eb59eabd_49 : Rule := ⟨"教育部门", "加强乡村教师队伍建设", "统筹配置城乡师资", ["促进优秀师资向乡村流动", "提高教师专业化水平"]⟩
theorem rule_94f4eb59eabd_49 (x : Record) :
    review check_94f4eb59eabd_49 x = .missing ↔ gap check_94f4eb59eabd_49 x :=
  missing_iff check_94f4eb59eabd_49 x
example : tests check_94f4eb59eabd_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第五十二条（节选）　市、相关区人民政府应当完善财政引导、多元化投入共同扶持农村集体经济发展的机制，支持农村集体经济组织建设，保障农村集体经济组织运营和发展壮大。
并列三项任务
-/
def check_94f4eb59eabd_52 : Rule := ⟨"市、相关区人民政府", "完善财政引导、多元化投入共同扶持农村集体经济发展的机制", "支持农村集体经济组织建设", ["保障农村集体经济组织运营和发展壮大"]⟩
theorem rule_94f4eb59eabd_52 (x : Record) :
    review check_94f4eb59eabd_52 x = .missing ↔ gap check_94f4eb59eabd_52 x :=
  missing_iff check_94f4eb59eabd_52 x
example : tests check_94f4eb59eabd_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第五十四条（节选）　市、相关区人民政府应当加强农村集体经济发展平台建设，提升农村集体资金、土地、项目等资源要素的统筹能级。
并列两项任务
-/
def check_94f4eb59eabd_54 : Rule := ⟨"市、相关区人民政府", "加强农村集体经济发展平台建设", "提升农村集体资金、土地、项目等资源要素的统筹能级", []⟩
theorem rule_94f4eb59eabd_54 (x : Record) :
    review check_94f4eb59eabd_54 x = .missing ↔ gap check_94f4eb59eabd_54 x :=
  missing_iff check_94f4eb59eabd_54 x
example : tests check_94f4eb59eabd_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第六十条（节选）　市经济信息化部门应当推进市级投资促进平台建设，制定发布上海市产业地图，推进建设重点项目信息库和载体资源库，推动项目与产业地图精准匹配。
并列四项任务
-/
def check_9f983cac7d49_60 : Rule := ⟨"市经济信息化部门", "推进市级投资促进平台建设", "制定发布上海市产业地图", ["推进建设重点项目信息库和载体资源库", "推动项目与产业地图精准匹配"]⟩
theorem rule_9f983cac7d49_60 (x : Record) :
    review check_9f983cac7d49_60 x = .missing ↔ gap check_9f983cac7d49_60 x :=
  missing_iff check_9f983cac7d49_60 x
example : tests check_9f983cac7d49_60 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第十四条（节选）　本市会展行业组织应当加强对举办单位、场馆单位和会展服务单位的指导，鼓励其加入国际知名会展行业组织；
并列两项任务
-/
def check_56181f5cf451_14 : Rule := ⟨"本市会展行业组织", "加强对举办单位、场馆单位和会展服务单位的指导", "鼓励其加入国际知名会展行业组织", []⟩
theorem rule_56181f5cf451_14 (x : Record) :
    review check_56181f5cf451_14 x = .missing ↔ gap check_56181f5cf451_14 x :=
  missing_iff check_56181f5cf451_14 x
example : tests check_56181f5cf451_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第二十八条（节选）　市商务、标准化等部门应当完善会展业标准化体系，强化会展业标准实施与监督，提升会展业质量和水平。
并列三项任务
-/
def check_56181f5cf451_28 : Rule := ⟨"市商务、标准化等部门", "完善会展业标准化体系", "强化会展业标准实施与监督", ["提升会展业质量和水平"]⟩
theorem rule_56181f5cf451_28 (x : Record) :
    review check_56181f5cf451_28 x = .missing ↔ gap check_56181f5cf451_28 x :=
  missing_iff check_56181f5cf451_28 x
example : tests check_56181f5cf451_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第四十七条（节选）　物业服务企业应当采取有效措施，妥善保管在物业服务过程中获得的业主信息资料。
并列两项任务
-/
def check_8951bc663b8b_47 : Rule := ⟨"物业服务企业", "采取有效措施", "妥善保管在物业服务过程中获得的业主信息资料", []⟩
theorem rule_8951bc663b8b_47 (x : Record) :
    review check_8951bc663b8b_47 x = .missing ↔ gap check_8951bc663b8b_47 x :=
  missing_iff check_8951bc663b8b_47 x
example : tests check_8951bc663b8b_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第二十四条（节选）　住房租赁企业、房地产经纪机构应当加强对从业人员的管理，督促其诚信、规范从业。
并列两项任务
-/
def check_c9246deba8e8_24 : Rule := ⟨"住房租赁企业、房地产经纪机构", "加强对从业人员的管理", "督促其诚信、规范从业", []⟩
theorem rule_c9246deba8e8_24 (x : Record) :
    review check_c9246deba8e8_24 x = .missing ↔ gap check_c9246deba8e8_24 x :=
  missing_iff check_c9246deba8e8_24 x
example : tests check_c9246deba8e8_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第四十五条（节选）　房屋管理、公安、民政、城管执法等相关部门应当加强指导，提供支持和服务。
并列两项任务
-/
def check_c9246deba8e8_45 : Rule := ⟨"房屋管理、公安、民政、城管执法等相关部门", "加强指导", "提供支持和服务", []⟩
theorem rule_c9246deba8e8_45 (x : Record) :
    review check_c9246deba8e8_45 x = .missing ↔ gap check_c9246deba8e8_45 x :=
  missing_iff check_c9246deba8e8_45 x
example : tests check_c9246deba8e8_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第十一条（节选）　市、区人民政府应当制定本行政区域全民健身实施计划，完善和实施全民健身基本公共服务标准。
并列两项任务
-/
def check_5ebc768aea75_11 : Rule := ⟨"市、区人民政府", "制定本行政区域全民健身实施计划", "完善和实施全民健身基本公共服务标准", []⟩
theorem rule_5ebc768aea75_11 (x : Record) :
    review check_5ebc768aea75_11 x = .missing ↔ gap check_5ebc768aea75_11 x :=
  missing_iff check_5ebc768aea75_11 x
example : tests check_5ebc768aea75_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第二十一条（节选）　体育、教育部门应当建立体育后备人才贯通培养机制，完善特色体育项目布局，探索义务教育阶段优秀体育后备人才灵活学籍制度，加强体育后备人才的招收、引进和培养。
并列四项任务
-/
def check_5ebc768aea75_21 : Rule := ⟨"体育、教育部门", "建立体育后备人才贯通培养机制", "完善特色体育项目布局", ["探索义务教育阶段优秀体育后备人才灵活学籍制度", "加强体育后备人才的招收、引进和培养"]⟩
theorem rule_5ebc768aea75_21 (x : Record) :
    review check_5ebc768aea75_21 x = .missing ↔ gap check_5ebc768aea75_21 x :=
  missing_iff check_5ebc768aea75_21 x
example : tests check_5ebc768aea75_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第二十二条（节选）　教育部门应当支持体育运动学校面向相应行政区域选拔优秀体育后备人才，加强对体育后备人才文化教育的支持和保障。
并列两项任务
-/
def check_5ebc768aea75_22 : Rule := ⟨"教育部门", "支持体育运动学校面向相应行政区域选拔优秀体育后备人才", "加强对体育后备人才文化教育的支持和保障", []⟩
theorem rule_5ebc768aea75_22 (x : Record) :
    review check_5ebc768aea75_22 x = .missing ↔ gap check_5ebc768aea75_22 x :=
  missing_iff check_5ebc768aea75_22 x
example : tests check_5ebc768aea75_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第二十九条（节选）　体育部门应当指导单项体育协会建立健全面向社会的教练员、裁判员注册体系，建立执业档案，加强专业能力培训和考核。
并列三项任务
-/
def check_5ebc768aea75_29 : Rule := ⟨"体育部门", "指导单项体育协会建立健全面向社会的教练员、裁判员注册体系", "建立执业档案", ["加强专业能力培训和考核"]⟩
theorem rule_5ebc768aea75_29 (x : Record) :
    review check_5ebc768aea75_29 x = .missing ↔ gap check_5ebc768aea75_29 x :=
  missing_iff check_5ebc768aea75_29 x
example : tests check_5ebc768aea75_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第三十五条（节选）　市、区人民政府应当建立体育产业发展工作协调机制，优化产业结构和空间布局，完善体育产业体系，培育体育产业新业态，促进体育与健康、文化、旅游、养老、科技、农业等产业融合发展。
并列五项任务
-/
def check_5ebc768aea75_35 : Rule := ⟨"市、区人民政府", "建立体育产业发展工作协调机制", "优化产业结构和空间布局", ["完善体育产业体系", "培育体育产业新业态", "促进体育与健康、文化、旅游、养老、科技、农业等产业融合发展"]⟩
theorem rule_5ebc768aea75_35 (x : Record) :
    review check_5ebc768aea75_35 x = .missing ↔ gap check_5ebc768aea75_35 x :=
  missing_iff check_5ebc768aea75_35 x
example : tests check_5ebc768aea75_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第六十三条（节选）　体育健身相关行业协会应当加强行业自律，规范经营者和从业人员行为，推动经营模式转型升级，促进行业健康发展。
并列四项任务
-/
def check_5ebc768aea75_63 : Rule := ⟨"体育健身相关行业协会", "加强行业自律", "规范经营者和从业人员行为", ["推动经营模式转型升级", "促进行业健康发展"]⟩
theorem rule_5ebc768aea75_63 (x : Record) :
    review check_5ebc768aea75_63 x = .missing ↔ gap check_5ebc768aea75_63 x :=
  missing_iff check_5ebc768aea75_63 x
example : tests check_5ebc768aea75_63 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第六十四条（节选）　体育部门应当组织开展反兴奋剂宣传教育，加强对各类运动队反兴奋剂工作的指导，提高体育活动参加者和公众的反兴奋剂意识。
并列三项任务
-/
def check_5ebc768aea75_64 : Rule := ⟨"体育部门", "组织开展反兴奋剂宣传教育", "加强对各类运动队反兴奋剂工作的指导", ["提高体育活动参加者和公众的反兴奋剂意识"]⟩
theorem rule_5ebc768aea75_64 (x : Record) :
    review check_5ebc768aea75_64 x = .missing ↔ gap check_5ebc768aea75_64 x :=
  missing_iff check_5ebc768aea75_64 x
example : tests check_5ebc768aea75_64 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc304a233630
原文节选
第二十八条（节选）　本市有关部门应当加强对中小企业保护知识产权的指导和服务，依法保护中小企业的知识产权。
并列两项任务
-/
def check_475433db1909_28 : Rule := ⟨"本市有关部门", "加强对中小企业保护知识产权的指导和服务", "依法保护中小企业的知识产权", []⟩
theorem rule_475433db1909_28 (x : Record) :
    review check_475433db1909_28 x = .missing ↔ gap check_475433db1909_28 x :=
  missing_iff check_475433db1909_28 x
example : tests check_475433db1909_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市促进农业科技进步若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d2f1d14037
原文节选
第四条（节选）　乡镇人民政府应当采取措施，促进农业技术的推广和应用。
并列两项任务
-/
def check_1c694a87be53_4 : Rule := ⟨"乡镇人民政府", "采取措施", "促进农业技术的推广和应用", []⟩
theorem rule_1c694a87be53_4 (x : Record) :
    review check_1c694a87be53_4 x = .missing ↔ gap check_1c694a87be53_4 x :=
  missing_iff check_1c694a87be53_4 x
example : tests check_1c694a87be53_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市促进农业科技进步若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d2f1d14037
原文节选
第十三条（节选）　知识产权、农业农村、科技等部门应当完善农业领域知识产权公共服务体系，推动农业领域知识产权信息传播利用，提升知识产权公共服务的便利化和可及性。
并列三项任务
-/
def check_1c694a87be53_13 : Rule := ⟨"知识产权、农业农村、科技等部门", "完善农业领域知识产权公共服务体系", "推动农业领域知识产权信息传播利用", ["提升知识产权公共服务的便利化和可及性"]⟩
theorem rule_1c694a87be53_13 (x : Record) :
    review check_1c694a87be53_13 x = .missing ↔ gap check_1c694a87be53_13 x :=
  missing_iff check_1c694a87be53_13 x
example : tests check_1c694a87be53_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第九条（节选）　人民检察院应当依法履行法律监督职责，健全公益诉讼、检调对接等制度，完善参与化解矛盾纠纷工作机制。
并列三项任务
-/
def check_6fc2556db1f8_9 : Rule := ⟨"人民检察院", "依法履行法律监督职责", "健全公益诉讼、检调对接等制度", ["完善参与化解矛盾纠纷工作机制"]⟩
theorem rule_6fc2556db1f8_9 (x : Record) :
    review check_6fc2556db1f8_9 x = .missing ↔ gap check_6fc2556db1f8_9 x :=
  missing_iff check_6fc2556db1f8_9 x
example : tests check_6fc2556db1f8_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市促进家庭农场发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d78670c271a17
原文节选
第十五条（节选）　市、区商务、农业农村部门应当采取措施，推动家庭农场和电子商务平台经营者建立合作关系，拓宽农产品流通渠道。
并列三项任务
-/
def check_b4a32d80851a_15 : Rule := ⟨"市、区商务、农业农村部门", "采取措施", "推动家庭农场和电子商务平台经营者建立合作关系", ["拓宽农产品流通渠道"]⟩
theorem rule_b4a32d80851a_15 (x : Record) :
    review check_b4a32d80851a_15 x = .missing ↔ gap check_b4a32d80851a_15 x :=
  missing_iff check_b4a32d80851a_15 x
example : tests check_b4a32d80851a_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第十二条（节选）　市、区人民政府应当建立健全技术创新市场导向机制，引导企业围绕市场需求和长远发展进行科学研究与技术开发；
并列两项任务
-/
def check_b064a02fb8d5_12 : Rule := ⟨"市、区人民政府", "建立健全技术创新市场导向机制", "引导企业围绕市场需求和长远发展进行科学研究与技术开发", []⟩
theorem rule_b064a02fb8d5_12 (x : Record) :
    review check_b064a02fb8d5_12 x = .missing ↔ gap check_b064a02fb8d5_12 x :=
  missing_iff check_b064a02fb8d5_12 x
example : tests check_b064a02fb8d5_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第二十四条（节选）　相关行业协会应当提供信息、培训、咨询等服务，制定科技成果转化服务规范，建立科技成果转化专业服务机构的服务与信用评价机制，加强行业自律管理。
并列四项任务
-/
def check_b064a02fb8d5_24 : Rule := ⟨"相关行业协会", "提供信息、培训、咨询等服务", "制定科技成果转化服务规范", ["建立科技成果转化专业服务机构的服务与信用评价机制", "加强行业自律管理"]⟩
theorem rule_b064a02fb8d5_24 (x : Record) :
    review check_b064a02fb8d5_24 x = .missing ↔ gap check_b064a02fb8d5_24 x :=
  missing_iff check_b064a02fb8d5_24 x
example : tests check_b064a02fb8d5_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市促进邮轮经济发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb1674ef90919
原文节选
第九条（节选）　交通部门应当加强邮轮船票管理，推动完善相关管理制度。
并列两项任务
-/
def check_233745c2c5d5_9 : Rule := ⟨"交通部门", "加强邮轮船票管理", "推动完善相关管理制度", []⟩
theorem rule_233745c2c5d5_9 (x : Record) :
    review check_233745c2c5d5_9 x = .missing ↔ gap check_233745c2c5d5_9 x :=
  missing_iff check_233745c2c5d5_9 x
example : tests check_233745c2c5d5_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市促进邮轮经济发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb1674ef90919
原文节选
第十四条（节选）　商务、交通、市场监管、药品监管、生态环境等部门应当配合海关、海事、移民管理等部门，优化监管措施，提升邮轮靠港补给便利化水平，保障邮轮运营所需的食品、日常生活用品、药品、医疗器械、应急救援物资、船舶备件等物资供应。
并列四项任务
-/
def check_233745c2c5d5_14 : Rule := ⟨"商务、交通、市场监管、药品监管、生态环境等部门", "配合海关、海事、移民管理等部门", "优化监管措施", ["提升邮轮靠港补给便利化水平", "保障邮轮运营所需的食品、日常生活用品、药品、医疗器械、应急救援物资、船舶备件等物资供应"]⟩
theorem rule_233745c2c5d5_14 (x : Record) :
    review check_233745c2c5d5_14 x = .missing ↔ gap check_233745c2c5d5_14 x :=
  missing_iff check_233745c2c5d5_14 x
example : tests check_233745c2c5d5_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市促进邮轮经济发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb1674ef90919
原文节选
第二十一条（节选）　交通、商务、文化旅游、统计等部门应当开展邮轮统计调查分析，加强邮轮数据研究。
并列两项任务
-/
def check_233745c2c5d5_21 : Rule := ⟨"交通、商务、文化旅游、统计等部门", "开展邮轮统计调查分析", "加强邮轮数据研究", []⟩
theorem rule_233745c2c5d5_21 (x : Record) :
    review check_233745c2c5d5_21 x = .missing ↔ gap check_233745c2c5d5_21 x :=
  missing_iff check_233745c2c5d5_21 x
example : tests check_233745c2c5d5_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第二十九条（节选）　市疾控机构应当加强对区疾控机构的工作指导、业务培训和考核，建立上下联动的分工协作机制。
并列两项任务
-/
def check_ebc060a6c84f_29 : Rule := ⟨"市疾控机构", "加强对区疾控机构的工作指导、业务培训和考核", "建立上下联动的分工协作机制", []⟩
theorem rule_ebc060a6c84f_29 (x : Record) :
    review check_ebc060a6c84f_29 x = .missing ↔ gap check_ebc060a6c84f_29 x :=
  missing_iff check_ebc060a6c84f_29 x
example : tests check_ebc060a6c84f_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第六十三条（节选）　市中医药主管部门应当组织制定中医药救治方案，指导医疗卫生机构在预防、救治和康复中积极运用中医药技术方法。
并列两项任务
-/
def check_ebc060a6c84f_63 : Rule := ⟨"市中医药主管部门", "组织制定中医药救治方案", "指导医疗卫生机构在预防、救治和康复中积极运用中医药技术方法", []⟩
theorem rule_ebc060a6c84f_63 (x : Record) :
    review check_ebc060a6c84f_63 x = .missing ↔ gap check_ebc060a6c84f_63 x :=
  missing_iff check_ebc060a6c84f_63 x
example : tests check_ebc060a6c84f_63 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文节选
第七条（节选）　公共图书馆有关行业协会、学会等组织应当发挥指导、协调、服务等作用，加强行业自律，维护会员合法权益，开展学术研究、交流和培训，促进从业人员提升学术水平和专业能力。
并列五项任务
-/
def check_c502f98652d6_7 : Rule := ⟨"公共图书馆有关行业协会、学会等组织", "发挥指导、协调、服务等作用", "加强行业自律", ["维护会员合法权益", "开展学术研究、交流和培训", "促进从业人员提升学术水平和专业能力"]⟩
theorem rule_c502f98652d6_7 (x : Record) :
    review check_c502f98652d6_7 x = .missing ↔ gap check_c502f98652d6_7 x :=
  missing_iff check_c502f98652d6_7 x
example : tests check_c502f98652d6_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第三十六条（节选）　文化、体育部门以及工会、共青团、妇联、残联、科协等群团组织应当扶持和培育群众性文化团队发展，提高群众性文化活动质量。
并列两项任务
-/
def check_59b5edb871ff_36 : Rule := ⟨"文化、体育部门以及工会、共青团、妇联、残联、科协等群团组织", "扶持和培育群众性文化团队发展", "提高群众性文化活动质量", []⟩
theorem rule_59b5edb871ff_36 (x : Record) :
    review check_59b5edb871ff_36 x = .missing ↔ gap check_59b5edb871ff_36 x :=
  missing_iff check_59b5edb871ff_36 x
example : tests check_59b5edb871ff_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第五十九条（节选）　公共文化设施管理单位应当建立健全文化志愿服务机制，完善志愿者招募、培训、考核、激励等制度，公布文化志愿服务项目，并组织开展文化志愿服务活动。
并列四项任务
-/
def check_59b5edb871ff_59 : Rule := ⟨"公共文化设施管理单位", "建立健全文化志愿服务机制", "完善志愿者招募、培训、考核、激励等制度", ["公布文化志愿服务项目", "并组织开展文化志愿服务活动"]⟩
theorem rule_59b5edb871ff_59 (x : Record) :
    review check_59b5edb871ff_59 x = .missing ↔ gap check_59b5edb871ff_59 x :=
  missing_iff check_59b5edb871ff_59 x
example : tests check_59b5edb871ff_59 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第六十条（节选）　市发展改革、民政、财政等部门以及区人民政府应当加强资源统筹配置，完善相关制度，促进基本养老服务均衡发展、公平享受。
并列三项任务
-/
def check_47edc0560861_60 : Rule := ⟨"市发展改革、民政、财政等部门以及区人民政府", "加强资源统筹配置", "完善相关制度", ["促进基本养老服务均衡发展、公平享受"]⟩
theorem rule_47edc0560861_60 (x : Record) :
    review check_47edc0560861_60 x = .missing ↔ gap check_47edc0560861_60 x :=
  missing_iff check_47edc0560861_60 x
example : tests check_47edc0560861_60 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第七十四条（节选）　养老服务机构应当加强对养老服务从业人员的职业道德教育和职业技能培训，提高其职业道德素养和业务能力。
并列两项任务
-/
def check_47edc0560861_74 : Rule := ⟨"养老服务机构", "加强对养老服务从业人员的职业道德教育和职业技能培训", "提高其职业道德素养和业务能力", []⟩
theorem rule_47edc0560861_74 (x : Record) :
    review check_47edc0560861_74 x = .missing ↔ gap check_47edc0560861_74 x :=
  missing_iff check_47edc0560861_74 x
example : tests check_47edc0560861_74 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第九十三条（节选）　市人民政府应当制定养老服务监管责任清单，明确各相关职能部门的职责分工。
并列两项任务
-/
def check_47edc0560861_93 : Rule := ⟨"市人民政府", "制定养老服务监管责任清单", "明确各相关职能部门的职责分工", []⟩
theorem rule_47edc0560861_93 (x : Record) :
    review check_47edc0560861_93 x = .missing ↔ gap check_47edc0560861_93 x :=
  missing_iff check_47edc0560861_93 x
example : tests check_47edc0560861_93 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4fa5883415dc
原文节选
第十五条（节选）　区人大常委会应当明确办理要求，加强工作指导。
并列两项任务
-/
def check_6922a75821e5_15 : Rule := ⟨"区人大常委会", "明确办理要求", "加强工作指导", []⟩
theorem rule_6922a75821e5_15 (x : Record) :
    review check_6922a75821e5_15 x = .missing ↔ gap check_6922a75821e5_15 x :=
  missing_iff check_6922a75821e5_15 x
example : tests check_6922a75821e5_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第二十七条（节选）　市医疗保障、财政部门应当加强基本医疗保险基金预算执行监督，实施预算绩效评价。
并列两项任务
-/
def check_ce5b2d44e722_27 : Rule := ⟨"市医疗保障、财政部门", "加强基本医疗保险基金预算执行监督", "实施预算绩效评价", []⟩
theorem rule_ce5b2d44e722_27 (x : Record) :
    review check_ce5b2d44e722_27 x = .missing ↔ gap check_ce5b2d44e722_27 x :=
  missing_iff check_ce5b2d44e722_27 x
example : tests check_ce5b2d44e722_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第三十七条（节选）　卫生健康、医疗保障部门应当加强指导，督促定点医疗机构建立医疗质量和医疗成本管控机制。
并列两项任务
-/
def check_ce5b2d44e722_37 : Rule := ⟨"卫生健康、医疗保障部门", "加强指导", "督促定点医疗机构建立医疗质量和医疗成本管控机制", []⟩
theorem rule_ce5b2d44e722_37 (x : Record) :
    review check_ce5b2d44e722_37 x = .missing ↔ gap check_ce5b2d44e722_37 x :=
  missing_iff check_ce5b2d44e722_37 x
example : tests check_ce5b2d44e722_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc077452322c
原文节选
第十条（节选）　市、区人民政府有关部门应当加强对华侨的知识产权保护，依法维护华侨作为知识产权申请人和权利人的合法权益。
并列两项任务
-/
def check_16b1c498444e_10 : Rule := ⟨"市、区人民政府有关部门", "加强对华侨的知识产权保护", "依法维护华侨作为知识产权申请人和权利人的合法权益", []⟩
theorem rule_16b1c498444e_10 (x : Record) :
    review check_16b1c498444e_10 x = .missing ↔ gap check_16b1c498444e_10 x :=
  missing_iff check_16b1c498444e_10 x
example : tests check_16b1c498444e_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917
原文节选
第十六条（节选）　区人民政府应当组织开展历史文化名镇河湖水系系统治理，采取水岸联动、沟通水系、调活水体、修复生态等措施，加强跨界水体共保联治，提升河湖生态品质和功能。
并列四项任务
-/
def check_7bb476508a3b_16 : Rule := ⟨"区人民政府", "组织开展历史文化名镇河湖水系系统治理", "采取水岸联动、沟通水系、调活水体、修复生态等措施", ["加强跨界水体共保联治", "提升河湖生态品质和功能"]⟩
theorem rule_7bb476508a3b_16 (x : Record) :
    review check_7bb476508a3b_16 x = .missing ↔ gap check_7bb476508a3b_16 x :=
  missing_iff check_7bb476508a3b_16 x
example : tests check_7bb476508a3b_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917
原文节选
第二十三条（节选）　区人民政府应当组织力量，加强对讲解员、志愿者、导游的培训；
并列两项任务
-/
def check_7bb476508a3b_23 : Rule := ⟨"区人民政府", "组织力量", "加强对讲解员、志愿者、导游的培训", []⟩
theorem rule_7bb476508a3b_23 (x : Record) :
    review check_7bb476508a3b_23 x = .missing ↔ gap check_7bb476508a3b_23 x :=
  missing_iff check_7bb476508a3b_23 x
example : tests check_7bb476508a3b_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f99f6d00a19
原文节选
第五条（节选）　公民应当维护国家的安全、荣誉和利益，依法履行反间谍安全防范义务。
并列两项任务
-/
def check_13ae36e893e8_5 : Rule := ⟨"公民", "维护国家的安全、荣誉和利益", "依法履行反间谍安全防范义务", []⟩
theorem rule_13ae36e893e8_5 (x : Record) :
    review check_13ae36e893e8_5 x = .missing ↔ gap check_13ae36e893e8_5 x :=
  missing_iff check_13ae36e893e8_5 x
example : tests check_13ae36e893e8_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f99f6d00a19
原文节选
第二十条（节选）　国家安全机关应当加强爱国主义教育、国家安全教育，开展有关反间谍安全防范的普法教育、风险警示教育、防范常识教育，指导机关、人民团体、企业事业组织和其他社会组织开展反间谍安全防范宣传教育培训工作；
并列三项任务
-/
def check_13ae36e893e8_20 : Rule := ⟨"国家安全机关", "加强爱国主义教育、国家安全教育", "开展有关反间谍安全防范的普法教育、风险警示教育、防范常识教育", ["指导机关、人民团体、企业事业组织和其他社会组织开展反间谍安全防范宣传教育培训工作"]⟩
theorem rule_13ae36e893e8_20 (x : Record) :
    review check_13ae36e893e8_20 x = .missing ↔ gap check_13ae36e893e8_20 x :=
  missing_iff check_13ae36e893e8_20 x
example : tests check_13ae36e893e8_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第二十八条（节选）　工业企业应当推动产品绿色设计和生产，组织开展能源审计、能效对标达标、清洁生产等工作。
并列两项任务
-/
def check_0805a830aefd_28 : Rule := ⟨"工业企业", "推动产品绿色设计和生产", "组织开展能源审计、能效对标达标、清洁生产等工作", []⟩
theorem rule_0805a830aefd_28 (x : Record) :
    review check_0805a830aefd_28 x = .missing ↔ gap check_0805a830aefd_28 x :=
  missing_iff check_0805a830aefd_28 x
example : tests check_0805a830aefd_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第二十九条（节选）　市住房城乡建设管理、绿化市容、农业农村等部门应当组织制定建筑废弃物、湿垃圾、绿林废弃物等的再生利用标准，推动资源化再利用产品的技术研发和推广应用。
并列两项任务
-/
def check_0805a830aefd_29 : Rule := ⟨"市住房城乡建设管理、绿化市容、农业农村等部门", "组织制定建筑废弃物、湿垃圾、绿林废弃物等的再生利用标准", "推动资源化再利用产品的技术研发和推广应用", []⟩
theorem rule_0805a830aefd_29 (x : Record) :
    review check_0805a830aefd_29 x = .missing ↔ gap check_0805a830aefd_29 x :=
  missing_iff check_0805a830aefd_29 x
example : tests check_0805a830aefd_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第三十三条（节选）　市交通、经济信息化等部门应当制定和完善政策措施，推进汽车、轮船等交通运输工具的电气化、低碳化、智能化，鼓励和支持交通运输企业强化节能降碳运营管理、提升交通运输工具能效水平、应用绿色低碳燃料。
并列三项任务
-/
def check_0805a830aefd_33 : Rule := ⟨"市交通、经济信息化等部门", "制定和完善政策措施", "推进汽车、轮船等交通运输工具的电气化、低碳化、智能化", ["鼓励和支持交通运输企业强化节能降碳运营管理、提升交通运输工具能效水平、应用绿色低碳燃料"]⟩
theorem rule_0805a830aefd_33 (x : Record) :
    review check_0805a830aefd_33 x = .missing ↔ gap check_0805a830aefd_33 x :=
  missing_iff check_0805a830aefd_33 x
example : tests check_0805a830aefd_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第四十条（节选）　市、区人民政府应当采取措施优先发展公共交通，优化完善城市公交和轨道交通线网结构。
并列两项任务
-/
def check_0805a830aefd_40 : Rule := ⟨"市、区人民政府", "采取措施优先发展公共交通", "优化完善城市公交和轨道交通线网结构", []⟩
theorem rule_0805a830aefd_40 (x : Record) :
    review check_0805a830aefd_40 x = .missing ↔ gap check_0805a830aefd_40 x :=
  missing_iff check_0805a830aefd_40 x
example : tests check_0805a830aefd_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第四十一条（节选）　市商务等部门应当做好二手商品交易市场的业务指导，培育和拓展线上线下二手商品交易渠道，推动二手商品交易规范有序发展。
并列三项任务
-/
def check_0805a830aefd_41 : Rule := ⟨"市商务等部门", "做好二手商品交易市场的业务指导", "培育和拓展线上线下二手商品交易渠道", ["推动二手商品交易规范有序发展"]⟩
theorem rule_0805a830aefd_41 (x : Record) :
    review check_0805a830aefd_41 x = .missing ↔ gap check_0805a830aefd_41 x :=
  missing_iff check_0805a830aefd_41 x
example : tests check_0805a830aefd_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第五十三条（节选）　科技、发展改革、经济信息化、教育等部门应当加快培育绿色技术相关科技创新平台，加大对企业绿色技术创新活动的支持力度，推进先进适用技术规模化应用。
并列三项任务
-/
def check_0805a830aefd_53 : Rule := ⟨"科技、发展改革、经济信息化、教育等部门", "加快培育绿色技术相关科技创新平台", "加大对企业绿色技术创新活动的支持力度", ["推进先进适用技术规模化应用"]⟩
theorem rule_0805a830aefd_53 (x : Record) :
    review check_0805a830aefd_53 x = .missing ↔ gap check_0805a830aefd_53 x :=
  missing_iff check_0805a830aefd_53 x
example : tests check_0805a830aefd_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第六条（节选）　市、区人民政府应当加强对土壤污染防治工作的领导，建立健全土壤污染防治综合监管工作机制，组织、协调、督促有关部门依法履行土壤污染防治监督管理职责。
并列三项任务
-/
def check_8b94bdea824c_6 : Rule := ⟨"市、区人民政府", "加强对土壤污染防治工作的领导", "建立健全土壤污染防治综合监管工作机制", ["组织、协调、督促有关部门依法履行土壤污染防治监督管理职责"]⟩
theorem rule_8b94bdea824c_6 (x : Record) :
    review check_8b94bdea824c_6 x = .missing ↔ gap check_8b94bdea824c_6 x :=
  missing_iff check_8b94bdea824c_6 x
example : tests check_8b94bdea824c_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文节选
第十二条（节选）　地方金融组织应当建立方便快捷的争议处理机制，完善投诉处理程序，及时处理与金融消费者和投资者的争议。
并列三项任务
-/
def check_973b23b2ff80_12 : Rule := ⟨"地方金融组织", "建立方便快捷的争议处理机制", "完善投诉处理程序", ["及时处理与金融消费者和投资者的争议"]⟩
theorem rule_973b23b2ff80_12 (x : Record) :
    review check_973b23b2ff80_12 x = .missing ↔ gap check_973b23b2ff80_12 x :=
  missing_iff check_973b23b2ff80_12 x
example : tests check_973b23b2ff80_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第三十五条（节选）　市、区人民政府及其有关部门应当完善城市更新政策措施，深化制度创新，加大资源统筹力度，支持和保障城市更新。
并列四项任务
-/
def check_6b4826a0ef79_35 : Rule := ⟨"市、区人民政府及其有关部门", "完善城市更新政策措施", "深化制度创新", ["加大资源统筹力度", "支持和保障城市更新"]⟩
theorem rule_6b4826a0ef79_35 (x : Record) :
    review check_6b4826a0ef79_35 x = .missing ↔ gap check_6b4826a0ef79_35 x :=
  missing_iff check_6b4826a0ef79_35 x
example : tests check_6b4826a0ef79_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第十七条（节选）　市外商投资促进机构应当宣传上海投资环境，开展投资促进活动，接受外国投资者、外商投资企业的业务咨询，指导各区、自贸试验区、临港新片区、国家级和市级开发区、虹桥商务区等设立的投资促进机构开展外商投资促进工作。
并列四项任务
-/
def check_c9d2e14e3855_17 : Rule := ⟨"市外商投资促进机构", "宣传上海投资环境", "开展投资促进活动", ["接受外国投资者、外商投资企业的业务咨询", "指导各区、自贸试验区、临港新片区、国家级和市级开发区、虹桥商务区等设立的投资促进机构开展外商投资促进工作"]⟩
theorem rule_c9d2e14e3855_17 (x : Record) :
    review check_c9d2e14e3855_17 x = .missing ↔ gap check_c9d2e14e3855_17 x :=
  missing_iff check_c9d2e14e3855_17 x
example : tests check_c9d2e14e3855_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第三十条（节选）　保险机构应当强化事故技术预防服务，开展风险辨识评估、事故隐患排查、安全管理培训等事故预防工作，建立事故快速理赔及预赔付等机制。
并列三项任务
-/
def check_52431c4bad2c_30 : Rule := ⟨"保险机构", "强化事故技术预防服务", "开展风险辨识评估、事故隐患排查、安全管理培训等事故预防工作", ["建立事故快速理赔及预赔付等机制"]⟩
theorem rule_52431c4bad2c_30 (x : Record) :
    review check_52431c4bad2c_30 x = .missing ↔ gap check_52431c4bad2c_30 x :=
  missing_iff check_52431c4bad2c_30 x
example : tests check_52431c4bad2c_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第六十六条（节选）　负有安全生产监督管理职责的部门应当加强行政执法标准化建设，改善执法人员调查取证、个体防护等专业化执法装备，建立健全行政执法与刑事司法衔接制度、典型执法案例定期通报制度和执法评议考核制度。
并列三项任务
-/
def check_52431c4bad2c_66 : Rule := ⟨"负有安全生产监督管理职责的部门", "加强行政执法标准化建设", "改善执法人员调查取证、个体防护等专业化执法装备", ["建立健全行政执法与刑事司法衔接制度、典型执法案例定期通报制度和执法评议考核制度"]⟩
theorem rule_52431c4bad2c_66 (x : Record) :
    review check_52431c4bad2c_66 x = .missing ↔ gap check_52431c4bad2c_66 x :=
  missing_iff check_52431c4bad2c_66 x
example : tests check_52431c4bad2c_66 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第七十二条（节选）　市、区人民代表大会常务委员会应当充分发挥各级人大代表作用，组织人大代表围绕安全生产工作情况开展专题调研和视察等活动，督促有关方面落实本市安全生产的各项工作。
并列三项任务
-/
def check_52431c4bad2c_72 : Rule := ⟨"市、区人民代表大会常务委员会", "充分发挥各级人大代表作用", "组织人大代表围绕安全生产工作情况开展专题调研和视察等活动", ["督促有关方面落实本市安全生产的各项工作"]⟩
theorem rule_52431c4bad2c_72 (x : Record) :
    review check_52431c4bad2c_72 x = .missing ↔ gap check_52431c4bad2c_72 x :=
  missing_iff check_52431c4bad2c_72 x
example : tests check_52431c4bad2c_72 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第四十七条（节选）　市、区人民代表大会常务委员会应当采取多种方式同本级人民代表大会代表保持联系，建立健全常务委员会组成人员、各专门委员会和常务委员会办事机构、工作机构联系代表的工作机制，扩大代表对立法、监督等各项工作的参与，听取代表的建议、批评和意见。
并列四项任务
-/
def check_862463fa6200_47 : Rule := ⟨"市、区人民代表大会常务委员会", "采取多种方式同本级人民代表大会代表保持联系", "建立健全常务委员会组成人员、各专门委员会和常务委员会办事机构、工作机构联系代表的工作机制", ["扩大代表对立法、监督等各项工作的参与", "听取代表的建议、批评和意见"]⟩
theorem rule_862463fa6200_47 (x : Record) :
    review check_862463fa6200_47 x = .missing ↔ gap check_862463fa6200_47 x :=
  missing_iff check_862463fa6200_47 x
example : tests check_862463fa6200_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第五十一条（节选）　市、区人民代表大会常务委员会应当制定代表履职学习培训计划，组织代表参加履职学习培训和交流，提高代表履职能力。
并列三项任务
-/
def check_862463fa6200_51 : Rule := ⟨"市、区人民代表大会常务委员会", "制定代表履职学习培训计划", "组织代表参加履职学习培训和交流", ["提高代表履职能力"]⟩
theorem rule_862463fa6200_51 (x : Record) :
    review check_862463fa6200_51 x = .missing ↔ gap check_862463fa6200_51 x :=
  missing_iff check_862463fa6200_51 x
example : tests check_862463fa6200_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第三十一条（节选）　农业农村部门应当加强辅导员管理，定期开展辅导员专业知识和技能培训。
并列两项任务
-/
def check_e04cbaf9dbe2_31 : Rule := ⟨"农业农村部门", "加强辅导员管理", "定期开展辅导员专业知识和技能培训", []⟩
theorem rule_e04cbaf9dbe2_31 (x : Record) :
    review check_e04cbaf9dbe2_31 x = .missing ↔ gap check_e04cbaf9dbe2_31 x :=
  missing_iff check_e04cbaf9dbe2_31 x
example : tests check_e04cbaf9dbe2_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed29f12ceb
原文节选
第九条（节选）　教育行政部门和学校主管部门应当制定并组织实施教师培训规划，提高现有教师的思想政治、教学业务水平。
并列两项任务
-/
def check_338df1f281c2_9 : Rule := ⟨"教育行政部门和学校主管部门", "制定并组织实施教师培训规划", "提高现有教师的思想政治、教学业务水平", []⟩
theorem rule_338df1f281c2_9 (x : Record) :
    review check_338df1f281c2_9 x = .missing ↔ gap check_338df1f281c2_9 x :=
  missing_iff check_338df1f281c2_9 x
example : tests check_338df1f281c2_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742
原文节选
第二十一条（节选）　村民应当遵守法律、法规和国家的政策，遵守村民自治章程、村规民约，执行村民会议、村民代表会议的决定，履行村民应尽的义务。
并列四项任务
-/
def check_0fb7a48fcc14_21 : Rule := ⟨"村民", "遵守法律、法规和国家的政策", "遵守村民自治章程、村规民约", ["执行村民会议、村民代表会议的决定", "履行村民应尽的义务"]⟩
theorem rule_0fb7a48fcc14_21 (x : Record) :
    review check_0fb7a48fcc14_21 x = .missing ↔ gap check_0fb7a48fcc14_21 x :=
  missing_iff check_0fb7a48fcc14_21 x
example : tests check_0fb7a48fcc14_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742
原文节选
第四十条（节选）　市和区民政部门以及乡、镇人民政府应当加强对村民委员会成员、村务监督委员会成员、村民小组组长、村民代表的教育培训，提高其履职能力。
并列两项任务
-/
def check_0fb7a48fcc14_40 : Rule := ⟨"市和区民政部门以及乡、镇人民政府", "加强对村民委员会成员、村务监督委员会成员、村民小组组长、村民代表的教育培训", "提高其履职能力", []⟩
theorem rule_0fb7a48fcc14_40 (x : Record) :
    review check_0fb7a48fcc14_40 x = .missing ↔ gap check_0fb7a48fcc14_40 x :=
  missing_iff check_0fb7a48fcc14_40 x
example : tests check_0fb7a48fcc14_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第四十条（节选）　国家机关、社会团体、企业事业单位、民办非企业单位和其他组织应当采取措施，保障残疾人接受社会救助、参加社会保险和享受社会福利的权利。
并列两项任务
-/
def check_017a46b6a220_40 : Rule := ⟨"国家机关、社会团体、企业事业单位、民办非企业单位和其他组织", "采取措施", "保障残疾人接受社会救助、参加社会保险和享受社会福利的权利", []⟩
theorem rule_017a46b6a220_40 (x : Record) :
    review check_017a46b6a220_40 x = .missing ↔ gap check_017a46b6a220_40 x :=
  missing_iff check_017a46b6a220_40 x
example : tests check_017a46b6a220_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文节选
第七条（节选）　家政服务行业组织应当加强行业自律和诚信建设，发挥对本行业的指导、服务职能，配合有关部门开展行业监管，引导家政服务机构和家政服务人员提升服务质量，维护家政服务机构和家政服务人员的合法权益。
并列五项任务
-/
def check_473182527b7b_7 : Rule := ⟨"家政服务行业组织", "加强行业自律和诚信建设", "发挥对本行业的指导、服务职能", ["配合有关部门开展行业监管", "引导家政服务机构和家政服务人员提升服务质量", "维护家政服务机构和家政服务人员的合法权益"]⟩
theorem rule_473182527b7b_7 (x : Record) :
    review check_473182527b7b_7 x = .missing ↔ gap check_473182527b7b_7 x :=
  missing_iff check_473182527b7b_7 x
example : tests check_473182527b7b_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文节选
第十六条（节选）　市标准化行政主管部门和有关行政主管部门应当组织开展家政服务地方标准立项研究，制定家政服务地方标准，加强对家政服务地方标准的宣传和实施工作。
并列三项任务
-/
def check_473182527b7b_16 : Rule := ⟨"市标准化行政主管部门和有关行政主管部门", "组织开展家政服务地方标准立项研究", "制定家政服务地方标准", ["加强对家政服务地方标准的宣传和实施工作"]⟩
theorem rule_473182527b7b_16 (x : Record) :
    review check_473182527b7b_16 x = .missing ↔ gap check_473182527b7b_16 x :=
  missing_iff check_473182527b7b_16 x
example : tests check_473182527b7b_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51845cb04d59
原文节选
第五条（节选）　新闻出版、文艺创作、影视广播等宣传部门应当做好民族宣传工作，宣传民族法律、法规和政策。
并列两项任务
-/
def check_6ff44c957235_5 : Rule := ⟨"新闻出版、文艺创作、影视广播等宣传部门", "做好民族宣传工作", "宣传民族法律、法规和政策", []⟩
theorem rule_6ff44c957235_5 (x : Record) :
    review check_6ff44c957235_5 x = .missing ↔ gap check_6ff44c957235_5 x :=
  missing_iff check_6ff44c957235_5 x
example : tests check_6ff44c957235_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第八条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织应当协助政府及相关部门开展所联系群体的促进就业工作，提供相应的就业服务，依法维护劳动者的劳动权利。
并列三项任务
-/
def check_cec54cbf2876_8 : Rule := ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织", "协助政府及相关部门开展所联系群体的促进就业工作", "提供相应的就业服务", ["依法维护劳动者的劳动权利"]⟩
theorem rule_cec54cbf2876_8 (x : Record) :
    review check_cec54cbf2876_8 x = .missing ↔ gap check_cec54cbf2876_8 x :=
  missing_iff check_cec54cbf2876_8 x
example : tests check_cec54cbf2876_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第十二条（节选）　市、区人民政府应当加强投资、产业、区域、财税、金融、教育、人才等政策对就业的支持，强化与就业政策的协调联动，拓宽市场化社会化就业渠道，增加就业岗位，优化企业用工保障服务，提升就业质量。
并列六项任务
-/
def check_cec54cbf2876_12 : Rule := ⟨"市、区人民政府", "加强投资、产业、区域、财税、金融、教育、人才等政策对就业的支持", "强化与就业政策的协调联动", ["拓宽市场化社会化就业渠道", "增加就业岗位", "优化企业用工保障服务", "提升就业质量"]⟩
theorem rule_cec54cbf2876_12 (x : Record) :
    review check_cec54cbf2876_12 x = .missing ↔ gap check_cec54cbf2876_12 x :=
  missing_iff check_cec54cbf2876_12 x
example : tests check_cec54cbf2876_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第十九条（节选）　市人民政府有关部门应当优化居住证、户籍及安居政策，吸引更多专业人才、留学回国人员等海内外人才在本市就业创业。
并列两项任务
-/
def check_cec54cbf2876_19 : Rule := ⟨"市人民政府有关部门", "优化居住证、户籍及安居政策", "吸引更多专业人才、留学回国人员等海内外人才在本市就业创业", []⟩
theorem rule_cec54cbf2876_19 (x : Record) :
    review check_cec54cbf2876_19 x = .missing ↔ gap check_cec54cbf2876_19 x :=
  missing_iff check_cec54cbf2876_19 x
example : tests check_cec54cbf2876_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第二十三条（节选）　市、区人民政府及相关部门应当推动构建覆盖不同创业群体、不同创业阶段的创业培训体系，完善创业培训政策，开展有针对性的创业培训，提高劳动者的创业意识和创业能力。
并列四项任务
-/
def check_cec54cbf2876_23 : Rule := ⟨"市、区人民政府及相关部门", "推动构建覆盖不同创业群体、不同创业阶段的创业培训体系", "完善创业培训政策", ["开展有针对性的创业培训", "提高劳动者的创业意识和创业能力"]⟩
theorem rule_cec54cbf2876_23 (x : Record) :
    review check_cec54cbf2876_23 x = .missing ↔ gap check_cec54cbf2876_23 x :=
  missing_iff check_cec54cbf2876_23 x
example : tests check_cec54cbf2876_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第四十三条（节选）　市、区人民政府应当统筹就业补助资金、失业保险基金、地方教育附加专项资金等各类资金用于促进就业，提高资金使用效益，强化绩效目标管理。
并列三项任务
-/
def check_cec54cbf2876_43 : Rule := ⟨"市、区人民政府", "统筹就业补助资金、失业保险基金、地方教育附加专项资金等各类资金用于促进就业", "提高资金使用效益", ["强化绩效目标管理"]⟩
theorem rule_cec54cbf2876_43 (x : Record) :
    review check_cec54cbf2876_43 x = .missing ↔ gap check_cec54cbf2876_43 x :=
  missing_iff check_cec54cbf2876_43 x
example : tests check_cec54cbf2876_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第四十四条（节选）　市、区人民政府应当健全失业风险预警制度，加强失业风险评估，制定风险应对预案和储备政策；
并列三项任务
-/
def check_cec54cbf2876_44 : Rule := ⟨"市、区人民政府", "健全失业风险预警制度", "加强失业风险评估", ["制定风险应对预案和储备政策"]⟩
theorem rule_cec54cbf2876_44 (x : Record) :
    review check_cec54cbf2876_44 x = .missing ↔ gap check_cec54cbf2876_44 x :=
  missing_iff check_cec54cbf2876_44 x
example : tests check_cec54cbf2876_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第五十三条（节选）　人力资源社会保障部门及有关行业主管部门应当建立相应管理机制，指导、监督相关评价主体规范开展技能人才评价活动。
并列两项任务
-/
def check_cec54cbf2876_53 : Rule := ⟨"人力资源社会保障部门及有关行业主管部门", "建立相应管理机制", "指导、监督相关评价主体规范开展技能人才评价活动", []⟩
theorem rule_cec54cbf2876_53 (x : Record) :
    review check_cec54cbf2876_53 x = .missing ↔ gap check_cec54cbf2876_53 x :=
  missing_iff check_cec54cbf2876_53 x
example : tests check_cec54cbf2876_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第六十三条（节选）　退役军人、人力资源社会保障、教育、国有资产监管、公务员管理等部门应当制定、完善定向招录、优先招录、就业指导、创业服务和兜底帮扶等政策措施，促进退役军人就业创业，并做好相关权益保障。
并列三项任务
-/
def check_cec54cbf2876_63 : Rule := ⟨"退役军人、人力资源社会保障、教育、国有资产监管、公务员管理等部门", "制定、完善定向招录、优先招录、就业指导、创业服务和兜底帮扶等政策措施", "促进退役军人就业创业", ["并做好相关权益保障"]⟩
theorem rule_cec54cbf2876_63 (x : Record) :
    review check_cec54cbf2876_63 x = .missing ↔ gap check_cec54cbf2876_63 x :=
  missing_iff check_cec54cbf2876_63 x
example : tests check_cec54cbf2876_63 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第七十四条（节选）　人力资源社会保障、财政部门应当加强促进就业资金的监管，规范资金使用，保障资金安全，提高资金使用效益。
并列四项任务
-/
def check_cec54cbf2876_74 : Rule := ⟨"人力资源社会保障、财政部门", "加强促进就业资金的监管", "规范资金使用", ["保障资金安全", "提高资金使用效益"]⟩
theorem rule_cec54cbf2876_74 (x : Record) :
    review check_cec54cbf2876_74 x = .missing ↔ gap check_cec54cbf2876_74 x :=
  missing_iff check_cec54cbf2876_74 x
example : tests check_cec54cbf2876_74 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第七十五条（节选）　市、区人民代表大会常务委员会应当充分发挥各级人大代表作用，组织人大代表围绕促进就业工作情况开展专题调研和视察等活动，督促有关方面落实促进就业各项工作。
并列三项任务
-/
def check_cec54cbf2876_75 : Rule := ⟨"市、区人民代表大会常务委员会", "充分发挥各级人大代表作用", "组织人大代表围绕促进就业工作情况开展专题调研和视察等活动", ["督促有关方面落实促进就业各项工作"]⟩
theorem rule_cec54cbf2876_75 (x : Record) :
    review check_cec54cbf2876_75 x = .missing ↔ gap check_cec54cbf2876_75 x :=
  missing_iff check_cec54cbf2876_75 x
example : tests check_cec54cbf2876_75 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市居民委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e72237ae379b
原文节选
第二十七条（节选）　市和区人民政府应当建立居民委员会协助行政事项的准入管理机制，制定居民委员会依法协助行政事项清单；
并列两项任务
-/
def check_142b5a1330fc_27 : Rule := ⟨"市和区人民政府", "建立居民委员会协助行政事项的准入管理机制", "制定居民委员会依法协助行政事项清单", []⟩
theorem rule_142b5a1330fc_27 (x : Record) :
    review check_142b5a1330fc_27 x = .missing ↔ gap check_142b5a1330fc_27 x :=
  missing_iff check_142b5a1330fc_27 x
example : tests check_142b5a1330fc_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文节选
第十二条（节选）　市、区绿化市容部门应当编制市容环境卫生行业应对突发事件应急预案，建立健全突发事件应急处置机制，并组织演练。
并列三项任务
-/
def check_99d08ad3a950_12 : Rule := ⟨"市、区绿化市容部门", "编制市容环境卫生行业应对突发事件应急预案", "建立健全突发事件应急处置机制", ["并组织演练"]⟩
theorem rule_99d08ad3a950_12 (x : Record) :
    review check_99d08ad3a950_12 x = .missing ↔ gap check_99d08ad3a950_12 x :=
  missing_iff check_99d08ad3a950_12 x
example : tests check_99d08ad3a950_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文节选
第四十三条（节选）　市、区绿化市容部门应当加强环境卫生作业设施设备保障，推广使用新能源作业车辆，推动环境卫生作业服务单位提升作业服务的机械化、智能化水平。
并列三项任务
-/
def check_99d08ad3a950_43 : Rule := ⟨"市、区绿化市容部门", "加强环境卫生作业设施设备保障", "推广使用新能源作业车辆", ["推动环境卫生作业服务单位提升作业服务的机械化、智能化水平"]⟩
theorem rule_99d08ad3a950_43 (x : Record) :
    review check_99d08ad3a950_43 x = .missing ↔ gap check_99d08ad3a950_43 x :=
  missing_iff check_99d08ad3a950_43 x
example : tests check_99d08ad3a950_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第七条（节选）　建筑市场相关行业协会应当建立健全行业自律和交易活动的规章制度，引导行业健康发展，督促会员依法从事建筑市场活动；
并列三项任务
-/
def check_0520e5e1d2ae_7 : Rule := ⟨"建筑市场相关行业协会", "建立健全行业自律和交易活动的规章制度", "引导行业健康发展", ["督促会员依法从事建筑市场活动"]⟩
theorem rule_0520e5e1d2ae_7 (x : Record) :
    review check_0520e5e1d2ae_7 x = .missing ↔ gap check_0520e5e1d2ae_7 x :=
  missing_iff check_0520e5e1d2ae_7 x
example : tests check_0520e5e1d2ae_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第十三条（节选）　慈善行业组织应当建立健全行业规范，加强行业自律。
并列两项任务
-/
def check_c72788648042_13 : Rule := ⟨"慈善行业组织", "建立健全行业规范", "加强行业自律", []⟩
theorem rule_c72788648042_13 (x : Record) :
    review check_c72788648042_13 x = .missing ↔ gap check_c72788648042_13 x :=
  missing_iff check_c72788648042_13 x
example : tests check_c72788648042_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第七条（节选）　市、区水务部门应当加强源头减排、排水与污水处理、雨水和污水分流等相关知识的宣传，提高全社会科学、安全、规范排水和环境保护的意识。
并列两项任务
-/
def check_efc9d9465cf8_7 : Rule := ⟨"市、区水务部门", "加强源头减排、排水与污水处理、雨水和污水分流等相关知识的宣传", "提高全社会科学、安全、规范排水和环境保护的意识", []⟩
theorem rule_efc9d9465cf8_7 (x : Record) :
    review check_efc9d9465cf8_7 x = .missing ↔ gap check_efc9d9465cf8_7 x :=
  missing_iff check_efc9d9465cf8_7 x
example : tests check_efc9d9465cf8_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第三十六条（节选）　市、区水务部门应当推进城镇排水与污水处理信息化建设，加强城镇排水与污水处理设施运行情况的实时监测，建立和完善城镇排水与污水处理智能化运行调度平台，提升城镇排水与污水处理安全保障能力。
并列四项任务
-/
def check_efc9d9465cf8_36 : Rule := ⟨"市、区水务部门", "推进城镇排水与污水处理信息化建设", "加强城镇排水与污水处理设施运行情况的实时监测", ["建立和完善城镇排水与污水处理智能化运行调度平台", "提升城镇排水与污水处理安全保障能力"]⟩
theorem rule_efc9d9465cf8_36 (x : Record) :
    review check_efc9d9465cf8_36 x = .missing ↔ gap check_efc9d9465cf8_36 x :=
  missing_iff check_efc9d9465cf8_36 x
example : tests check_efc9d9465cf8_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市推进国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebce82a75598
原文节选
第二十六条（节选）　本市仲裁机构和境外仲裁业务机构应当建立健全内部监督机制，加强对仲裁员、仲裁秘书以及其他工作人员的监督管理。
并列两项任务
-/
def check_901fbde0c448_26 : Rule := ⟨"本市仲裁机构和境外仲裁业务机构", "建立健全内部监督机制", "加强对仲裁员、仲裁秘书以及其他工作人员的监督管理", []⟩
theorem rule_901fbde0c448_26 (x : Record) :
    review check_901fbde0c448_26 x = .missing ↔ gap check_901fbde0c448_26 x :=
  missing_iff check_901fbde0c448_26 x
example : tests check_901fbde0c448_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第四条（节选）　市、区人民政府及其相关部门应当采取措施，支持浦东新区、中国（上海）自由贸易试验区及临港新片区、虹桥国际中央商务区等功能承载区建设贸易投资创新高地。
并列两项任务
-/
def check_3fad0a1087d9_4 : Rule := ⟨"市、区人民政府及其相关部门", "采取措施", "支持浦东新区、中国（上海）自由贸易试验区及临港新片区、虹桥国际中央商务区等功能承载区建设贸易投资创新高地", []⟩
theorem rule_3fad0a1087d9_4 (x : Record) :
    review check_3fad0a1087d9_4 x = .missing ↔ gap check_3fad0a1087d9_4 x :=
  missing_iff check_3fad0a1087d9_4 x
example : tests check_3fad0a1087d9_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第十二条（节选）　市商务、财政等部门应当支持贸易主体扩大先进技术产品、重要装备和关键零部件等进口，鼓励优质消费品、能源资源产品、农产品等进口，推动进口商品结构优化。
并列三项任务
-/
def check_3fad0a1087d9_12 : Rule := ⟨"市商务、财政等部门", "支持贸易主体扩大先进技术产品、重要装备和关键零部件等进口", "鼓励优质消费品、能源资源产品、农产品等进口", ["推动进口商品结构优化"]⟩
theorem rule_3fad0a1087d9_12 (x : Record) :
    review check_3fad0a1087d9_12 x = .missing ↔ gap check_3fad0a1087d9_12 x :=
  missing_iff check_3fad0a1087d9_12 x
example : tests check_3fad0a1087d9_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第十七条（节选）　市商务、地方金融监管等部门应当支持发展期货现货联动、国内国外市场连接的大宗商品贸易，支持推动全国性大宗商品仓单注册登记中心运营，提升大宗商品场外衍生品交易平台功能，建立重要大宗商品价格指数，提升重要大宗商品价格影响力。
并列五项任务
-/
def check_3fad0a1087d9_17 : Rule := ⟨"市商务、地方金融监管等部门", "支持发展期货现货联动、国内国外市场连接的大宗商品贸易", "支持推动全国性大宗商品仓单注册登记中心运营", ["提升大宗商品场外衍生品交易平台功能", "建立重要大宗商品价格指数", "提升重要大宗商品价格影响力"]⟩
theorem rule_3fad0a1087d9_17 (x : Record) :
    review check_3fad0a1087d9_17 x = .missing ↔ gap check_3fad0a1087d9_17 x :=
  missing_iff check_3fad0a1087d9_17 x
example : tests check_3fad0a1087d9_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第二十一条（节选）　市商务、科技等部门应当加强中国（上海）国际技术进出口交易会、上海技术交易所国际交易中心等建设，推动技术贸易交流合作与发展。
并列两项任务
-/
def check_3fad0a1087d9_21 : Rule := ⟨"市商务、科技等部门", "加强中国（上海）国际技术进出口交易会、上海技术交易所国际交易中心等建设", "推动技术贸易交流合作与发展", []⟩
theorem rule_3fad0a1087d9_21 (x : Record) :
    review check_3fad0a1087d9_21 x = .missing ↔ gap check_3fad0a1087d9_21 x :=
  missing_iff check_3fad0a1087d9_21 x
example : tests check_3fad0a1087d9_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第二十五条（节选）　市商务、经济信息化等部门应当鼓励企业发展研发设计、检测维修、管理咨询、信息技术等领域服务外包，促进生产性服务业发展。
并列两项任务
-/
def check_3fad0a1087d9_25 : Rule := ⟨"市商务、经济信息化等部门", "鼓励企业发展研发设计、检测维修、管理咨询、信息技术等领域服务外包", "促进生产性服务业发展", []⟩
theorem rule_3fad0a1087d9_25 (x : Record) :
    review check_3fad0a1087d9_25 x = .missing ↔ gap check_3fad0a1087d9_25 x :=
  missing_iff check_3fad0a1087d9_25 x
example : tests check_3fad0a1087d9_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第三十一条（节选）　市网信、发展改革、经济信息化等部门应当实施数据安全管理认证制度，引导企业提升数据安全管理能力和水平。
并列两项任务
-/
def check_3fad0a1087d9_31 : Rule := ⟨"市网信、发展改革、经济信息化等部门", "实施数据安全管理认证制度", "引导企业提升数据安全管理能力和水平", []⟩
theorem rule_3fad0a1087d9_31 (x : Record) :
    review check_3fad0a1087d9_31 x = .missing ↔ gap check_3fad0a1087d9_31 x :=
  missing_iff check_3fad0a1087d9_31 x
example : tests check_3fad0a1087d9_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第四十二条（节选）　市口岸、海事等部门应当优化升级船舶进出长江口深水航道申报系统，提升集装箱船舶和邮轮进出港口效率。
并列两项任务
-/
def check_3fad0a1087d9_42 : Rule := ⟨"市口岸、海事等部门", "优化升级船舶进出长江口深水航道申报系统", "提升集装箱船舶和邮轮进出港口效率", []⟩
theorem rule_3fad0a1087d9_42 (x : Record) :
    review check_3fad0a1087d9_42 x = .missing ↔ gap check_3fad0a1087d9_42 x :=
  missing_iff check_3fad0a1087d9_42 x
example : tests check_3fad0a1087d9_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第五十九条（节选）　市司法行政等部门应当支持各类商事纠纷专业调解机构参照国际惯例，采取多种形式解决贸易纠纷。
并列两项任务
-/
def check_3fad0a1087d9_59 : Rule := ⟨"市司法行政等部门", "支持各类商事纠纷专业调解机构参照国际惯例", "采取多种形式解决贸易纠纷", []⟩
theorem rule_3fad0a1087d9_59 (x : Record) :
    review check_3fad0a1087d9_59 x = .missing ↔ gap check_3fad0a1087d9_59 x :=
  missing_iff check_3fad0a1087d9_59 x
example : tests check_3fad0a1087d9_59 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第三十五条（节选）　市发展改革、数据、地方金融等部门应当完善本市融资信用服务平台，深化公共数据的开放、共享和应用，支持金融机构提高普惠金融服务能力。
并列三项任务
-/
def check_7d11432b70f0_35 : Rule := ⟨"市发展改革、数据、地方金融等部门", "完善本市融资信用服务平台", "深化公共数据的开放、共享和应用", ["支持金融机构提高普惠金融服务能力"]⟩
theorem rule_7d11432b70f0_35 (x : Record) :
    review check_7d11432b70f0_35 x = .missing ↔ gap check_7d11432b70f0_35 x :=
  missing_iff check_7d11432b70f0_35 x
example : tests check_7d11432b70f0_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第五十一条（节选）　市地方金融部门应当配合中央金融管理部门在沪机构，支持相关行业组织、投资者保护机构、调解组织、仲裁机构等健全金融消费者投诉与争议处理机制，督促金融机构加强金融产品服务适当性管理，提升金融消费者金融素养和风险防范意识。
并列四项任务
-/
def check_7d11432b70f0_51 : Rule := ⟨"市地方金融部门", "配合中央金融管理部门在沪机构", "支持相关行业组织、投资者保护机构、调解组织、仲裁机构等健全金融消费者投诉与争议处理机制", ["督促金融机构加强金融产品服务适当性管理", "提升金融消费者金融素养和风险防范意识"]⟩
theorem rule_7d11432b70f0_51 (x : Record) :
    review check_7d11432b70f0_51 x = .missing ↔ gap check_7d11432b70f0_51 x :=
  missing_iff check_7d11432b70f0_51 x
example : tests check_7d11432b70f0_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第五条（节选）　市人民政府应当加强对本市推进科技创新中心建设工作的领导，设立科技创新中心建设推进机构，统筹协调科技创新中心建设的推进工作。
并列三项任务
-/
def check_4201e9beaee2_5 : Rule := ⟨"市人民政府", "加强对本市推进科技创新中心建设工作的领导", "设立科技创新中心建设推进机构", ["统筹协调科技创新中心建设的推进工作"]⟩
theorem rule_4201e9beaee2_5 (x : Record) :
    review check_4201e9beaee2_5 x = .missing ↔ gap check_4201e9beaee2_5 x :=
  missing_iff check_4201e9beaee2_5 x
example : tests check_4201e9beaee2_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第八条（节选）　市、区人民政府应当加强财政科技投入的统筹与联动管理，优化整合财政科技投入专项资金，提高资金使用效益。
并列三项任务
-/
def check_4201e9beaee2_8 : Rule := ⟨"市、区人民政府", "加强财政科技投入的统筹与联动管理", "优化整合财政科技投入专项资金", ["提高资金使用效益"]⟩
theorem rule_4201e9beaee2_8 (x : Record) :
    review check_4201e9beaee2_8 x = .missing ↔ gap check_4201e9beaee2_8 x :=
  missing_iff check_4201e9beaee2_8 x
example : tests check_4201e9beaee2_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第十二条（节选）　市、区人民政府及其有关部门应当建立健全国有企业的科技创新考核评价机制，加大对国有企业负责人科技创新考核的力度。
并列两项任务
-/
def check_4201e9beaee2_12 : Rule := ⟨"市、区人民政府及其有关部门", "建立健全国有企业的科技创新考核评价机制", "加大对国有企业负责人科技创新考核的力度", []⟩
theorem rule_4201e9beaee2_12 (x : Record) :
    review check_4201e9beaee2_12 x = .missing ↔ gap check_4201e9beaee2_12 x :=
  missing_iff check_4201e9beaee2_12 x
example : tests check_4201e9beaee2_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第二十四条（节选）　市、区人民政府有关部门应当建立符合平台运行特点的财政投入与考核评价机制，引导功能型平台协同各方资源，吸引社会力量共同投入。
并列三项任务
-/
def check_4201e9beaee2_24 : Rule := ⟨"市、区人民政府有关部门", "建立符合平台运行特点的财政投入与考核评价机制", "引导功能型平台协同各方资源", ["吸引社会力量共同投入"]⟩
theorem rule_4201e9beaee2_24 (x : Record) :
    review check_4201e9beaee2_24 x = .missing ↔ gap check_4201e9beaee2_24 x :=
  missing_iff check_4201e9beaee2_24 x
example : tests check_4201e9beaee2_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第三十条（节选）　科技创新中心建设推进机构应当协调推进张江综合性国家科学中心建设，创新管理机制，推动重大科技基础设施建设与多学科交叉前沿研究深度融合。
并列三项任务
-/
def check_4201e9beaee2_30 : Rule := ⟨"科技创新中心建设推进机构", "协调推进张江综合性国家科学中心建设", "创新管理机制", ["推动重大科技基础设施建设与多学科交叉前沿研究深度融合"]⟩
theorem rule_4201e9beaee2_30 (x : Record) :
    review check_4201e9beaee2_30 x = .missing ↔ gap check_4201e9beaee2_30 x :=
  missing_iff check_4201e9beaee2_30 x
example : tests check_4201e9beaee2_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第三十二条（节选）　各区人民政府应当创新政府管理，优化公共服务，推进重要承载区建设。
并列三项任务
-/
def check_4201e9beaee2_32 : Rule := ⟨"各区人民政府", "创新政府管理", "优化公共服务", ["推进重要承载区建设"]⟩
theorem rule_4201e9beaee2_32 (x : Record) :
    review check_4201e9beaee2_32 x = .missing ↔ gap check_4201e9beaee2_32 x :=
  missing_iff check_4201e9beaee2_32 x
example : tests check_4201e9beaee2_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第四十七条（节选）　市、区人民政府及其有关部门应当建立重点行业和领域的知识产权侵权行为快速查处机制，提高行政执法效率。
并列两项任务
-/
def check_4201e9beaee2_47 : Rule := ⟨"市、区人民政府及其有关部门", "建立重点行业和领域的知识产权侵权行为快速查处机制", "提高行政执法效率", []⟩
theorem rule_4201e9beaee2_47 (x : Record) :
    review check_4201e9beaee2_47 x = .missing ↔ gap check_4201e9beaee2_47 x :=
  missing_iff check_4201e9beaee2_47 x
example : tests check_4201e9beaee2_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第三十一条（节选）　市和区、县文物行政管理部门应当采取经费补助、人员培训、宣传推广等措施，促进社会力量举办的博物馆发展。
并列两项任务
-/
def check_016c7267f7f9_31 : Rule := ⟨"市和区、县文物行政管理部门", "采取经费补助、人员培训、宣传推广等措施", "促进社会力量举办的博物馆发展", []⟩
theorem rule_016c7267f7f9_31 (x : Record) :
    review check_016c7267f7f9_31 x = .missing ↔ gap check_016c7267f7f9_31 x :=
  missing_iff check_016c7267f7f9_31 x
example : tests check_016c7267f7f9_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第二十二条（节选）　旅游、交通、海事等行政管理部门应当加强水上旅游市场监管，引导水上旅游经营者提供优质服务。
并列两项任务
-/
def check_e522a675232f_22 : Rule := ⟨"旅游、交通、海事等行政管理部门", "加强水上旅游市场监管", "引导水上旅游经营者提供优质服务", []⟩
theorem rule_e522a675232f_22 (x : Record) :
    review check_e522a675232f_22 x = .missing ↔ gap check_e522a675232f_22 x :=
  missing_iff check_e522a675232f_22 x
example : tests check_e522a675232f_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第二十五条（节选）　发展改革、经济信息化、商务、市场监管、生态环境等部门应当制定并完善有利于促进绿色消费的政策措施，推动扩大绿色低碳产品供给和消费需求，推动全面减少过度包装，推进消费结构绿色低碳转型升级。
并列四项任务
-/
def check_041a6a6c507b_25 : Rule := ⟨"发展改革、经济信息化、商务、市场监管、生态环境等部门", "制定并完善有利于促进绿色消费的政策措施", "推动扩大绿色低碳产品供给和消费需求", ["推动全面减少过度包装", "推进消费结构绿色低碳转型升级"]⟩
theorem rule_041a6a6c507b_25 (x : Record) :
    review check_041a6a6c507b_25 x = .missing ↔ gap check_041a6a6c507b_25 x :=
  missing_iff check_041a6a6c507b_25 x
example : tests check_041a6a6c507b_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第二十八条（节选）　市、区人民政府及其有关部门应当采取措施，引导和鼓励社会资本参与固体废物分类回收体系建设，推动固体废物回收服务集约化、规范化、产业化经营。
并列三项任务
-/
def check_041a6a6c507b_28 : Rule := ⟨"市、区人民政府及其有关部门", "采取措施", "引导和鼓励社会资本参与固体废物分类回收体系建设", ["推动固体废物回收服务集约化、规范化、产业化经营"]⟩
theorem rule_041a6a6c507b_28 (x : Record) :
    review check_041a6a6c507b_28 x = .missing ↔ gap check_041a6a6c507b_28 x :=
  missing_iff check_041a6a6c507b_28 x
example : tests check_041a6a6c507b_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第六条（节选）　相关行业组织应当发挥行业自律作用，协助本行业开展无障碍环境建设相关工作。
并列两项任务
-/
def check_8ffd735b1987_6 : Rule := ⟨"相关行业组织", "发挥行业自律作用", "协助本行业开展无障碍环境建设相关工作", []⟩
theorem rule_8ffd735b1987_6 (x : Record) :
    review check_8ffd735b1987_6 x = .missing ↔ gap check_8ffd735b1987_6 x :=
  missing_iff check_8ffd735b1987_6 x
example : tests check_8ffd735b1987_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市服务办好中国国际进口博览会条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979ed34d6c9f
原文节选
第十五条（节选）　本市有关部门应当支持做好场馆信息化基础设施建设，完善进口博览会网络平台建设，提高信息化运营的质量和效率。
并列三项任务
-/
def check_ef47906d77e0_15 : Rule := ⟨"本市有关部门", "支持做好场馆信息化基础设施建设", "完善进口博览会网络平台建设", ["提高信息化运营的质量和效率"]⟩
theorem rule_ef47906d77e0_15 (x : Record) :
    review check_ef47906d77e0_15 x = .missing ↔ gap check_ef47906d77e0_15 x :=
  missing_iff check_ef47906d77e0_15 x
example : tests check_ef47906d77e0_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市服务办好中国国际进口博览会条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979ed34d6c9f
原文节选
第十六条（节选）　新闻出版、广播电视、文化旅游等部门和单位应当发挥各自优势，加强对进口博览会的宣传推广。
并列两项任务
-/
def check_ef47906d77e0_16 : Rule := ⟨"新闻出版、广播电视、文化旅游等部门和单位", "发挥各自优势", "加强对进口博览会的宣传推广", []⟩
theorem rule_ef47906d77e0_16 (x : Record) :
    review check_ef47906d77e0_16 x = .missing ↔ gap check_ef47906d77e0_16 x :=
  missing_iff check_ef47906d77e0_16 x
example : tests check_ef47906d77e0_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市服务办好中国国际进口博览会条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979ed34d6c9f
原文节选
第二十一条（节选）　市经济信息化、水务、住房城乡建设管理等部门应当指导电力、水务、燃气等运营单位会同承办单位，制定进口博览会供电、供水、供气方案，保障电力、水、燃气有效供应和设施安全可靠。
并列三项任务
-/
def check_ef47906d77e0_21 : Rule := ⟨"市经济信息化、水务、住房城乡建设管理等部门", "指导电力、水务、燃气等运营单位会同承办单位", "制定进口博览会供电、供水、供气方案", ["保障电力、水、燃气有效供应和设施安全可靠"]⟩
theorem rule_ef47906d77e0_21 (x : Record) :
    review check_ef47906d77e0_21 x = .missing ↔ gap check_ef47906d77e0_21 x :=
  missing_iff check_ef47906d77e0_21 x
example : tests check_ef47906d77e0_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市服务办好中国国际进口博览会条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979ed34d6c9f
原文节选
第二十六条（节选）　应急管理、公安、住房城乡建设管理、交通、市场监管、通信管理、消防救援、海事等部门和机构应当加强相关行业、领域的安全生产监督管理，做好进口博览会举办期间本市突发安全事故应急联动处置工作。
并列两项任务
-/
def check_ef47906d77e0_26 : Rule := ⟨"应急管理、公安、住房城乡建设管理、交通、市场监管、通信管理、消防救援、海事等部门和机构", "加强相关行业、领域的安全生产监督管理", "做好进口博览会举办期间本市突发安全事故应急联动处置工作", []⟩
theorem rule_ef47906d77e0_26 (x : Record) :
    review check_ef47906d77e0_26 x = .missing ↔ gap check_ef47906d77e0_26 x :=
  missing_iff check_ef47906d77e0_26 x
example : tests check_ef47906d77e0_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市服务办好中国国际进口博览会条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979ed34d6c9f
原文节选
第三十二条（节选）　市、区人民政府及有关部门应当发挥进口博览会投资促进平台作用，开展城市推介、投资对接等活动，推动投资促进活动与进口博览会协调联动。
并列三项任务
-/
def check_ef47906d77e0_32 : Rule := ⟨"市、区人民政府及有关部门", "发挥进口博览会投资促进平台作用", "开展城市推介、投资对接等活动", ["推动投资促进活动与进口博览会协调联动"]⟩
theorem rule_ef47906d77e0_32 (x : Record) :
    review check_ef47906d77e0_32 x = .missing ↔ gap check_ef47906d77e0_32 x :=
  missing_iff check_ef47906d77e0_32 x
example : tests check_ef47906d77e0_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第十条（节选）　市妇女儿童工作委员会应当定期组织开展未成年人健康、受教育等状况的统计、调查和分析，发布未成年人保护的有关信息。
并列两项任务
-/
def check_c997d5bb5253_10 : Rule := ⟨"市妇女儿童工作委员会", "定期组织开展未成年人健康、受教育等状况的统计、调查和分析", "发布未成年人保护的有关信息", []⟩
theorem rule_c997d5bb5253_10 (x : Record) :
    review check_c997d5bb5253_10 x = .missing ↔ gap check_c997d5bb5253_10 x :=
  missing_iff check_c997d5bb5253_10 x
example : tests check_c997d5bb5253_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第二十二条（节选）　学校应当配合民政、教育等有关部门建立留守未成年学生、困境未成年学生的信息档案，开展关爱帮扶工作。
并列两项任务
-/
def check_c997d5bb5253_22 : Rule := ⟨"学校", "配合民政、教育等有关部门建立留守未成年学生、困境未成年学生的信息档案", "开展关爱帮扶工作", []⟩
theorem rule_c997d5bb5253_22 (x : Record) :
    review check_c997d5bb5253_22 x = .missing ↔ gap check_c997d5bb5253_22 x :=
  missing_iff check_c997d5bb5253_22 x
example : tests check_c997d5bb5253_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第六十一条（节选）　教育部门和其他有关部门应当保障特殊教育学校（班）、幼儿园的办学、办园条件，指导学校、幼儿园加强无障碍环境建设，鼓励和支持社会力量举办特殊教育学校（班）、幼儿园。
并列三项任务
-/
def check_c997d5bb5253_61 : Rule := ⟨"教育部门和其他有关部门", "保障特殊教育学校（班）、幼儿园的办学、办园条件", "指导学校、幼儿园加强无障碍环境建设", ["鼓励和支持社会力量举办特殊教育学校（班）、幼儿园"]⟩
theorem rule_c997d5bb5253_61 (x : Record) :
    review check_c997d5bb5253_61 x = .missing ↔ gap check_c997d5bb5253_61 x :=
  missing_iff check_c997d5bb5253_61 x
example : tests check_c997d5bb5253_61 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第六十八条（节选）　公安机关、人民检察院、人民法院和司法行政部门应当依法履行职责，保障未成年人合法权益。
并列两项任务
-/
def check_c997d5bb5253_68 : Rule := ⟨"公安机关、人民检察院、人民法院和司法行政部门", "依法履行职责", "保障未成年人合法权益", []⟩
theorem rule_c997d5bb5253_68 (x : Record) :
    review check_c997d5bb5253_68 x = .missing ↔ gap check_c997d5bb5253_68 x :=
  missing_iff check_c997d5bb5253_68 x
example : tests check_c997d5bb5253_68 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181868d64220186978bf7310490
原文节选
第十四条（节选）　市财政、机关事务管理部门应当建立本级公物仓统一管理制度，明确公物仓资产的入仓标准、流程规范、财务核算和绩效评价机制，健全共享共用资产目录，加强对公物仓使用管理的指导监督。
并列四项任务
-/
def check_374ee63cd649_14 : Rule := ⟨"市财政、机关事务管理部门", "建立本级公物仓统一管理制度", "明确公物仓资产的入仓标准、流程规范、财务核算和绩效评价机制", ["健全共享共用资产目录", "加强对公物仓使用管理的指导监督"]⟩
theorem rule_374ee63cd649_14 (x : Record) :
    review check_374ee63cd649_14 x = .missing ↔ gap check_374ee63cd649_14 x :=
  missing_iff check_374ee63cd649_14 x
example : tests check_374ee63cd649_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市标准化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
原文节选
第十六条（节选）　市标准化行政主管部门和有关行政管理部门应当采取措施，推动将地方标准上升为国家标准、国际标准；
并列两项任务
-/
def check_d4b3f4024383_16 : Rule := ⟨"市标准化行政主管部门和有关行政管理部门", "采取措施", "推动将地方标准上升为国家标准、国际标准", []⟩
theorem rule_d4b3f4024383_16 (x : Record) :
    review check_d4b3f4024383_16 x = .missing ↔ gap check_d4b3f4024383_16 x :=
  missing_iff check_d4b3f4024383_16 x
example : tests check_d4b3f4024383_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第三十八条（节选）　市、区档案主管部门应当定期组织档案馆以及其他档案保管单位开展红色档案调查工作，组织有关专家开展红色档案认定，指导建立红色档案专题目录和数据库。
并列三项任务
-/
def check_d5645e67f5b6_38 : Rule := ⟨"市、区档案主管部门", "定期组织档案馆以及其他档案保管单位开展红色档案调查工作", "组织有关专家开展红色档案认定", ["指导建立红色档案专题目录和数据库"]⟩
theorem rule_d5645e67f5b6_38 (x : Record) :
    review check_d5645e67f5b6_38 x = .missing ↔ gap check_d5645e67f5b6_38 x :=
  missing_iff check_d5645e67f5b6_38 x
example : tests check_d5645e67f5b6_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第四十三条（节选）　档案馆以及机关、团体、企业事业单位和其他组织应当加强档案信息化建设，建立本单位档案、文秘、信息技术、安全保密等部门工作协同机制，健全档案信息化管理制度，完善档案信息化基础设施和条件。
并列四项任务
-/
def check_d5645e67f5b6_43 : Rule := ⟨"档案馆以及机关、团体、企业事业单位和其他组织", "加强档案信息化建设", "建立本单位档案、文秘、信息技术、安全保密等部门工作协同机制", ["健全档案信息化管理制度", "完善档案信息化基础设施和条件"]⟩
theorem rule_d5645e67f5b6_43 (x : Record) :
    review check_d5645e67f5b6_43 x = .missing ↔ gap check_d5645e67f5b6_43 x :=
  missing_iff check_d5645e67f5b6_43 x
example : tests check_d5645e67f5b6_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第十九条（节选）　市交通港口行政管理部门应当建立机场净空保护的协调制度，协调相关区、县人民政府和市有关行政管理部门采取措施，保障飞行安全。
并列三项任务
-/
def check_a263785f8cf4_19 : Rule := ⟨"市交通港口行政管理部门", "建立机场净空保护的协调制度", "协调相关区、县人民政府和市有关行政管理部门采取措施", ["保障飞行安全"]⟩
theorem rule_a263785f8cf4_19 (x : Record) :
    review check_a263785f8cf4_19 x = .missing ↔ gap check_a263785f8cf4_19 x :=
  missing_iff check_a263785f8cf4_19 x
example : tests check_a263785f8cf4_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第四十二条（节选）　机场管理机构与公共航空运输企业及其他驻场单位应当签订书面协议，明确各方在生产运营、机场管理过程中以及发生航班延误等情况时的权利和义务。
并列两项任务
-/
def check_a263785f8cf4_42 : Rule := ⟨"机场管理机构与公共航空运输企业及其他驻场单位", "签订书面协议", "明确各方在生产运营、机场管理过程中以及发生航班延误等情况时的权利和义务", []⟩
theorem rule_a263785f8cf4_42 (x : Record) :
    review check_a263785f8cf4_42 x = .missing ↔ gap check_a263785f8cf4_42 x :=
  missing_iff check_a263785f8cf4_42 x
example : tests check_a263785f8cf4_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第四十四条（节选）　电力、供水、燃气、通信等相关部门应当采取措施，保障机场运营活动的正常进行。
并列两项任务
-/
def check_a263785f8cf4_44 : Rule := ⟨"电力、供水、燃气、通信等相关部门", "采取措施", "保障机场运营活动的正常进行", []⟩
theorem rule_a263785f8cf4_44 (x : Record) :
    review check_a263785f8cf4_44 x = .missing ↔ gap check_a263785f8cf4_44 x :=
  missing_iff check_a263785f8cf4_44 x
example : tests check_a263785f8cf4_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第二十五条（节选）　市、区人民政府应当健全政府性融资担保体系，推动政府性融资担保业务增量扩面，支持政府性融资担保机构合理厘定担保费率，优化代偿流程，提高业务办理效率，完善政府性融资担保业务尽职免责机制。
并列六项任务
-/
def check_c452535b2b0c_25 : Rule := ⟨"市、区人民政府", "健全政府性融资担保体系", "推动政府性融资担保业务增量扩面", ["支持政府性融资担保机构合理厘定担保费率", "优化代偿流程", "提高业务办理效率", "完善政府性融资担保业务尽职免责机制"]⟩
theorem rule_c452535b2b0c_25 (x : Record) :
    review check_c452535b2b0c_25 x = .missing ↔ gap check_c452535b2b0c_25 x :=
  missing_iff check_c452535b2b0c_25 x
example : tests check_c452535b2b0c_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第六十一条（节选）　市、区人民政府应当统筹推进高新技术产业开发区、经济技术开发区、综合保税区以及各类工业园区、科技园区等载体建设，推动产业链上下游民营经济组织集聚。
并列两项任务
-/
def check_c452535b2b0c_61 : Rule := ⟨"市、区人民政府", "统筹推进高新技术产业开发区、经济技术开发区、综合保税区以及各类工业园区、科技园区等载体建设", "推动产业链上下游民营经济组织集聚", []⟩
theorem rule_c452535b2b0c_61 (x : Record) :
    review check_c452535b2b0c_61 x = .missing ↔ gap check_c452535b2b0c_61 x :=
  missing_iff check_c452535b2b0c_61 x
example : tests check_c452535b2b0c_61 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
