import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《河南省专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192acdd9e576c8f
原文节选
第九条（节选）　省、设区的市人民政府专利管理部门应当提升专利信息公共服务能力，公布专利保护状况与专利数据，建立专利信息服务平台，鼓励和支持企业、高等院校、科研机构、新型研发机构等创新主体建立各类专业专利信息数据库，促进专利信息的共享、开发和利用。
并列五项任务
-/
def check_7c9c807c1a6a_9 : Rule := ⟨"省、设区的市人民政府专利管理部门", "提升专利信息公共服务能力", "公布专利保护状况与专利数据", ["建立专利信息服务平台", "鼓励和支持企业、高等院校、科研机构、新型研发机构等创新主体建立各类专业专利信息数据库", "促进专利信息的共享、开发和利用"]⟩
theorem rule_7c9c807c1a6a_9 (x : Record) :
    review check_7c9c807c1a6a_9 x = .missing ↔ gap check_7c9c807c1a6a_9 x :=
  missing_iff check_7c9c807c1a6a_9 x
example : tests check_7c9c807c1a6a_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192acdd9e576c8f
原文节选
第二十八条（节选）　人民检察院应当依法履行法律监督职能，加强专利民事、刑事、行政案件法律监督。
并列两项任务
-/
def check_7c9c807c1a6a_28 : Rule := ⟨"人民检察院", "依法履行法律监督职能", "加强专利民事、刑事、行政案件法律监督", []⟩
theorem rule_7c9c807c1a6a_28 (x : Record) :
    review check_7c9c807c1a6a_28 x = .missing ↔ gap check_7c9c807c1a6a_28 x :=
  missing_iff check_7c9c807c1a6a_28 x
example : tests check_7c9c807c1a6a_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第四十一条（节选）　省、市人民政府应当统筹安排专项资金，支持中原农谷建设。
并列两项任务
-/
def check_1fe9cc259ca2_41 : Rule := ⟨"省、市人民政府", "统筹安排专项资金", "支持中原农谷建设", []⟩
theorem rule_1fe9cc259ca2_41 (x : Record) :
    review check_1fe9cc259ca2_41 x = .missing ↔ gap check_1fe9cc259ca2_41 x :=
  missing_iff check_1fe9cc259ca2_41 x
example : tests check_1fe9cc259ca2_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第十一条（节选）　县（市、区）人民政府应当编制县域村庄分类和布局规划，指导乡镇人民政府编制实用性村庄规划。
并列两项任务
-/
def check_5f8b6588fa94_11 : Rule := ⟨"县（市、区）人民政府", "编制县域村庄分类和布局规划", "指导乡镇人民政府编制实用性村庄规划", []⟩
theorem rule_5f8b6588fa94_11 (x : Record) :
    review check_5f8b6588fa94_11 x = .missing ↔ gap check_5f8b6588fa94_11 x :=
  missing_iff check_5f8b6588fa94_11 x
example : tests check_5f8b6588fa94_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第四十六条（节选）　县（市、区）、乡镇人民政府应当加强农村基层群众性自治组织建设，完善民主选举、民主协商、民主决策、民主管理、民主监督制度，发挥村规民约和公序良俗在乡村治理中的作用，引导村民有序参与村务管理和乡村建设。
并列四项任务
-/
def check_5f8b6588fa94_46 : Rule := ⟨"县（市、区）、乡镇人民政府", "加强农村基层群众性自治组织建设", "完善民主选举、民主协商、民主决策、民主管理、民主监督制度", ["发挥村规民约和公序良俗在乡村治理中的作用", "引导村民有序参与村务管理和乡村建设"]⟩
theorem rule_5f8b6588fa94_46 (x : Record) :
    review check_5f8b6588fa94_46 x = .missing ↔ gap check_5f8b6588fa94_46 x :=
  missing_iff check_5f8b6588fa94_46 x
example : tests check_5f8b6588fa94_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省事业单位改革发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594772bbd2adb
原文节选
第二十条（节选）　县级以上机构编制部门应当开展事业单位机构编制申请事项评估，定期开展机构编制执行情况评估、机构编制使用效益评估。
并列两项任务
-/
def check_c5bf98457382_20 : Rule := ⟨"县级以上机构编制部门", "开展事业单位机构编制申请事项评估", "定期开展机构编制执行情况评估、机构编制使用效益评估", []⟩
theorem rule_c5bf98457382_20 (x : Record) :
    review check_c5bf98457382_20 x = .missing ↔ gap check_c5bf98457382_20 x :=
  missing_iff check_c5bf98457382_20 x
example : tests check_c5bf98457382_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第七十四条（节选）　人民法院应当完善破产案件繁简分流机制，提高破产案件办理效率，健全破产成本支付管理制度，规范和降低破产费用支出；
并列四项任务
-/
def check_691b26ad3739_74 : Rule := ⟨"人民法院", "完善破产案件繁简分流机制", "提高破产案件办理效率", ["健全破产成本支付管理制度", "规范和降低破产费用支出"]⟩
theorem rule_691b26ad3739_74 (x : Record) :
    review check_691b26ad3739_74 x = .missing ↔ gap check_691b26ad3739_74 x :=
  missing_iff check_691b26ad3739_74 x
example : tests check_691b26ad3739_74 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文节选
第十五条（节选）　国家机关、企业事业单位和其他社会组织应当开展全民健身宣传和全民健身活动，普及体育健身知识，推广科学健身项目和方法。
并列三项任务
-/
def check_4568346432a9_15 : Rule := ⟨"国家机关、企业事业单位和其他社会组织", "开展全民健身宣传和全民健身活动", "普及体育健身知识", ["推广科学健身项目和方法"]⟩
theorem rule_4568346432a9_15 (x : Record) :
    review check_4568346432a9_15 x = .missing ↔ gap check_4568346432a9_15 x :=
  missing_iff check_4568346432a9_15 x
example : tests check_4568346432a9_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文节选
第十六条（节选）　体育、人力资源和社会保障行政部门应当建立健全社会体育指导人员管理制度，加强社会体育指导人员的队伍建设。
并列两项任务
-/
def check_4568346432a9_16 : Rule := ⟨"体育、人力资源和社会保障行政部门", "建立健全社会体育指导人员管理制度", "加强社会体育指导人员的队伍建设", []⟩
theorem rule_4568346432a9_16 (x : Record) :
    review check_4568346432a9_16 x = .missing ↔ gap check_4568346432a9_16 x :=
  missing_iff check_4568346432a9_16 x
