import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《铜川市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e4e41390d15
原文节选
第九条（节选）　市、县（区）人民政府及其有关部门应当引进国医大师、全国名中医、岐黄学者等中医药高层次领军人才，加强本地中医药人才培育。
并列两项任务
-/
def check_f2ddba0326f9_9 : Rule := ⟨"市、县（区）人民政府及其有关部门", "引进国医大师、全国名中医、岐黄学者等中医药高层次领军人才", "加强本地中医药人才培育", []⟩
theorem rule_f2ddba0326f9_9 (x : Record) :
    review check_f2ddba0326f9_9 x = .missing ↔ gap check_f2ddba0326f9_9 x :=
  missing_iff check_f2ddba0326f9_9 x
example : tests check_f2ddba0326f9_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第五条（节选）　市人民代表大会及其常务委员会应当加强对本市立法工作的组织协调，发挥在本市立法工作中的主导作用。
并列两项任务
-/
def check_75f8636c416e_5 : Rule := ⟨"市人民代表大会及其常务委员会", "加强对本市立法工作的组织协调", "发挥在本市立法工作中的主导作用", []⟩
theorem rule_75f8636c416e_5 (x : Record) :
    review check_75f8636c416e_5 x = .missing ↔ gap check_75f8636c416e_5 x :=
  missing_iff check_75f8636c416e_5 x
example : tests check_75f8636c416e_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铜川市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd656c2a13830
原文节选
第十一条（节选）　市、县（区）人民政府应当优化热源点规划布局，推动热电联产富余热能覆盖范围合理延伸；
并列两项任务
-/
def check_4b13ea9cd0e2_11 : Rule := ⟨"市、县（区）人民政府", "优化热源点规划布局", "推动热电联产富余热能覆盖范围合理延伸", []⟩
theorem rule_4b13ea9cd0e2_11 (x : Record) :
    review check_4b13ea9cd0e2_11 x = .missing ↔ gap check_4b13ea9cd0e2_11 x :=
  missing_iff check_4b13ea9cd0e2_11 x
example : tests check_4b13ea9cd0e2_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铜川市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348e3feb67dab
原文节选
第十四条（节选）　市、县（区）水行政主管部门应当加强对河道管理范围内建设项目的监督，及时纠正和查处违反河道管理的行为。
并列两项任务
-/
def check_a8855950f0cf_14 : Rule := ⟨"市、县（区）水行政主管部门", "加强对河道管理范围内建设项目的监督", "及时纠正和查处违反河道管理的行为", []⟩
theorem rule_a8855950f0cf_14 (x : Record) :
    review check_a8855950f0cf_14 x = .missing ↔ gap check_a8855950f0cf_14 x :=
  missing_iff check_a8855950f0cf_14 x
example : tests check_a8855950f0cf_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铜川市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348e3feb67dab
原文节选
第二十八条（节选）　水行政主管部门与生态环境行政主管部门应当运用信息化手段对河道水质实施动态监测，定期公布监测结果。
并列两项任务
-/
def check_a8855950f0cf_28 : Rule := ⟨"水行政主管部门与生态环境行政主管部门", "运用信息化手段对河道水质实施动态监测", "定期公布监测结果", []⟩
theorem rule_a8855950f0cf_28 (x : Record) :
    review check_a8855950f0cf_28 x = .missing ↔ gap check_a8855950f0cf_28 x :=
  missing_iff check_a8855950f0cf_28 x
example : tests check_a8855950f0cf_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铜川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6478bd34be9
原文节选
第七条（节选）　市、县（区）人民政府应当加强人才队伍建设，支持海绵城市科学技术研究，推广应用先进的技术、工艺、设备和材料，鼓励单位和个人参与海绵城市建设。
并列四项任务
-/
def check_68bf4bd9a833_7 : Rule := ⟨"市、县（区）人民政府", "加强人才队伍建设", "支持海绵城市科学技术研究", ["推广应用先进的技术、工艺、设备和材料", "鼓励单位和个人参与海绵城市建设"]⟩
theorem rule_68bf4bd9a833_7 (x : Record) :
    review check_68bf4bd9a833_7 x = .missing ↔ gap check_68bf4bd9a833_7 x :=
  missing_iff check_68bf4bd9a833_7 x
example : tests check_68bf4bd9a833_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第六条（节选）　市、县（区）人民政府应当加强对生活垃圾分类工作的组织领导，建立健全协调机制，制定年度实施方案。
并列三项任务
-/
def check_b3e9e3a88205_6 : Rule := ⟨"市、县（区）人民政府", "加强对生活垃圾分类工作的组织领导", "建立健全协调机制", ["制定年度实施方案"]⟩
theorem rule_b3e9e3a88205_6 (x : Record) :
    review check_b3e9e3a88205_6 x = .missing ↔ gap check_b3e9e3a88205_6 x :=
  missing_iff check_b3e9e3a88205_6 x
