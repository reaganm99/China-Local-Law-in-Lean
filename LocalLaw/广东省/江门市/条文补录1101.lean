import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《江门市侨乡广府菜传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f9005ab601eb
原文节选
第十条（节选）　市场监管、商务、农业农村等主管部门应当加强对侨乡广府菜区域公用品牌、企业品牌和产品品牌的培育、保护、指导和运用，加强知识产权保护。
并列两项任务
-/
def check_a0ddec8975c2_10 : Rule := ⟨"市场监管、商务、农业农村等主管部门", "加强对侨乡广府菜区域公用品牌、企业品牌和产品品牌的培育、保护、指导和运用", "加强知识产权保护", []⟩
theorem rule_a0ddec8975c2_10 (x : Record) :
    review check_a0ddec8975c2_10 x = .missing ↔ gap check_a0ddec8975c2_10 x :=
  missing_iff check_a0ddec8975c2_10 x
example : tests check_a0ddec8975c2_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江门市侨乡广府菜传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f9005ab601eb
原文节选
第十二条（节选）　市和县（市、区）人民政府应当培育和保护本土优质特色食材，推动陈皮、大米、鳗鱼、鹅、茶叶、禽蛋等特色优势农业产业发展，促进江门牛大力、杜阮凉瓜、甜水萝卜、台山蚝、大沙茶、鹤山粉葛、恩平簕菜等农产品地理标志保护和品牌运营，提升农产品价值。
并列四项任务
-/
def check_a0ddec8975c2_12 : Rule := ⟨"市和县（市、区）人民政府", "培育和保护本土优质特色食材", "推动陈皮、大米、鳗鱼、鹅、茶叶、禽蛋等特色优势农业产业发展", ["促进江门牛大力、杜阮凉瓜、甜水萝卜、台山蚝、大沙茶、鹤山粉葛、恩平簕菜等农产品地理标志保护和品牌运营", "提升农产品价值"]⟩
theorem rule_a0ddec8975c2_12 (x : Record) :
    review check_a0ddec8975c2_12 x = .missing ↔ gap check_a0ddec8975c2_12 x :=
  missing_iff check_a0ddec8975c2_12 x
example : tests check_a0ddec8975c2_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江门市华侨华人文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6f6877e3978
原文节选
第十一条（节选）　宣传、侨务主管部门应当加强对侨刊乡讯编印工作的指导、培训、服务和管理，加大对《中国侨都》等重点侨刊乡讯的支持力度；
并列两项任务
-/
def check_145441482432_11 : Rule := ⟨"宣传、侨务主管部门", "加强对侨刊乡讯编印工作的指导、培训、服务和管理", "加大对《中国侨都》等重点侨刊乡讯的支持力度", []⟩
theorem rule_145441482432_11 (x : Record) :
    review check_145441482432_11 x = .missing ↔ gap check_145441482432_11 x :=
  missing_iff check_145441482432_11 x
example : tests check_145441482432_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江门市华侨华人文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6f6877e3978
原文节选
第二十条（节选）　市和县（市、区）人民政府应当建立与国际接轨的全球人才招聘和服务管理制度，引进华侨华人高端人才和专业人才。
并列两项任务
-/
def check_145441482432_20 : Rule := ⟨"市和县（市、区）人民政府", "建立与国际接轨的全球人才招聘和服务管理制度", "引进华侨华人高端人才和专业人才", []⟩
theorem rule_145441482432_20 (x : Record) :
    review check_145441482432_20 x = .missing ↔ gap check_145441482432_20 x :=
  missing_iff check_145441482432_20 x
example : tests check_145441482432_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江门市华侨华人文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6f6877e3978
原文节选
第二十二条（节选）　市和县（市、区）人民政府应当建设线上服务平台，推动涉侨商务、政务、法务等公共服务在线办理。
并列两项任务
-/
def check_145441482432_22 : Rule := ⟨"市和县（市、区）人民政府", "建设线上服务平台", "推动涉侨商务、政务、法务等公共服务在线办理", []⟩
theorem rule_145441482432_22 (x : Record) :
    review check_145441482432_22 x = .missing ↔ gap check_145441482432_22 x :=
  missing_iff check_145441482432_22 x
