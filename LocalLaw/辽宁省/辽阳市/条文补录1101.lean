import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《辽阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164833b538a0185
原文节选
第四条（节选）　市、县（市）区人民政府应当整合资源、完善功能，建立数字化联网互通的诉求受理、大数据分析和综合考核等平台，强化信息收集、协调调度、督察考评等职能。
并列三项任务
-/
def check_f0533ce8fba7_4 : Rule := ⟨"市、县（市）区人民政府", "整合资源、完善功能", "建立数字化联网互通的诉求受理、大数据分析和综合考核等平台", ["强化信息收集、协调调度、督察考评等职能"]⟩
theorem rule_f0533ce8fba7_4 (x : Record) :
    review check_f0533ce8fba7_4 x = .missing ↔ gap check_f0533ce8fba7_4 x :=
  missing_iff check_f0533ce8fba7_4 x
example : tests check_f0533ce8fba7_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164833b538a0185
原文节选
第十八条（节选）　市、县（市）区人民政府应当建立营商环境投诉、举报制度，建立完善投诉查处机制。
并列两项任务
-/
def check_f0533ce8fba7_18 : Rule := ⟨"市、县（市）区人民政府", "建立营商环境投诉、举报制度", "建立完善投诉查处机制", []⟩
theorem rule_f0533ce8fba7_18 (x : Record) :
    review check_f0533ce8fba7_18 x = .missing ↔ gap check_f0533ce8fba7_18 x :=
  missing_iff check_f0533ce8fba7_18 x
example : tests check_f0533ce8fba7_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文节选
第七条（节选）　城市化管理地区的居民委员会、村民委员会应当制定维护城市市容和环境卫生公约，参与城市市容和环境卫生治理工作，维护整洁、优美、文明的宜居环境。
并列三项任务
-/
def check_3e34c64940f9_7 : Rule := ⟨"城市化管理地区的居民委员会、村民委员会", "制定维护城市市容和环境卫生公约", "参与城市市容和环境卫生治理工作", ["维护整洁、优美、文明的宜居环境"]⟩
theorem rule_3e34c64940f9_7 (x : Record) :
    review check_3e34c64940f9_7 x = .missing ↔ gap check_3e34c64940f9_7 x :=
  missing_iff check_3e34c64940f9_7 x
example : tests check_3e34c64940f9_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽阳市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818196d399360196f25fad1e10f9
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当建立健全旅游综合协调机制、联合执法机制、旅游投诉处理工作机制，统筹规范旅游市场秩序。
并列两项任务
-/
def check_a1555adecda5_21 : Rule := ⟨"市、县（市、区）人民政府", "建立健全旅游综合协调机制、联合执法机制、旅游投诉处理工作机制", "统筹规范旅游市场秩序", []⟩
theorem rule_a1555adecda5_21 (x : Record) :
    review check_a1555adecda5_21 x = .missing ↔ gap check_a1555adecda5_21 x :=
  missing_iff check_a1555adecda5_21 x
example : tests check_a1555adecda5_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
原文节选
第十二条（节选）　市、县（市、区）人民政府应当鼓励民营经济组织加大研发投入，开展关键核心技术攻关，加快转型升级，培育一批民营科技领军企业，提升民营经济组织产品质量和竞争力。
并列五项任务
-/
def check_ff4d8589746a_12 : Rule := ⟨"市、县（市、区）人民政府", "鼓励民营经济组织加大研发投入", "开展关键核心技术攻关", ["加快转型升级", "培育一批民营科技领军企业", "提升民营经济组织产品质量和竞争力"]⟩
theorem rule_ff4d8589746a_12 (x : Record) :
    review check_ff4d8589746a_12 x = .missing ↔ gap check_ff4d8589746a_12 x :=
  missing_iff check_ff4d8589746a_12 x
example : tests check_ff4d8589746a_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
原文节选
第十三条（节选）　市、县（市、区）人民政府应当鼓励和支持民营经济组织开展数字化共性技术研发，参与数据中心、工业互联网等新型基础设施投资建设和应用创新。
并列两项任务
-/
def check_ff4d8589746a_13 : Rule := ⟨"市、县（市、区）人民政府", "鼓励和支持民营经济组织开展数字化共性技术研发", "参与数据中心、工业互联网等新型基础设施投资建设和应用创新", []⟩
theorem rule_ff4d8589746a_13 (x : Record) :
    review check_ff4d8589746a_13 x = .missing ↔ gap check_ff4d8589746a_13 x :=
  missing_iff check_ff4d8589746a_13 x
example : tests check_ff4d8589746a_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
原文节选
第二十五条（节选）　市、县（市、区）人民政府及其有关部门应当落实国家关于信用修复的相关规定，完善失信信息修复的条件、标准、流程等要素。
并列两项任务
-/
def check_ff4d8589746a_25 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "落实国家关于信用修复的相关规定", "完善失信信息修复的条件、标准、流程等要素", []⟩
theorem rule_ff4d8589746a_25 (x : Record) :
    review check_ff4d8589746a_25 x = .missing ↔ gap check_ff4d8589746a_25 x :=
  missing_iff check_ff4d8589746a_25 x
example : tests check_ff4d8589746a_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
原文节选
第十条（节选）　工会、共青团、妇联等组织应当发挥各自优势，推动全社会共同参与生活垃圾管理工作。
并列两项任务
-/
def check_83e6d764a761_10 : Rule := ⟨"工会、共青团、妇联等组织", "发挥各自优势", "推动全社会共同参与生活垃圾管理工作", []⟩
theorem rule_83e6d764a761_10 (x : Record) :
    review check_83e6d764a761_10 x = .missing ↔ gap check_83e6d764a761_10 x :=
  missing_iff check_83e6d764a761_10 x
example : tests check_83e6d764a761_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
