import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《定西市岷县当归产业保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908a0957028af
原文节选
第十四条（节选）　市、县人民政府有关部门应当组织对生产基地土壤、种子种苗、当归及其产品经常性开展检验检测，保障生产经营岷县当归及其产品符合质量要求。
并列两项任务
-/
def check_4ea9200a929a_14 : Rule := ⟨"市、县人民政府有关部门", "组织对生产基地土壤、种子种苗、当归及其产品经常性开展检验检测", "保障生产经营岷县当归及其产品符合质量要求", []⟩
theorem rule_4ea9200a929a_14 (x : Record) :
    review check_4ea9200a929a_14 x = .missing ↔ gap check_4ea9200a929a_14 x :=
  missing_iff check_4ea9200a929a_14 x
example : tests check_4ea9200a929a_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《定西市气象灾害防御若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b1ddd1748a0
原文节选
第十六条（节选）　市、县（区）气象主管机构应当加强对暴雨（雪）、冰雹和短时强降水等天气系统的分析研究，提升气象灾害防御能力。
并列两项任务
-/
def check_4ab5d237a6d7_16 : Rule := ⟨"市、县（区）气象主管机构", "加强对暴雨（雪）、冰雹和短时强降水等天气系统的分析研究", "提升气象灾害防御能力", []⟩
theorem rule_4ab5d237a6d7_16 (x : Record) :
    review check_4ab5d237a6d7_16 x = .missing ↔ gap check_4ab5d237a6d7_16 x :=
  missing_iff check_4ab5d237a6d7_16 x
example : tests check_4ab5d237a6d7_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《定西市气象灾害防御若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b1ddd1748a0
原文节选
第十七条（节选）　市、县（区）人民政府应当加强对人工影响天气工作的领导，建立统一的协调指挥和作业机制。
并列两项任务
-/
def check_4ab5d237a6d7_17 : Rule := ⟨"市、县（区）人民政府", "加强对人工影响天气工作的领导", "建立统一的协调指挥和作业机制", []⟩
theorem rule_4ab5d237a6d7_17 (x : Record) :
    review check_4ab5d237a6d7_17 x = .missing ↔ gap check_4ab5d237a6d7_17 x :=
  missing_iff check_4ab5d237a6d7_17 x
example : tests check_4ab5d237a6d7_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《定西市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cde38061a0a75
原文节选
第五条（节选）　市、县（区）人民政府应当建立健全红色资源保护传承信息共享、联席会议等工作协调机制，统筹协调解决红色资源保护传承工作中的重大问题。
并列两项任务
-/
def check_36b7e20ad8e0_5 : Rule := ⟨"市、县（区）人民政府", "建立健全红色资源保护传承信息共享、联席会议等工作协调机制", "统筹协调解决红色资源保护传承工作中的重大问题", []⟩
theorem rule_36b7e20ad8e0_5 (x : Record) :
    review check_36b7e20ad8e0_5 x = .missing ↔ gap check_36b7e20ad8e0_5 x :=
  missing_iff check_36b7e20ad8e0_5 x
example : tests check_36b7e20ad8e0_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《定西市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cde38061a0a75
原文节选
第十二条（节选）　市、县（区）红色资源行政主管部门应当组织开展红色资源的普查和专项调查工作，做好红色资源及其相关文献资料的收集、整理、认定、建档等工作，建立红色资源数据库。
并列三项任务
-/
def check_36b7e20ad8e0_12 : Rule := ⟨"市、县（区）红色资源行政主管部门", "组织开展红色资源的普查和专项调查工作", "做好红色资源及其相关文献资料的收集、整理、认定、建档等工作", ["建立红色资源数据库"]⟩
theorem rule_36b7e20ad8e0_12 (x : Record) :
    review check_36b7e20ad8e0_12 x = .missing ↔ gap check_36b7e20ad8e0_12 x :=
  missing_iff check_36b7e20ad8e0_12 x
example : tests check_36b7e20ad8e0_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
