import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《张掖市农田防护林建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04104f53f5740
原文节选
第十三条（节选）　市、县（区）人民政府应当建立健全农田防护林建设多元化资金投入和保障机制，鼓励和支持企业、农（牧）民专业合作社、种植大户、个人参与农田防护林建设。
并列两项任务
-/
def check_2f7c55b5111f_13 : Rule := ⟨"市、县（区）人民政府", "建立健全农田防护林建设多元化资金投入和保障机制", "鼓励和支持企业、农（牧）民专业合作社、种植大户、个人参与农田防护林建设", []⟩
theorem rule_2f7c55b5111f_13 (x : Record) :
    review check_2f7c55b5111f_13 x = .missing ↔ gap check_2f7c55b5111f_13 x :=
  missing_iff check_2f7c55b5111f_13 x
example : tests check_2f7c55b5111f_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张掖市农田防护林建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04104f53f5740
原文节选
第十五条（节选）　市、县（区）人民政府应当运用信息化手段加强对农田防护林全过程管理，定期开展调查监测和评价。
并列两项任务
-/
def check_2f7c55b5111f_15 : Rule := ⟨"市、县（区）人民政府", "运用信息化手段加强对农田防护林全过程管理", "定期开展调查监测和评价", []⟩
theorem rule_2f7c55b5111f_15 (x : Record) :
    review check_2f7c55b5111f_15 x = .missing ↔ gap check_2f7c55b5111f_15 x :=
  missing_iff check_2f7c55b5111f_15 x
example : tests check_2f7c55b5111f_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张掖市农田防护林建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04104f53f5740
原文节选
第二十三条（节选）　农田防护林管护单位和个人应当落实防火责任，加强巡查管护。
并列两项任务
-/
def check_2f7c55b5111f_23 : Rule := ⟨"农田防护林管护单位和个人", "落实防火责任", "加强巡查管护", []⟩
theorem rule_2f7c55b5111f_23 (x : Record) :
    review check_2f7c55b5111f_23 x = .missing ↔ gap check_2f7c55b5111f_23 x :=
  missing_iff check_2f7c55b5111f_23 x
example : tests check_2f7c55b5111f_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张掖市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106e04003db
原文节选
第十三条（节选）　市、县（区）人民政府应当发挥和美乡村示范村的引领作用，推动和美乡村建设全面发展。
并列两项任务
-/
def check_93011bd100b7_13 : Rule := ⟨"市、县（区）人民政府", "发挥和美乡村示范村的引领作用", "推动和美乡村建设全面发展", []⟩
theorem rule_93011bd100b7_13 (x : Record) :
    review check_93011bd100b7_13 x = .missing ↔ gap check_93011bd100b7_13 x :=
  missing_iff check_93011bd100b7_13 x
example : tests check_93011bd100b7_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张掖市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106e04003db
原文节选
第二十四条（节选）　市、县（区）人民政府应当统筹推进美丽农居建设，改善农村住房条件。
并列两项任务
-/
def check_93011bd100b7_24 : Rule := ⟨"市、县（区）人民政府", "统筹推进美丽农居建设", "改善农村住房条件", []⟩
theorem rule_93011bd100b7_24 (x : Record) :
    review check_93011bd100b7_24 x = .missing ↔ gap check_93011bd100b7_24 x :=
  missing_iff check_93011bd100b7_24 x
example : tests check_93011bd100b7_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张掖市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106e04003db
原文节选
第二十六条（节选）　市、县（区）人民政府应当建立农村饮用水供水工程建设管理、维修养护长效机制，加大对农村饮用水供水投入，保障农村饮用水供水安全。
并列三项任务
-/
def check_93011bd100b7_26 : Rule := ⟨"市、县（区）人民政府", "建立农村饮用水供水工程建设管理、维修养护长效机制", "加大对农村饮用水供水投入", ["保障农村饮用水供水安全"]⟩
theorem rule_93011bd100b7_26 (x : Record) :
    review check_93011bd100b7_26 x = .missing ↔ gap check_93011bd100b7_26 x :=
  missing_iff check_93011bd100b7_26 x
example : tests check_93011bd100b7_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张掖市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019928555cb7723b
原文节选
第十八条（节选）　市、县（区）人民政府及其有关部门应当加强地下水精细化管理，探索开展地下水预算管理，推进用水权改革和智慧水务建设，促进地下水资源优化配置。
并列四项任务
-/
def check_1df3539796b1_18 : Rule := ⟨"市、县（区）人民政府及其有关部门", "加强地下水精细化管理", "探索开展地下水预算管理", ["推进用水权改革和智慧水务建设", "促进地下水资源优化配置"]⟩
theorem rule_1df3539796b1_18 (x : Record) :
    review check_1df3539796b1_18 x = .missing ↔ gap check_1df3539796b1_18 x :=
  missing_iff check_1df3539796b1_18 x