example : tests check_b3e9e3a88205_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第十条（节选）　单位、家庭和个人应当遵守生活垃圾分类管理的有关规定，依法履行源头减量和分类投放义务。
并列两项任务
-/
def check_b3e9e3a88205_10 : Rule := ⟨"单位、家庭和个人", "遵守生活垃圾分类管理的有关规定", "依法履行源头减量和分类投放义务", []⟩
theorem rule_b3e9e3a88205_10 (x : Record) :
    review check_b3e9e3a88205_10 x = .missing ↔ gap check_b3e9e3a88205_10 x :=
  missing_iff check_b3e9e3a88205_10 x
example : tests check_b3e9e3a88205_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第二十二条（节选）　市、县（区）人民政府应当建立涵盖生产、流通、消费等领域的生活垃圾源头减量工作机制，制定激励措施，引导、鼓励单位和个人参与生活垃圾减量工作。
并列三项任务
-/
def check_b3e9e3a88205_22 : Rule := ⟨"市、县（区）人民政府", "建立涵盖生产、流通、消费等领域的生活垃圾源头减量工作机制", "制定激励措施", ["引导、鼓励单位和个人参与生活垃圾减量工作"]⟩
theorem rule_b3e9e3a88205_22 (x : Record) :
    review check_b3e9e3a88205_22 x = .missing ↔ gap check_b3e9e3a88205_22 x :=
  missing_iff check_b3e9e3a88205_22 x
example : tests check_b3e9e3a88205_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第二十三条（节选）　农业农村、商务、市场监督管理等主管部门应当加强对果蔬生产基地、超市、农贸市场等的管理，推进净菜上市、洁净农副产品进城。
并列两项任务
-/
def check_b3e9e3a88205_23 : Rule := ⟨"农业农村、商务、市场监督管理等主管部门", "加强对果蔬生产基地、超市、农贸市场等的管理", "推进净菜上市、洁净农副产品进城", []⟩
theorem rule_b3e9e3a88205_23 (x : Record) :
    review check_b3e9e3a88205_23 x = .missing ↔ gap check_b3e9e3a88205_23 x :=
  missing_iff check_b3e9e3a88205_23 x
example : tests check_b3e9e3a88205_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铜川市耀州窑陶瓷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a16154000d23ad
原文节选
第十条（节选）　市、县（区）人民政府及其有关部门应当加强耀州窑陶瓷相关知识产权保护工作，依法保护传统工艺美术技艺、创新性工艺和设计等方面的商业秘密、知识产权。
并列两项任务
-/
def check_5f837c21fe33_10 : Rule := ⟨"市、县（区）人民政府及其有关部门", "加强耀州窑陶瓷相关知识产权保护工作", "依法保护传统工艺美术技艺、创新性工艺和设计等方面的商业秘密、知识产权", []⟩
theorem rule_5f837c21fe33_10 (x : Record) :
    review check_5f837c21fe33_10 x = .missing ↔ gap check_5f837c21fe33_10 x :=
  missing_iff check_5f837c21fe33_10 x
example : tests check_5f837c21fe33_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铜川市耀州窑陶瓷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a16154000d23ad
原文节选
第十九条（节选）　商务、经济合作、市场监督管理等部门应当引导和支持耀州窑陶瓷电子商务发展，培育和推广陶瓷新零售、直播电商等新业态，规范耀州窑陶瓷产品线上经营。
并列三项任务
-/
def check_5f837c21fe33_19 : Rule := ⟨"商务、经济合作、市场监督管理等部门", "引导和支持耀州窑陶瓷电子商务发展", "培育和推广陶瓷新零售、直播电商等新业态", ["规范耀州窑陶瓷产品线上经营"]⟩
theorem rule_5f837c21fe33_19 (x : Record) :
    review check_5f837c21fe33_19 x = .missing ↔ gap check_5f837c21fe33_19 x :=
  missing_iff check_5f837c21fe33_19 x
example : tests check_5f837c21fe33_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文节选
第十五条（节选）　市、区（县）人民政府文物行政主管部门应当加强对照金革命旧址保护的日常监管，采取网络监控、无人机巡视、人员巡查等方式对保护状况进行监测。
并列两项任务
-/
def check_0b59817a509b_15 : Rule := ⟨"市、区（县）人民政府文物行政主管部门", "加强对照金革命旧址保护的日常监管", "采取网络监控、无人机巡视、人员巡查等方式对保护状况进行监测", []⟩
theorem rule_0b59817a509b_15 (x : Record) :
    review check_0b59817a509b_15 x = .missing ↔ gap check_0b59817a509b_15 x :=
  missing_iff check_0b59817a509b_15 x
example : tests check_0b59817a509b_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