example : tests check_145441482432_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文节选
第四条（节选）　县级以上人民政府应当加强本行政区域内历史文化街区和历史建筑保护管理工作，提供政策支持和经费保障；
并列两项任务
-/
def check_0e2108622560_4 : Rule := ⟨"县级以上人民政府", "加强本行政区域内历史文化街区和历史建筑保护管理工作", "提供政策支持和经费保障", []⟩
theorem rule_0e2108622560_4 (x : Record) :
    review check_0e2108622560_4 x = .missing ↔ gap check_0e2108622560_4 x :=
  missing_iff check_0e2108622560_4 x
example : tests check_0e2108622560_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江门市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c76acbb34dd
原文节选
第二十条（节选）　有关行政管理部门应当加强建筑外立面管理，督促、指导责任人开展建筑外立面日常检查，履行维护义务。
并列三项任务
-/
def check_46c3ea00d35f_20 : Rule := ⟨"有关行政管理部门", "加强建筑外立面管理", "督促、指导责任人开展建筑外立面日常检查", ["履行维护义务"]⟩
theorem rule_46c3ea00d35f_20 (x : Record) :
    review check_46c3ea00d35f_20 x = .missing ↔ gap check_46c3ea00d35f_20 x :=
  missing_iff check_46c3ea00d35f_20 x
example : tests check_46c3ea00d35f_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文节选
第二十一条（节选）　市和县（市、区）人民政府应当推动老年友好型社区建设，推动社区内的房屋、道路坡道、公厕、楼梯扶手等与老年人生活密切相关的公共服务设施进行适老化改造和无障碍环境建设。
并列两项任务
-/
def check_84d14424f208_21 : Rule := ⟨"市和县（市、区）人民政府", "推动老年友好型社区建设", "推动社区内的房屋、道路坡道、公厕、楼梯扶手等与老年人生活密切相关的公共服务设施进行适老化改造和无障碍环境建设", []⟩
theorem rule_84d14424f208_21 (x : Record) :
    review check_84d14424f208_21 x = .missing ↔ gap check_84d14424f208_21 x :=
  missing_iff check_84d14424f208_21 x
example : tests check_84d14424f208_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文节选
第二十二条（节选）　市和县（市、区）人民政府应当建立健全老年教育体系，支持开放大学、高等学校、职业院校以及培训机构等举办老年教育学习班。
并列两项任务
-/
def check_84d14424f208_22 : Rule := ⟨"市和县（市、区）人民政府", "建立健全老年教育体系", "支持开放大学、高等学校、职业院校以及培训机构等举办老年教育学习班", []⟩
theorem rule_84d14424f208_22 (x : Record) :
    review check_84d14424f208_22 x = .missing ↔ gap check_84d14424f208_22 x :=
  missing_iff check_84d14424f208_22 x
example : tests check_84d14424f208_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文节选
第二十六条（节选）　市和县（市、区）人民政府应当加强对医养结合工作的组织领导，建立健全由卫生健康、医疗保障、民政、财政等部门共同参与的工作机制，统筹推进医疗服务与居家社区养老服务融合发展。
并列三项任务
-/
def check_84d14424f208_26 : Rule := ⟨"市和县（市、区）人民政府", "加强对医养结合工作的组织领导", "建立健全由卫生健康、医疗保障、民政、财政等部门共同参与的工作机制", ["统筹推进医疗服务与居家社区养老服务融合发展"]⟩
theorem rule_84d14424f208_26 (x : Record) :
    review check_84d14424f208_26 x = .missing ↔ gap check_84d14424f208_26 x :=
  missing_iff check_84d14424f208_26 x
example : tests check_84d14424f208_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江门市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949358472bb5
原文节选
第七条（节选）　行业协会应当加强行业自律，开展扬尘污染防治法律、法规和相关知识的宣传，督促会员采取有效措施防止和减少扬尘污染。
并列三项任务
-/
def check_03891d383d89_7 : Rule := ⟨"行业协会", "加强行业自律", "开展扬尘污染防治法律、法规和相关知识的宣传", ["督促会员采取有效措施防止和减少扬尘污染"]⟩
theorem rule_03891d383d89_7 (x : Record) :
    review check_03891d383d89_7 x = .missing ↔ gap check_03891d383d89_7 x :=
  missing_iff check_03891d383d89_7 x
example : tests check_03891d383d89_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江门市新会陈皮保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4dd99a81d8e
原文节选
第二十三条（节选）　新会陈皮行业组织应当发挥行业自律作用，积极参与新会陈皮保护工作，落实保护措施；
并列三项任务
-/
def check_ff05701a1763_23 : Rule := ⟨"新会陈皮行业组织", "发挥行业自律作用", "积极参与新会陈皮保护工作", ["落实保护措施"]⟩
theorem rule_ff05701a1763_23 (x : Record) :
    review check_ff05701a1763_23 x = .missing ↔ gap check_ff05701a1763_23 x :=
  missing_iff check_ff05701a1763_23 x