example : tests check_4568346432a9_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第四十二条（节选）　省辖市、县（市、区）人民政府应当安排技术改造、科技发展等专项资金，重点支持重大高新技术产业发展项目，扶持创业投资企业的设立与发展。
并列三项任务
-/
def check_5e5278600723_42 : Rule := ⟨"省辖市、县（市、区）人民政府", "安排技术改造、科技发展等专项资金", "重点支持重大高新技术产业发展项目", ["扶持创业投资企业的设立与发展"]⟩
theorem rule_5e5278600723_42 (x : Record) :
    review check_5e5278600723_42 x = .missing ↔ gap check_5e5278600723_42 x :=
  missing_iff check_5e5278600723_42 x
example : tests check_5e5278600723_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第二十三条（节选）　县级人民政府应当加快已建成住宅小区公共服务设施的适老化无障碍改造，推进老旧小区的坡道、楼梯扶手、电梯等与老年人日常生活密切相关的生活服务设施的改造。
并列两项任务
-/
def check_6c7ad6bbc85f_23 : Rule := ⟨"县级人民政府", "加快已建成住宅小区公共服务设施的适老化无障碍改造", "推进老旧小区的坡道、楼梯扶手、电梯等与老年人日常生活密切相关的生活服务设施的改造", []⟩
theorem rule_6c7ad6bbc85f_23 (x : Record) :
    review check_6c7ad6bbc85f_23 x = .missing ↔ gap check_6c7ad6bbc85f_23 x :=
  missing_iff check_6c7ad6bbc85f_23 x
example : tests check_6c7ad6bbc85f_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第四十四条（节选）　乡镇特困人员供养机构应当提升服务功能，发展成为开放型、护理型、区域性养老服务中心。
并列两项任务
-/
def check_6c7ad6bbc85f_44 : Rule := ⟨"乡镇特困人员供养机构", "提升服务功能", "发展成为开放型、护理型、区域性养老服务中心", []⟩
theorem rule_6c7ad6bbc85f_44 (x : Record) :
    review check_6c7ad6bbc85f_44 x = .missing ↔ gap check_6c7ad6bbc85f_44 x :=
  missing_iff check_6c7ad6bbc85f_44 x
example : tests check_6c7ad6bbc85f_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第五十九条（节选）　港口经营人、港口理货业务经营人、水路运输经营者应当依法制定应急预案，配备应急物资、定期开展应急培训和演练。
并列两项任务
-/
def check_35f68b6191dd_59 : Rule := ⟨"港口经营人、港口理货业务经营人、水路运输经营者", "依法制定应急预案", "配备应急物资、定期开展应急培训和演练", []⟩
theorem rule_35f68b6191dd_59 (x : Record) :
    review check_35f68b6191dd_59 x = .missing ↔ gap check_35f68b6191dd_59 x :=
  missing_iff check_35f68b6191dd_59 x
example : tests check_35f68b6191dd_59 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第三十三条（节选）　县级以上人民政府农业农村、市场监管及其他有关部门和单位应当指导和帮助农民专业合作社开展商标注册、质量认证和品牌建设，发展绿色食品、有机农产品、名特优新和地理标志等优质农产品生产。
并列两项任务
-/
def check_7d6005b5c16f_33 : Rule := ⟨"县级以上人民政府农业农村、市场监管及其他有关部门和单位", "指导和帮助农民专业合作社开展商标注册、质量认证和品牌建设", "发展绿色食品、有机农产品、名特优新和地理标志等优质农产品生产", []⟩
theorem rule_7d6005b5c16f_33 (x : Record) :
    review check_7d6005b5c16f_33 x = .missing ↔ gap check_7d6005b5c16f_33 x :=
  missing_iff check_7d6005b5c16f_33 x
example : tests check_7d6005b5c16f_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第三十四条（节选）　县级以上人民政府商务、教育、农业农村、供销等部门和单位应当采取措施，帮助具备条件的农民专业合作社与连锁超市、食品加工企业、餐饮服务企业、电商平台、学校以及其他大型企业、事业单位搭建农商对接、产销衔接平台，拓展农产品流通渠道。
并列三项任务
-/
def check_7d6005b5c16f_34 : Rule := ⟨"县级以上人民政府商务、教育、农业农村、供销等部门和单位", "采取措施", "帮助具备条件的农民专业合作社与连锁超市、食品加工企业、餐饮服务企业、电商平台、学校以及其他大型企业、事业单位搭建农商对接、产销衔接平台", ["拓展农产品流通渠道"]⟩
theorem rule_7d6005b5c16f_34 (x : Record) :
    review check_7d6005b5c16f_34 x = .missing ↔ gap check_7d6005b5c16f_34 x :=
  missing_iff check_7d6005b5c16f_34 x
example : tests check_7d6005b5c16f_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185944e390b29ce
原文节选
第三十九条（节选）　省、设区的市人民政府应当加大科技创业投资，引导基金投入，完善阶段参股、奖励补贴和风险补偿等政策，鼓励社会资本开展创业投资。
并列四项任务
-/
def check_10eb2a81027e_39 : Rule := ⟨"省、设区的市人民政府", "加大科技创业投资", "引导基金投入", ["完善阶段参股、奖励补贴和风险补偿等政策", "鼓励社会资本开展创业投资"]⟩
theorem rule_10eb2a81027e_39 (x : Record) :
    review check_10eb2a81027e_39 x = .missing ↔ gap check_10eb2a81027e_39 x :=
  missing_iff check_10eb2a81027e_39 x
example : tests check_10eb2a81027e_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省医学科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919324c1be1af2
原文节选
第四十四条（节选）　省人民政府应当支持省医学科学院与国内外先进医疗、科研机构合作，建立专业交流合作机制，引进先进医学理念和技术手段；
并列三项任务
-/
def check_724feb0f9d73_44 : Rule := ⟨"省人民政府", "支持省医学科学院与国内外先进医疗、科研机构合作", "建立专业交流合作机制", ["引进先进医学理念和技术手段"]⟩
theorem rule_724feb0f9d73_44 (x : Record) :
    review check_724feb0f9d73_44 x = .missing ↔ gap check_724feb0f9d73_44 x :=
  missing_iff check_724feb0f9d73_44 x