example : tests check_1df3539796b1_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张掖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9b0168556c0
原文节选
第六条（节选）　市、县（区）人民政府应当加强基础信息资源体系建设，推进公共数据资源按需共享，拓展智能化应用场景，建立与城市发展相适应的城市运行管理服务平台，提高城市管理智慧化水平。
并列五项任务
-/
def check_bdbdb847ecdf_6 : Rule := ⟨"市、县（区）人民政府", "加强基础信息资源体系建设", "推进公共数据资源按需共享", ["拓展智能化应用场景", "建立与城市发展相适应的城市运行管理服务平台", "提高城市管理智慧化水平"]⟩
theorem rule_bdbdb847ecdf_6 (x : Record) :
    review check_bdbdb847ecdf_6 x = .missing ↔ gap check_bdbdb847ecdf_6 x :=
  missing_iff check_bdbdb847ecdf_6 x
example : tests check_bdbdb847ecdf_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第五条（节选）　市、县区人民政府应当保障城市道路交通管理专项经费，加大城市道路交通安全设施、管理装备等方面的投入。
并列两项任务
-/
def check_36941edfa4e5_5 : Rule := ⟨"市、县区人民政府", "保障城市道路交通管理专项经费", "加大城市道路交通安全设施、管理装备等方面的投入", []⟩
theorem rule_36941edfa4e5_5 (x : Record) :
    review check_36941edfa4e5_5 x = .missing ↔ gap check_36941edfa4e5_5 x :=
  missing_iff check_36941edfa4e5_5 x
example : tests check_36941edfa4e5_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第十条（节选）　市、县区人民政府应当加强城市路网建设，优化和完善道路微循环交通系统。
并列两项任务
-/
def check_36941edfa4e5_10 : Rule := ⟨"市、县区人民政府", "加强城市路网建设", "优化和完善道路微循环交通系统", []⟩
theorem rule_36941edfa4e5_10 (x : Record) :
    review check_36941edfa4e5_10 x = .missing ↔ gap check_36941edfa4e5_10 x :=
  missing_iff check_36941edfa4e5_10 x
example : tests check_36941edfa4e5_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第四十六条（节选）　公安机关、城市管理综合执法等部门应当加强对执法人员的管理、教育、培训和考核，提高执法人员的业务素质和执法水平。
并列两项任务
-/
def check_36941edfa4e5_46 : Rule := ⟨"公安机关、城市管理综合执法等部门", "加强对执法人员的管理、教育、培训和考核", "提高执法人员的业务素质和执法水平", []⟩
theorem rule_36941edfa4e5_46 (x : Record) :
    review check_36941edfa4e5_46 x = .missing ↔ gap check_36941edfa4e5_46 x :=
  missing_iff check_36941edfa4e5_46 x
example : tests check_36941edfa4e5_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第五十条（节选）　公安机关、城市管理综合执法等部门应当公开办事制度和办事程序，建立举报投诉处理机制，公开举报方式，接受社会和公众的监督。
并列四项任务
-/
def check_36941edfa4e5_50 : Rule := ⟨"公安机关、城市管理综合执法等部门", "公开办事制度和办事程序", "建立举报投诉处理机制", ["公开举报方式", "接受社会和公众的监督"]⟩
theorem rule_36941edfa4e5_50 (x : Record) :
    review check_36941edfa4e5_50 x = .missing ↔ gap check_36941edfa4e5_50 x :=
  missing_iff check_36941edfa4e5_50 x
example : tests check_36941edfa4e5_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第九条（节选）　市、县（区）人民政府应当运用先进理念和技术，开展大气环境保护科学技术、大气污染成因和防治对策等研究，推广先进适用的大气污染防治技术和装备，促进科技成果转化，提升大气污染防治技术水平和管理能力。
并列五项任务
-/
def check_6f8457095d3f_9 : Rule := ⟨"市、县（区）人民政府", "运用先进理念和技术", "开展大气环境保护科学技术、大气污染成因和防治对策等研究", ["推广先进适用的大气污染防治技术和装备", "促进科技成果转化", "提升大气污染防治技术水平和管理能力"]⟩
theorem rule_6f8457095d3f_9 (x : Record) :
    review check_6f8457095d3f_9 x = .missing ↔ gap check_6f8457095d3f_9 x :=
  missing_iff check_6f8457095d3f_9 x