example : tests check_ff05701a1763_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文节选
第七条（节选）　市、县（市、区）人民政府应当组织开展气象灾害防御的科学技术研究，推广人工智能气象应用等先进的气象灾害防御技术和装备，提高气象灾害防御的科技水平。
并列三项任务
-/
def check_253c90111840_7 : Rule := ⟨"市、县（市、区）人民政府", "组织开展气象灾害防御的科学技术研究", "推广人工智能气象应用等先进的气象灾害防御技术和装备", ["提高气象灾害防御的科技水平"]⟩
theorem rule_253c90111840_7 (x : Record) :
    review check_253c90111840_7 x = .missing ↔ gap check_253c90111840_7 x :=
  missing_iff check_253c90111840_7 x
example : tests check_253c90111840_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文节选
第十四条（节选）　市、县（市、区）人民政府应当组织气象主管机构和有关部门根据本级气象灾害防御规划和本地气象灾害特点，加强气象灾害监测预警、应急指挥、信息发布等系统建设。
并列两项任务
-/
def check_253c90111840_14 : Rule := ⟨"市、县（市、区）人民政府", "组织气象主管机构和有关部门根据本级气象灾害防御规划和本地气象灾害特点", "加强气象灾害监测预警、应急指挥、信息发布等系统建设", []⟩
theorem rule_253c90111840_14 (x : Record) :
    review check_253c90111840_14 x = .missing ↔ gap check_253c90111840_14 x :=
  missing_iff check_253c90111840_14 x
example : tests check_253c90111840_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江门市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201695b88d67d393b
原文节选
第四条（节选）　市、县级人民政府应当建立联席会议制度，协调解决海丝史迹保护工作中的重大问题。
并列两项任务
-/
def check_a943fb54a33d_4 : Rule := ⟨"市、县级人民政府", "建立联席会议制度", "协调解决海丝史迹保护工作中的重大问题", []⟩
theorem rule_a943fb54a33d_4 (x : Record) :
    review check_a943fb54a33d_4 x = .missing ↔ gap check_a943fb54a33d_4 x :=
  missing_iff check_a943fb54a33d_4 x
example : tests check_a943fb54a33d_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江门市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201695b88d67d393b
原文节选
第二十六条（节选）　市、县级人民政府应当充分发挥海丝史迹的桥梁纽带作用，加强与其他国家、地区和国际组织的交流与合作。
并列两项任务
-/
def check_a943fb54a33d_26 : Rule := ⟨"市、县级人民政府", "充分发挥海丝史迹的桥梁纽带作用", "加强与其他国家、地区和国际组织的交流与合作", []⟩
theorem rule_a943fb54a33d_26 (x : Record) :
    review check_a943fb54a33d_26 x = .missing ↔ gap check_a943fb54a33d_26 x :=
  missing_iff check_a943fb54a33d_26 x
example : tests check_a943fb54a33d_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江门市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b62e18b699d
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对本行政区域内电动自行车管理工作的领导，保障经费投入，推进综合治理。
并列三项任务
-/
def check_0ad1a04685be_3 : Rule := ⟨"市、县（市、区）人民政府", "加强对本行政区域内电动自行车管理工作的领导", "保障经费投入", ["推进综合治理"]⟩
theorem rule_0ad1a04685be_3 (x : Record) :
    review check_0ad1a04685be_3 x = .missing ↔ gap check_0ad1a04685be_3 x :=
  missing_iff check_0ad1a04685be_3 x
example : tests check_0ad1a04685be_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江门市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b62e18b699d
原文节选
第五条（节选）　电动自行车相关行业协会应当加强行业自律管理，建立健全行业规范，配合有关部门做好管理工作。
并列三项任务
-/
def check_0ad1a04685be_5 : Rule := ⟨"电动自行车相关行业协会", "加强行业自律管理", "建立健全行业规范", ["配合有关部门做好管理工作"]⟩
theorem rule_0ad1a04685be_5 (x : Record) :
    review check_0ad1a04685be_5 x = .missing ↔ gap check_0ad1a04685be_5 x :=
  missing_iff check_0ad1a04685be_5 x
example : tests check_0ad1a04685be_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