example : tests check_724feb0f9d73_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文节选
第三十一条（节选）　省人民政府应当推进南水北调后续工程高质量发展，加快调蓄工程建设，巩固提升供水保障能力。
并列三项任务
-/
def check_8c4887704ab6_31 : Rule := ⟨"省人民政府", "推进南水北调后续工程高质量发展", "加快调蓄工程建设", ["巩固提升供水保障能力"]⟩
theorem rule_8c4887704ab6_31 (x : Record) :
    review check_8c4887704ab6_31 x = .missing ↔ gap check_8c4887704ab6_31 x :=
  missing_iff check_8c4887704ab6_31 x
example : tests check_8c4887704ab6_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文节选
第四十一条（节选）　县级以上人民政府应当加强矿产资源开发的管理，推进矿山生态环境治理修复；
并列两项任务
-/
def check_8c4887704ab6_41 : Rule := ⟨"县级以上人民政府", "加强矿产资源开发的管理", "推进矿山生态环境治理修复", []⟩
theorem rule_8c4887704ab6_41 (x : Record) :
    review check_8c4887704ab6_41 x = .missing ↔ gap check_8c4887704ab6_41 x :=
  missing_iff check_8c4887704ab6_41 x
example : tests check_8c4887704ab6_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文节选
第五十七条（节选）　南阳市人民政府应当加强执法队伍和执法能力建设，推动南水北调饮用水水源保护综合行政执法。
并列两项任务
-/
def check_8c4887704ab6_57 : Rule := ⟨"南阳市人民政府", "加强执法队伍和执法能力建设", "推动南水北调饮用水水源保护综合行政执法", []⟩
theorem rule_8c4887704ab6_57 (x : Record) :
    review check_8c4887704ab6_57 x = .missing ↔ gap check_8c4887704ab6_57 x :=
  missing_iff check_8c4887704ab6_57 x
example : tests check_8c4887704ab6_57 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文节选
第三十二条（节选）　人大常委会应当加强备案审查工作机构和队伍建设，配备专业人员，保障专项工作经费。
并列三项任务
-/
def check_d76a9909748f_32 : Rule := ⟨"人大常委会", "加强备案审查工作机构和队伍建设", "配备专业人员", ["保障专项工作经费"]⟩
theorem rule_d76a9909748f_32 (x : Record) :
    review check_d76a9909748f_32 x = .missing ↔ gap check_d76a9909748f_32 x :=
  missing_iff check_d76a9909748f_32 x
example : tests check_d76a9909748f_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文节选
第三十三条（节选）　人大常委会应当加强规范性文件备案审查数智化建设，推进大数据、人工智能、云计算等新技术的运用，建立健全备案审查信息平台运行机制，提高备案审查工作信息化水平。
并列四项任务
-/
def check_d76a9909748f_33 : Rule := ⟨"人大常委会", "加强规范性文件备案审查数智化建设", "推进大数据、人工智能、云计算等新技术的运用", ["建立健全备案审查信息平台运行机制", "提高备案审查工作信息化水平"]⟩
theorem rule_d76a9909748f_33 (x : Record) :
    review check_d76a9909748f_33 x = .missing ↔ gap check_d76a9909748f_33 x :=
  missing_iff check_d76a9909748f_33 x
example : tests check_d76a9909748f_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第十七条（节选）　设区的市、县（市）、区人民政府应当开展固体废物污染环境防治区域合作，建立协调配合机制，加强信息共享和执法联动。
并列三项任务
-/
def check_044d9136fc0b_17 : Rule := ⟨"设区的市、县（市）、区人民政府", "开展固体废物污染环境防治区域合作", "建立协调配合机制", ["加强信息共享和执法联动"]⟩
theorem rule_044d9136fc0b_17 (x : Record) :
    review check_044d9136fc0b_17 x = .missing ↔ gap check_044d9136fc0b_17 x :=
  missing_iff check_044d9136fc0b_17 x
example : tests check_044d9136fc0b_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第二十五条（节选）　地方铁路运输企业必须加强对铁路的管理和保护，定期检查、维修铁路运输设施，保障铁路运输设施状态完好，保障旅客和货物运输安全。
并列四项任务
-/
def check_0a94fb1f6351_25 : Rule := ⟨"地方铁路运输企业", "加强对铁路的管理和保护", "定期检查、维修铁路运输设施", ["保障铁路运输设施状态完好", "保障旅客和货物运输安全"]⟩
theorem rule_0a94fb1f6351_25 (x : Record) :
    review check_0a94fb1f6351_25 x = .missing ↔ gap check_0a94fb1f6351_25 x :=
  missing_iff check_0a94fb1f6351_25 x
example : tests check_0a94fb1f6351_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第五十九条（节选）　有关设区的市、县（市）人民政府及其自然资源、农业农村等主管部门应当加强组织协调、业务指导、执法监督，建立健全行政处罚协调配合机制，完善评议、考核制度。
并列三项任务
-/
def check_c587b7d92cc5_59 : Rule := ⟨"有关设区的市、县（市）人民政府及其自然资源、农业农村等主管部门", "加强组织协调、业务指导、执法监督", "建立健全行政处罚协调配合机制", ["完善评议、考核制度"]⟩
theorem rule_c587b7d92cc5_59 (x : Record) :
    review check_c587b7d92cc5_59 x = .missing ↔ gap check_c587b7d92cc5_59 x :=
  missing_iff check_c587b7d92cc5_59 x
example : tests check_c587b7d92cc5_59 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844efa30456
原文节选
第二十三条（节选）　各级人民政府和有关部门应当加快教师住房建设，增加教职工住房建设投入；
并列两项任务
-/
def check_4b1068a9293d_23 : Rule := ⟨"各级人民政府和有关部门", "加快教师住房建设", "增加教职工住房建设投入", []⟩
theorem rule_4b1068a9293d_23 (x : Record) :
    review check_4b1068a9293d_23 x = .missing ↔ gap check_4b1068a9293d_23 x :=
  missing_iff check_4b1068a9293d_23 x
example : tests check_4b1068a9293d_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第二十八条（节选）　县级以上人民政府应当加强水土流失重点预防区和重点治理区的水土保持工作，开展小流域综合治理、坡耕地改梯田、淤地坝等水土保持重点工程建设；
并列两项任务
-/
def check_2b68b592b27e_28 : Rule := ⟨"县级以上人民政府", "加强水土流失重点预防区和重点治理区的水土保持工作", "开展小流域综合治理、坡耕地改梯田、淤地坝等水土保持重点工程建设", []⟩
theorem rule_2b68b592b27e_28 (x : Record) :
    review check_2b68b592b27e_28 x = .missing ↔ gap check_2b68b592b27e_28 x :=
  missing_iff check_2b68b592b27e_28 x
