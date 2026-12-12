import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第十条（节选）　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在地方立法工作中的主导作用。
并列两项任务
-/
def check_90be3d8a3bbb_10 : Rule := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调", "发挥在地方立法工作中的主导作用", []⟩
theorem rule_90be3d8a3bbb_10 (x : Record) :
    review check_90be3d8a3bbb_10 x = .missing ↔ gap check_90be3d8a3bbb_10 x :=
  missing_iff check_90be3d8a3bbb_10 x
example : tests check_90be3d8a3bbb_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《佳木斯市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288
原文节选
第八条（节选）　市、县（市、区）人民政府应当加强市容和环境卫生法律、法规和科学知识的宣传，提高公民自觉维护市容和环境卫生的意识。
并列两项任务
-/
def check_a084b2183d8e_8 : Rule := ⟨"市、县（市、区）人民政府", "加强市容和环境卫生法律、法规和科学知识的宣传", "提高公民自觉维护市容和环境卫生的意识", []⟩
theorem rule_a084b2183d8e_8 (x : Record) :
    review check_a084b2183d8e_8 x = .missing ↔ gap check_a084b2183d8e_8 x :=
  missing_iff check_a084b2183d8e_8 x
example : tests check_a084b2183d8e_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《佳木斯市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288
原文节选
第十条（节选）　市、县（市、区）人民政府应当加强市容和环境卫生管理信息化建设，整合市容环境卫生行政主管部门与公安、生态环境、市场监督管理等部门的信息资源，建立信息共享和工作协作机制。
并列三项任务
-/
def check_a084b2183d8e_10 : Rule := ⟨"市、县（市、区）人民政府", "加强市容和环境卫生管理信息化建设", "整合市容环境卫生行政主管部门与公安、生态环境、市场监督管理等部门的信息资源", ["建立信息共享和工作协作机制"]⟩
theorem rule_a084b2183d8e_10 (x : Record) :
    review check_a084b2183d8e_10 x = .missing ↔ gap check_a084b2183d8e_10 x :=
  missing_iff check_a084b2183d8e_10 x
example : tests check_a084b2183d8e_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《佳木斯市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4010a032a33
原文节选
第八条（节选）　市、县（市、区）人民政府应当引进和培养城市绿化人才，建设绿化专家团队和人才梯队。
并列两项任务
-/
def check_ef3f9f89286a_8 : Rule := ⟨"市、县（市、区）人民政府", "引进和培养城市绿化人才", "建设绿化专家团队和人才梯队", []⟩
theorem rule_ef3f9f89286a_8 (x : Record) :
    review check_ef3f9f89286a_8 x = .missing ↔ gap check_ef3f9f89286a_8 x :=
  missing_iff check_ef3f9f89286a_8 x
example : tests check_ef3f9f89286a_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《佳木斯市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4010a032a33
原文节选
第二十五条（节选）　城市绿化行政主管部门应当制定城市绿地养护管理有关标准和技术规范，并组织实施；
并列两项任务
-/
def check_ef3f9f89286a_25 : Rule := ⟨"城市绿化行政主管部门", "制定城市绿地养护管理有关标准和技术规范", "并组织实施", []⟩
theorem rule_ef3f9f89286a_25 (x : Record) :
    review check_ef3f9f89286a_25 x = .missing ↔ gap check_ef3f9f89286a_25 x :=
  missing_iff check_ef3f9f89286a_25 x
example : tests check_ef3f9f89286a_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《佳木斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be30bd3123a01
原文节选
第二十条（节选）　市、县（市、区）人民政府应当制定文明行为促进工作措施，建设完善相关公共服务设施，明确部门职责分工，建立考评机制。
并列四项任务
-/
def check_13543cb89a2a_20 : Rule := ⟨"市、县（市、区）人民政府", "制定文明行为促进工作措施", "建设完善相关公共服务设施", ["明确部门职责分工", "建立考评机制"]⟩
theorem rule_13543cb89a2a_20 (x : Record) :
    review check_13543cb89a2a_20 x = .missing ↔ gap check_13543cb89a2a_20 x :=
  missing_iff check_13543cb89a2a_20 x
example : tests check_13543cb89a2a_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《佳木斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be30bd3123a01
原文节选
第二十一条（节选）　市、县（市、区）精神文明建设指导委员会办事机构以及有关部门应当完善文明行为促进的相关工作制度和机制，组织开展文明实践活动，促进文明行为习惯养成。
并列三项任务
-/
def check_13543cb89a2a_21 : Rule := ⟨"市、县（市、区）精神文明建设指导委员会办事机构以及有关部门", "完善文明行为促进的相关工作制度和机制", "组织开展文明实践活动", ["促进文明行为习惯养成"]⟩
theorem rule_13543cb89a2a_21 (x : Record) :
    review check_13543cb89a2a_21 x = .missing ↔ gap check_13543cb89a2a_21 x :=
  missing_iff check_13543cb89a2a_21 x
example : tests check_13543cb89a2a_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《佳木斯市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731
原文节选
第十条（节选）　县（市、区）人民政府应当定期组织红色文化资源管理部门在各自职权范围内开展红色文化资源普查和专项调查，建立红色文化资源档案和数据库。
并列两项任务
-/
def check_1215724c5a0a_10 : Rule := ⟨"县（市、区）人民政府", "定期组织红色文化资源管理部门在各自职权范围内开展红色文化资源普查和专项调查", "建立红色文化资源档案和数据库", []⟩
theorem rule_1215724c5a0a_10 (x : Record) :
    review check_1215724c5a0a_10 x = .missing ↔ gap check_1215724c5a0a_10 x :=
  missing_iff check_1215724c5a0a_10 x
example : tests check_1215724c5a0a_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