example : tests check_6f8457095d3f_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第十五条（节选）　市、县（区）人民政府应当加强输配电线路工程建设，提升技术装备水平，提高电力供应保障能力。
并列三项任务
-/
def check_6f8457095d3f_15 : Rule := ⟨"市、县（区）人民政府", "加强输配电线路工程建设", "提升技术装备水平", ["提高电力供应保障能力"]⟩
theorem rule_6f8457095d3f_15 (x : Record) :
    review check_6f8457095d3f_15 x = .missing ↔ gap check_6f8457095d3f_15 x :=
  missing_iff check_6f8457095d3f_15 x
example : tests check_6f8457095d3f_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张掖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0410387b903a5
原文节选
第五条（节选）　社会公共服务机构、行业协会、中介组织应当发挥各自优势，引导带动本领域、本行业、本系统文明行为促进工作。
并列两项任务
-/
def check_f91168fe104d_5 : Rule := ⟨"社会公共服务机构、行业协会、中介组织", "发挥各自优势", "引导带动本领域、本行业、本系统文明行为促进工作", []⟩
theorem rule_f91168fe104d_5 (x : Record) :
    review check_f91168fe104d_5 x = .missing ↔ gap check_f91168fe104d_5 x :=
  missing_iff check_f91168fe104d_5 x
example : tests check_f91168fe104d_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张掖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0410387b903a5
原文节选
第十六条（节选）　互联网群组、平台的建立者、管理者应当履行管理责任，加强网络管理和治理，规范信息发布等网络行为。
并列三项任务
-/
def check_f91168fe104d_16 : Rule := ⟨"互联网群组、平台的建立者、管理者", "履行管理责任", "加强网络管理和治理", ["规范信息发布等网络行为"]⟩
theorem rule_f91168fe104d_16 (x : Record) :
    review check_f91168fe104d_16 x = .missing ↔ gap check_f91168fe104d_16 x :=
  missing_iff check_f91168fe104d_16 x
example : tests check_f91168fe104d_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张掖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0410387b903a5
原文节选
第十七条（节选）　学校应当加强思想道德教育，培育优良校风、教风、学风；
并列两项任务
-/
def check_f91168fe104d_17 : Rule := ⟨"学校", "加强思想道德教育", "培育优良校风、教风、学风", []⟩
theorem rule_f91168fe104d_17 (x : Record) :
    review check_f91168fe104d_17 x = .missing ↔ gap check_f91168fe104d_17 x :=
  missing_iff check_f91168fe104d_17 x
example : tests check_f91168fe104d_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第十二条（节选）　市、县（区）社会服务和保障主管部门应当加强用工、参保、社会组织管理、养老托育、家政服务等方面的信用监管，完善恶意欠薪、非法用工和拖欠农民工工资等重大劳动保障违法行为公示制度。
并列两项任务
-/
def check_409d5a319aa2_12 : Rule := ⟨"市、县（区）社会服务和保障主管部门", "加强用工、参保、社会组织管理、养老托育、家政服务等方面的信用监管", "完善恶意欠薪、非法用工和拖欠农民工工资等重大劳动保障违法行为公示制度", []⟩
theorem rule_409d5a319aa2_12 (x : Record) :
    review check_409d5a319aa2_12 x = .missing ↔ gap check_409d5a319aa2_12 x :=
  missing_iff check_409d5a319aa2_12 x
example : tests check_409d5a319aa2_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第十六条（节选）　市、县（区）交通运输主管部门应当加强旅客运输、危险货物道路运输等经营主体的信用管理，健全出租车运输服务市场主体及其从业人员的信用评价体系。
并列两项任务
-/
def check_409d5a319aa2_16 : Rule := ⟨"市、县（区）交通运输主管部门", "加强旅客运输、危险货物道路运输等经营主体的信用管理", "健全出租车运输服务市场主体及其从业人员的信用评价体系", []⟩
theorem rule_409d5a319aa2_16 (x : Record) :
    review check_409d5a319aa2_16 x = .missing ↔ gap check_409d5a319aa2_16 x :=
  missing_iff check_409d5a319aa2_16 x
example : tests check_409d5a319aa2_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第二十二条（节选）　市、县（区）文化旅游主管部门应当加强文化和旅游市场信用管理，建立文化场馆、旅游景区、景点及其从业人员信用记录，提升诚信经营、诚信服务质量和水平。
并列三项任务
-/
def check_409d5a319aa2_22 : Rule := ⟨"市、县（区）文化旅游主管部门", "加强文化和旅游市场信用管理", "建立文化场馆、旅游景区、景点及其从业人员信用记录", ["提升诚信经营、诚信服务质量和水平"]⟩
theorem rule_409d5a319aa2_22 (x : Record) :
    review check_409d5a319aa2_22 x = .missing ↔ gap check_409d5a319aa2_22 x :=
  missing_iff check_409d5a319aa2_22 x
example : tests check_409d5a319aa2_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