example : tests check_2b68b592b27e_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第七十二条（节选）　黄河流域县级以上人民政府应当优化资金、土地、能耗等要素配置，推动产业结构、能源结构、运输结构等优化调整，组织推广应用工业节水节能、清洁生产、资源综合利用等先进适用的技术装备，完善绿色制造体系。
并列四项任务
-/
def check_4cc19201a494_72 : Rule := ⟨"黄河流域县级以上人民政府", "优化资金、土地、能耗等要素配置", "推动产业结构、能源结构、运输结构等优化调整", ["组织推广应用工业节水节能、清洁生产、资源综合利用等先进适用的技术装备", "完善绿色制造体系"]⟩
theorem rule_4cc19201a494_72 (x : Record) :
    review check_4cc19201a494_72 x = .missing ↔ gap check_4cc19201a494_72 x :=
  missing_iff check_4cc19201a494_72 x
example : tests check_4cc19201a494_72 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第三十五条（节选）　各级人民政府应当采取调派、聘任、轮换等办法，组织教师、医生、科技人员到民族乡（镇）工作；
并列两项任务
-/
def check_07f843d22685_35 : Rule := ⟨"各级人民政府", "采取调派、聘任、轮换等办法", "组织教师、医生、科技人员到民族乡（镇）工作", []⟩
theorem rule_07f843d22685_35 (x : Record) :
    review check_07f843d22685_35 x = .missing ↔ gap check_07f843d22685_35 x :=
  missing_iff check_07f843d22685_35 x
example : tests check_07f843d22685_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e73e90eb0
原文节选
第二十二条（节选）　街道、社区、乡（镇）公共就业服务机构应当设立服务窗口，免费提供公共就业服务。
并列两项任务
-/
def check_c4e74e50d9c5_22 : Rule := ⟨"街道、社区、乡（镇）公共就业服务机构", "设立服务窗口", "免费提供公共就业服务", []⟩
theorem rule_c4e74e50d9c5_22 (x : Record) :
    review check_c4e74e50d9c5_22 x = .missing ↔ gap check_c4e74e50d9c5_22 x :=
  missing_iff check_c4e74e50d9c5_22 x
example : tests check_c4e74e50d9c5_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第八条（节选）　住房和城乡建设主管部门以及有关部门应当推动行政审批服务提质增效，优化审批流程，推广智能预审、自动核验等新技术应用，提供高效便利办事服务。
并列四项任务
-/
def check_7e283fb819b8_8 : Rule := ⟨"住房和城乡建设主管部门以及有关部门", "推动行政审批服务提质增效", "优化审批流程", ["推广智能预审、自动核验等新技术应用", "提供高效便利办事服务"]⟩
theorem rule_7e283fb819b8_8 (x : Record) :
    review check_7e283fb819b8_8 x = .missing ↔ gap check_7e283fb819b8_8 x :=
  missing_iff check_7e283fb819b8_8 x
example : tests check_7e283fb819b8_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第四十条（节选）　勘察、设计、施工单位应当建立健全质量保证体系，实行质量目标管理，落实质量终身责任制。
并列三项任务
-/
def check_7e283fb819b8_40 : Rule := ⟨"勘察、设计、施工单位", "建立健全质量保证体系", "实行质量目标管理", ["落实质量终身责任制"]⟩
theorem rule_7e283fb819b8_40 (x : Record) :
    review check_7e283fb819b8_40 x = .missing ↔ gap check_7e283fb819b8_40 x :=
  missing_iff check_7e283fb819b8_40 x
example : tests check_7e283fb819b8_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第三十条（节选）　县级以上人民政府应当建立健全开发区存量用地盘活机制，加大闲置低效用地盘活挖潜力度，支持通过协议置换、费用奖惩等措施推动低效用地腾退出清，促进低效用地再开发；
并列四项任务
-/
def check_1674a4dea68b_30 : Rule := ⟨"县级以上人民政府", "建立健全开发区存量用地盘活机制", "加大闲置低效用地盘活挖潜力度", ["支持通过协议置换、费用奖惩等措施推动低效用地腾退出清", "促进低效用地再开发"]⟩
theorem rule_1674a4dea68b_30 (x : Record) :
    review check_1674a4dea68b_30 x = .missing ↔ gap check_1674a4dea68b_30 x :=
  missing_iff check_1674a4dea68b_30 x
example : tests check_1674a4dea68b_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第七条（节选）　省人民政府及有关部门应当推动数字经济开放合作，加强与有关国家和地区在数字基础设施建设、电子商务、数字贸易等领域的合作交流；
并列两项任务
-/
def check_377cd21f679c_7 : Rule := ⟨"省人民政府及有关部门", "推动数字经济开放合作", "加强与有关国家和地区在数字基础设施建设、电子商务、数字贸易等领域的合作交流", []⟩
theorem rule_377cd21f679c_7 (x : Record) :
    review check_377cd21f679c_7 x = .missing ↔ gap check_377cd21f679c_7 x :=
  missing_iff check_377cd21f679c_7 x
example : tests check_377cd21f679c_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第二十八条（节选）　省人民政府及发展改革、科技、工业和信息化等有关部门应当统筹新型显示和智能终端产业发展，支持设立研发创新平台，强化基金和科研支撑能力，提升新型显示和智能终端产业发展水平。
并列四项任务
-/
def check_377cd21f679c_28 : Rule := ⟨"省人民政府及发展改革、科技、工业和信息化等有关部门", "统筹新型显示和智能终端产业发展", "支持设立研发创新平台", ["强化基金和科研支撑能力", "提升新型显示和智能终端产业发展水平"]⟩
theorem rule_377cd21f679c_28 (x : Record) :
    review check_377cd21f679c_28 x = .missing ↔ gap check_377cd21f679c_28 x :=
  missing_iff check_377cd21f679c_28 x
example : tests check_377cd21f679c_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第二十九条（节选）　省人民政府及工业和信息化、发展改革、通信管理等有关部门应当统筹物联网产业发展，完善智能传感器、射频卡、嵌入式芯片、传感网络设备等物联网产业链，构建自主可控的信息感知、网络传输、平台建设、应用示范生态体系。
并列三项任务
-/
def check_377cd21f679c_29 : Rule := ⟨"省人民政府及工业和信息化、发展改革、通信管理等有关部门", "统筹物联网产业发展", "完善智能传感器、射频卡、嵌入式芯片、传感网络设备等物联网产业链", ["构建自主可控的信息感知、网络传输、平台建设、应用示范生态体系"]⟩
theorem rule_377cd21f679c_29 (x : Record) :
    review check_377cd21f679c_29 x = .missing ↔ gap check_377cd21f679c_29 x :=
  missing_iff check_377cd21f679c_29 x
example : tests check_377cd21f679c_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第三十条（节选）　省人民政府及工业和信息化、发展改革、科技等有关部门应当统筹软件产业发展，支持高水平软件产业园区建设，培育具有自主知识产权的网络安全、工业基础、地理信息等软件产业，推进软件产品迭代、适配测试和产业化应用，构建自主可控、共建共享的软件产业生态。
并列五项任务
-/
def check_377cd21f679c_30 : Rule := ⟨"省人民政府及工业和信息化、发展改革、科技等有关部门", "统筹软件产业发展", "支持高水平软件产业园区建设", ["培育具有自主知识产权的网络安全、工业基础、地理信息等软件产业", "推进软件产品迭代、适配测试和产业化应用", "构建自主可控、共建共享的软件产业生态"]⟩
theorem rule_377cd21f679c_30 (x : Record) :
    review check_377cd21f679c_30 x = .missing ↔ gap check_377cd21f679c_30 x :=
  missing_iff check_377cd21f679c_30 x
example : tests check_377cd21f679c_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第三十一条（节选）　公安交通管理部门应当加强交通管理和交通安全宣传，依法查处交通违法行为，制止交通不文明行为，引导文明出行；
并列四项任务
-/
def check_ac54bbdeaf28_31 : Rule := ⟨"公安交通管理部门", "加强交通管理和交通安全宣传", "依法查处交通违法行为", ["制止交通不文明行为", "引导文明出行"]⟩
theorem rule_ac54bbdeaf28_31 (x : Record) :
    review check_ac54bbdeaf28_31 x = .missing ↔ gap check_ac54bbdeaf28_31 x :=
  missing_iff check_ac54bbdeaf28_31 x
example : tests check_ac54bbdeaf28_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第三十七条（节选）　县级以上人民政府、精神文明建设指导委员会及其办事机构应当组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等群众性精神文明创建活动，推动文明行为促进工作，提升城乡文明程度。
并列三项任务
-/
def check_ac54bbdeaf28_37 : Rule := ⟨"县级以上人民政府、精神文明建设指导委员会及其办事机构", "组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等群众性精神文明创建活动", "推动文明行为促进工作", ["提升城乡文明程度"]⟩
theorem rule_ac54bbdeaf28_37 (x : Record) :
    review check_ac54bbdeaf28_37 x = .missing ↔ gap check_ac54bbdeaf28_37 x :=
  missing_iff check_ac54bbdeaf28_37 x
example : tests check_ac54bbdeaf28_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第十八条（节选）　县级以上人民政府应当加强旅游公共服务体系建设，完善旅游基础设施，提升公共服务功能；
并列三项任务
-/
def check_3a12a0ee0679_18 : Rule := ⟨"县级以上人民政府", "加强旅游公共服务体系建设", "完善旅游基础设施", ["提升公共服务功能"]⟩
theorem rule_3a12a0ee0679_18 (x : Record) :
    review check_3a12a0ee0679_18 x = .missing ↔ gap check_3a12a0ee0679_18 x :=
  missing_iff check_3a12a0ee0679_18 x
example : tests check_3a12a0ee0679_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第四十八条（节选）　县（市、区）、乡（镇）人民政府应当统筹利用涉农惠农资金，加强乡村文化和旅游公共服务及基础设施建设，完善道路、水电、停车、网络、厕所、指示标识和垃圾、污水处理等配套设施，提升乡村旅游发展保障能力。
并列四项任务
-/
def check_3a12a0ee0679_48 : Rule := ⟨"县（市、区）、乡（镇）人民政府", "统筹利用涉农惠农资金", "加强乡村文化和旅游公共服务及基础设施建设", ["完善道路、水电、停车、网络、厕所、指示标识和垃圾、污水处理等配套设施", "提升乡村旅游发展保障能力"]⟩
theorem rule_3a12a0ee0679_48 (x : Record) :
    review check_3a12a0ee0679_48 x = .missing ↔ gap check_3a12a0ee0679_48 x :=
  missing_iff check_3a12a0ee0679_48 x
example : tests check_3a12a0ee0679_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第五条（节选）　机关、团体、企业事业单位和其他组织应当加强档案工作，提供必要条件，保障档案工作依法开展。
并列三项任务
-/
def check_072672fd3846_5 : Rule := ⟨"机关、团体、企业事业单位和其他组织", "加强档案工作", "提供必要条件", ["保障档案工作依法开展"]⟩
theorem rule_072672fd3846_5 (x : Record) :
    review check_072672fd3846_5 x = .missing ↔ gap check_072672fd3846_5 x :=
  missing_iff check_072672fd3846_5 x
example : tests check_072672fd3846_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第三十条（节选）　档案服务企业行业组织应当加强行业自律和信用体系建设，促进档案服务公平竞争和规范有序发展。
并列两项任务
-/
def check_072672fd3846_30 : Rule := ⟨"档案服务企业行业组织", "加强行业自律和信用体系建设", "促进档案服务公平竞争和规范有序发展", []⟩
theorem rule_072672fd3846_30 (x : Record) :
    review check_072672fd3846_30 x = .missing ↔ gap check_072672fd3846_30 x :=
  missing_iff check_072672fd3846_30 x
example : tests check_072672fd3846_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第四十二条（节选）　县级以上档案主管部门应当鼓励和支持档案馆和机关、团体、企业事业单位以及其他组织，开展跨区域联合征集红色档案活动；
并列两项任务
-/
def check_072672fd3846_42 : Rule := ⟨"县级以上档案主管部门", "鼓励和支持档案馆和机关、团体、企业事业单位以及其他组织", "开展跨区域联合征集红色档案活动", []⟩
theorem rule_072672fd3846_42 (x : Record) :
    review check_072672fd3846_42 x = .missing ↔ gap check_072672fd3846_42 x :=
  missing_iff check_072672fd3846_42 x
example : tests check_072672fd3846_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第五十条（节选）　档案馆和机关、团体、企业事业单位以及其他组织应当加强档案信息化建设，建立本单位档案管理、信息技术、安全保密等部门协同工作机制，健全档案信息化管理制度，完善档案信息化基础设施，保障档案信息安全。
并列五项任务
-/
def check_072672fd3846_50 : Rule := ⟨"档案馆和机关、团体、企业事业单位以及其他组织", "加强档案信息化建设", "建立本单位档案管理、信息技术、安全保密等部门协同工作机制", ["健全档案信息化管理制度", "完善档案信息化基础设施", "保障档案信息安全"]⟩
theorem rule_072672fd3846_50 (x : Record) :
    review check_072672fd3846_50 x = .missing ↔ gap check_072672fd3846_50 x :=
  missing_iff check_072672fd3846_50 x
example : tests check_072672fd3846_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第六条（节选）　有关行业协会应当建立健全行业自律机制，加强行业自律，引导本行业经营者规范经营；
并列三项任务
-/
def check_c45a9b0f604d_6 : Rule := ⟨"有关行业协会", "建立健全行业自律机制", "加强行业自律", ["引导本行业经营者规范经营"]⟩
theorem rule_c45a9b0f604d_6 (x : Record) :
    review check_c45a9b0f604d_6 x = .missing ↔ gap check_c45a9b0f604d_6 x :=
  missing_iff check_c45a9b0f604d_6 x
example : tests check_c45a9b0f604d_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第十六条（节选）　村（居）民委员会应当确定消防安全管理人，制定防火公约，配备必要的消防器材，组织开展防火检查巡查、初起火灾扑救和救援救助等工作；
并列四项任务
-/
def check_c61207ddad50_16 : Rule := ⟨"村（居）民委员会", "确定消防安全管理人", "制定防火公约", ["配备必要的消防器材", "组织开展防火检查巡查、初起火灾扑救和救援救助等工作"]⟩
theorem rule_c61207ddad50_16 (x : Record) :
    review check_c61207ddad50_16 x = .missing ↔ gap check_c61207ddad50_16 x :=
  missing_iff check_c61207ddad50_16 x
example : tests check_c61207ddad50_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第六十三条（节选）　省公安机关消防机构应当制定消防技术服务发展规划和管理办法，加强对消防技术服务机构的监督管理，规范消防技术服务行业发展。
并列三项任务
-/
def check_c61207ddad50_63 : Rule := ⟨"省公安机关消防机构", "制定消防技术服务发展规划和管理办法", "加强对消防技术服务机构的监督管理", ["规范消防技术服务行业发展"]⟩
theorem rule_c61207ddad50_63 (x : Record) :
    review check_c61207ddad50_63 x = .missing ↔ gap check_c61207ddad50_63 x :=
  missing_iff check_c61207ddad50_63 x
example : tests check_c61207ddad50_63 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第四条（节选）　行政机关、监察机关、司法机关应当建立涉案财物数据共享机制，实行涉案财物信息共享。
并列两项任务
-/
def check_7a7a9e3bc31f_4 : Rule := ⟨"行政机关、监察机关、司法机关", "建立涉案财物数据共享机制", "实行涉案财物信息共享", []⟩
theorem rule_7a7a9e3bc31f_4 (x : Record) :
    review check_7a7a9e3bc31f_4 x = .missing ↔ gap check_7a7a9e3bc31f_4 x :=
  missing_iff check_7a7a9e3bc31f_4 x
example : tests check_7a7a9e3bc31f_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文节选
第十六条（节选）　省、设区的市人民政府有关部门与烟草专卖行政主管部门应当支持烟草专卖品生产企业拓展产业链条，强化品牌支撑，保护知识产权，提升高端化、绿色化和智能化制造水平。
并列四项任务
-/
def check_c80d7d012819_16 : Rule := ⟨"省、设区的市人民政府有关部门与烟草专卖行政主管部门", "支持烟草专卖品生产企业拓展产业链条", "强化品牌支撑", ["保护知识产权", "提升高端化、绿色化和智能化制造水平"]⟩
theorem rule_c80d7d012819_16 (x : Record) :
    review check_c80d7d012819_16 x = .missing ↔ gap check_c80d7d012819_16 x :=
  missing_iff check_c80d7d012819_16 x
example : tests check_c80d7d012819_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bdd366c0031
原文节选
第十二条（节选）　各级人民政府的卫生、文化、教育、新闻出版、广播电视等部门应当采取多种形式，开展社会健康教育，普及卫生科学知识，提高全民卫生和保健意识。
并列四项任务
-/
def check_7c426a115fcb_12 : Rule := ⟨"各级人民政府的卫生、文化、教育、新闻出版、广播电视等部门", "采取多种形式", "开展社会健康教育", ["普及卫生科学知识", "提高全民卫生和保健意识"]⟩
theorem rule_7c426a115fcb_12 (x : Record) :
    review check_7c426a115fcb_12 x = .missing ↔ gap check_7c426a115fcb_12 x :=
  missing_iff check_7c426a115fcb_12 x
example : tests check_7c426a115fcb_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第三十二条（节选）　电信业务经营者应当加强技术手段建设，提升识别和拦截能力，加大对商业性信息、垃圾信息和骚扰电话的治理力度。
并列三项任务
-/
def check_c2668f00ea28_32 : Rule := ⟨"电信业务经营者", "加强技术手段建设", "提升识别和拦截能力", ["加大对商业性信息、垃圾信息和骚扰电话的治理力度"]⟩
theorem rule_c2668f00ea28_32 (x : Record) :
    review check_c2668f00ea28_32 x = .missing ↔ gap check_c2668f00ea28_32 x :=
  missing_iff check_c2668f00ea28_32 x
example : tests check_c2668f00ea28_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第九条（节选）　人民检察院应当依法履行法律监督职责，健全公益诉讼、检调对接等制度，完善参与预防化解矛盾纠纷工作机制。
并列三项任务
-/
def check_2b4ffb3c0643_9 : Rule := ⟨"人民检察院", "依法履行法律监督职责", "健全公益诉讼、检调对接等制度", ["完善参与预防化解矛盾纠纷工作机制"]⟩
theorem rule_2b4ffb3c0643_9 (x : Record) :
    review check_2b4ffb3c0643_9 x = .missing ↔ gap check_2b4ffb3c0643_9 x :=
  missing_iff check_2b4ffb3c0643_9 x
example : tests check_2b4ffb3c0643_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第三十八条（节选）　人民法院应当提高审判质效，做好判后答疑，加大矛盾纠纷一次性化解力度，促进案结事了。
并列四项任务
-/
def check_2b4ffb3c0643_38 : Rule := ⟨"人民法院", "提高审判质效", "做好判后答疑", ["加大矛盾纠纷一次性化解力度", "促进案结事了"]⟩
theorem rule_2b4ffb3c0643_38 (x : Record) :
    review check_2b4ffb3c0643_38 x = .missing ↔ gap check_2b4ffb3c0643_38 x :=
  missing_iff check_2b4ffb3c0643_38 x
example : tests check_2b4ffb3c0643_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第五十七条（节选）　征信机构、评级机构、评估机构、鉴定机构、律师事务所、会计师事务所、审计师事务所、房地产中介等中介服务机构应当建立从业人员信用档案，开展诚信教育，促进社会诚信建设。
并列三项任务
-/
def check_d26d6050f7b1_57 : Rule := ⟨"征信机构、评级机构、评估机构、鉴定机构、律师事务所、会计师事务所、审计师事务所、房地产中介等中介服务机构", "建立从业人员信用档案", "开展诚信教育", ["促进社会诚信建设"]⟩
theorem rule_d26d6050f7b1_57 (x : Record) :
    review check_d26d6050f7b1_57 x = .missing ↔ gap check_d26d6050f7b1_57 x :=
  missing_iff check_d26d6050f7b1_57 x
example : tests check_d26d6050f7b1_57 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第五十九条（节选）　县（市、区）、乡镇人民政府应当加强城市社区、农村等基层信用体系建设，建立社会信用信息记录、采集、归集、报送、查询等制度。
并列两项任务
-/
def check_d26d6050f7b1_59 : Rule := ⟨"县（市、区）、乡镇人民政府", "加强城市社区、农村等基层信用体系建设", "建立社会信用信息记录、采集、归集、报送、查询等制度", []⟩
theorem rule_d26d6050f7b1_59 (x : Record) :
    review check_d26d6050f7b1_59 x = .missing ↔ gap check_d26d6050f7b1_59 x :=
  missing_iff check_d26d6050f7b1_59 x
example : tests check_d26d6050f7b1_59 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第三十七条（节选）　司法行政部门应当加强人民调解网络体系建设，指导县（市、区）、乡镇（街道）、村（居）民委员会、企业事业单位、社会团体以及其他组织健全人民调解组织；
并列两项任务
-/
def check_414b8e932f98_37 : Rule := ⟨"司法行政部门", "加强人民调解网络体系建设", "指导县（市、区）、乡镇（街道）、村（居）民委员会、企业事业单位、社会团体以及其他组织健全人民调解组织", []⟩
theorem rule_414b8e932f98_37 (x : Record) :
    review check_414b8e932f98_37 x = .missing ↔ gap check_414b8e932f98_37 x :=
  missing_iff check_414b8e932f98_37 x
example : tests check_414b8e932f98_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第三十九条（节选）　基层人民法院应当加强对人民调解组织、特邀调解组织民间纠纷调解的业务指导，提高调解质效。
并列两项任务
-/
def check_414b8e932f98_39 : Rule := ⟨"基层人民法院", "加强对人民调解组织、特邀调解组织民间纠纷调解的业务指导", "提高调解质效", []⟩
theorem rule_414b8e932f98_39 (x : Record) :
    review check_414b8e932f98_39 x = .missing ↔ gap check_414b8e932f98_39 x :=
  missing_iff check_414b8e932f98_39 x
example : tests check_414b8e932f98_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第四十条（节选）　人民检察院应当依法履行法律监督职责，健全公益诉讼、检调对接等制度，完善参与预防化解矛盾纠纷工作机制。
并列三项任务
-/
def check_414b8e932f98_40 : Rule := ⟨"人民检察院", "依法履行法律监督职责", "健全公益诉讼、检调对接等制度", ["完善参与预防化解矛盾纠纷工作机制"]⟩
theorem rule_414b8e932f98_40 (x : Record) :
    review check_414b8e932f98_40 x = .missing ↔ gap check_414b8e932f98_40 x :=
  missing_iff check_414b8e932f98_40 x
example : tests check_414b8e932f98_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第十四条（节选）　企业应当采取措施，开展群众性的合理化建议和技术革新活动。
并列两项任务
-/
def check_5f8c0b41b568_14 : Rule := ⟨"企业", "采取措施", "开展群众性的合理化建议和技术革新活动", []⟩
theorem rule_5f8c0b41b568_14 (x : Record) :
    review check_5f8c0b41b568_14 x = .missing ↔ gap check_5f8c0b41b568_14 x :=
  missing_iff check_5f8c0b41b568_14 x
example : tests check_5f8c0b41b568_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a049ca7a77274
原文节选
第十四条（节选）　县级以上人民政府应当加强粮食作物种质资源保护开发利用，鼓励种业科技创新，支持开展育种联合攻关，培育具有自主知识产权的优良品种；
并列四项任务
-/
def check_0ff8642d12ef_14 : Rule := ⟨"县级以上人民政府", "加强粮食作物种质资源保护开发利用", "鼓励种业科技创新", ["支持开展育种联合攻关", "培育具有自主知识产权的优良品种"]⟩
theorem rule_0ff8642d12ef_14 (x : Record) :
    review check_0ff8642d12ef_14 x = .missing ↔ gap check_0ff8642d12ef_14 x :=
  missing_iff check_0ff8642d12ef_14 x
example : tests check_0ff8642d12ef_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a049ca7a77274
原文节选
第三十五条（节选）　省人民政府应当加强小麦交易平台和小麦大数据中心建设，推进河南成为全国小麦的价格指数中心和权威发布中心；
并列两项任务
-/
def check_0ff8642d12ef_35 : Rule := ⟨"省人民政府", "加强小麦交易平台和小麦大数据中心建设", "推进河南成为全国小麦的价格指数中心和权威发布中心", []⟩
theorem rule_0ff8642d12ef_35 (x : Record) :
    review check_0ff8642d12ef_35 x = .missing ↔ gap check_0ff8642d12ef_35 x :=
  missing_iff check_0ff8642d12ef_35 x
example : tests check_0ff8642d12ef_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文节选
第十五条（节选）　省人民政府应当支持网络安全技术的研发和应用，重点支持安全芯片设计制造、网络安全态势感知、网络安全自主防御等关键技术攻关；
并列两项任务
-/
def check_01a0511e2fc0_15 : Rule := ⟨"省人民政府", "支持网络安全技术的研发和应用", "重点支持安全芯片设计制造、网络安全态势感知、网络安全自主防御等关键技术攻关", []⟩
theorem rule_01a0511e2fc0_15 (x : Record) :
    review check_01a0511e2fc0_15 x = .missing ↔ gap check_01a0511e2fc0_15 x :=
  missing_iff check_01a0511e2fc0_15 x
example : tests check_01a0511e2fc0_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第四十二条（节选）　养老机构应当加强对养老服务人员的岗位培训，提高养老服务人员职业道德素养和业务技术水平。
并列两项任务
-/
def check_74d5716a033c_42 : Rule := ⟨"养老机构", "加强对养老服务人员的岗位培训", "提高养老服务人员职业道德素养和业务技术水平", []⟩
theorem rule_74d5716a033c_42 (x : Record) :
    review check_74d5716a033c_42 x = .missing ↔ gap check_74d5716a033c_42 x :=
  missing_iff check_74d5716a033c_42 x
example : tests check_74d5716a033c_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文节选
第二十四条（节选）　农村集中式供水单位应当建立健全用水统计和节水管理制度，加强供水设施日常维护管理，提高供水效率。
并列三项任务
-/
def check_4e4c26197269_24 : Rule := ⟨"农村集中式供水单位", "建立健全用水统计和节水管理制度", "加强供水设施日常维护管理", ["提高供水效率"]⟩
theorem rule_4e4c26197269_24 (x : Record) :
    review check_4e4c26197269_24 x = .missing ↔ gap check_4e4c26197269_24 x :=
  missing_iff check_4e4c26197269_24 x
example : tests check_4e4c26197269_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe4cb7368
原文节选
第二十一条（节选）　县级以上人民政府应当加快推进集中热力工程及配套管网规划和建设，统筹热源供应，提高建成区集中供热率；
并列三项任务
-/
def check_2c3736ee30c7_21 : Rule := ⟨"县级以上人民政府", "加快推进集中热力工程及配套管网规划和建设", "统筹热源供应", ["提高建成区集中供热率"]⟩
theorem rule_2c3736ee30c7_21 (x : Record) :
    review check_2c3736ee30c7_21 x = .missing ↔ gap check_2c3736ee30c7_21 x :=
  missing_iff check_2c3736ee30c7_21 x
example : tests check_2c3736ee30c7_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195c741f8da3282
原文节选
第十四条（节选）　县级人大常委会应当加强人大街道工委信息化建设，指导推动人大街道工委充分利用现代信息技术开展工作。
并列两项任务
-/
def check_b24ce65ddeb5_14 : Rule := ⟨"县级人大常委会", "加强人大街道工委信息化建设", "指导推动人大街道工委充分利用现代信息技术开展工作", []⟩
theorem rule_b24ce65ddeb5_14 (x : Record) :
    review check_b24ce65ddeb5_14 x = .missing ↔ gap check_b24ce65ddeb5_14 x :=
  missing_iff check_b24ce65ddeb5_14 x
example : tests check_b24ce65ddeb5_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第十一条（节选）　省、设区的市人民政府应当加大对多式联运的资金投入，保障土地供应，完善多式联运基础设施，推进公路、铁路、水路、航空运输标准规则一体化衔接。
并列四项任务
-/
def check_aaf8dcfed04b_11 : Rule := ⟨"省、设区的市人民政府", "加大对多式联运的资金投入", "保障土地供应", ["完善多式联运基础设施", "推进公路、铁路、水路、航空运输标准规则一体化衔接"]⟩
theorem rule_aaf8dcfed04b_11 (x : Record) :
    review check_aaf8dcfed04b_11 x = .missing ↔ gap check_aaf8dcfed04b_11 x :=
  missing_iff check_aaf8dcfed04b_11 x
example : tests check_aaf8dcfed04b_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b333cbaad06f4
原文节选
第二十四条（节选）　县级以上人民政府应当支持革命老区发展现代特色农林业，推动绿色食品、有机农林产品产业化发展，推进地理标志产品登记保护；
并列三项任务
-/
def check_55b46a71c163_24 : Rule := ⟨"县级以上人民政府", "支持革命老区发展现代特色农林业", "推动绿色食品、有机农林产品产业化发展", ["推进地理标志产品登记保护"]⟩
theorem rule_55b46a71c163_24 (x : Record) :
    review check_55b46a71c163_24 x = .missing ↔ gap check_55b46a71c163_24 x :=
  missing_iff check_55b46a71c163_24 x
example : tests check_55b46a71c163_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第十一条（节选）　县级以上人民政府应当建立健全食品安全举报奖励制度，保护举报人的合法权益；
并列两项任务
-/
def check_a3d89c95c867_11 : Rule := ⟨"县级以上人民政府", "建立健全食品安全举报奖励制度", "保护举报人的合法权益", []⟩
theorem rule_a3d89c95c867_11 (x : Record) :
    review check_a3d89c95c867_11 x = .missing ↔ gap check_a3d89c95c867_11 x :=
  missing_iff check_a3d89c95c867_11 x
example : tests check_a3d89c95c867_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《漯河市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f446153205cb6
原文节选
第五条（节选）　市、县、区人民政府应当组织消防救援机构和应急管理、公安、住房城乡建设、城市管理等部门以及乡镇人民政府、街道办事处建立协作机制，强化居民住宅区消防安全综合监管和工作衔接联动，推动火灾隐患排查、违法行为处罚、失信联合惩戒、综合会商研判、信息互通共享等方面的协作。
并列三项任务
-/
def check_0c1eaaead68c_5 : Rule := ⟨"市、县、区人民政府", "组织消防救援机构和应急管理、公安、住房城乡建设、城市管理等部门以及乡镇人民政府、街道办事处建立协作机制", "强化居民住宅区消防安全综合监管和工作衔接联动", ["推动火灾隐患排查、违法行为处罚、失信联合惩戒、综合会商研判、信息互通共享等方面的协作"]⟩
theorem rule_0c1eaaead68c_5 (x : Record) :
    review check_0c1eaaead68c_5 x = .missing ↔ gap check_0c1eaaead68c_5 x :=
  missing_iff check_0c1eaaead68c_5 x
example : tests check_0c1eaaead68c_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第六条（节选）　省、市人民政府及其职能部门应当支持实验区聚焦主责主业，保障管委会依法正常行使职权。
并列两项任务
-/
def check_06a9b1e47c9b_6 : Rule := ⟨"省、市人民政府及其职能部门", "支持实验区聚焦主责主业", "保障管委会依法正常行使职权", []⟩
theorem rule_06a9b1e47c9b_6 (x : Record) :
    review check_06a9b1e47c9b_6 x = .missing ↔ gap check_06a9b1e47c9b_6 x :=
  missing_iff check_06a9b1e47c9b_6 x
example : tests check_06a9b1e47c9b_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
