import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《黑河市寒区试车产业服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0076400452bf
原文节选
第九条（节选）　市、县（市、区）人民政府应当公开寒区试车产业发展规划和试车场地建设项目名录，吸引更多社会资本参与寒区试车产业发展。
并列两项任务
-/
def check_886aef6abb1e_9 : Rule := ⟨"市、县（市、区）人民政府", "公开寒区试车产业发展规划和试车场地建设项目名录", "吸引更多社会资本参与寒区试车产业发展", []⟩
theorem rule_886aef6abb1e_9 (x : Record) :
    review check_886aef6abb1e_9 x = .missing ↔ gap check_886aef6abb1e_9 x :=
  missing_iff check_886aef6abb1e_9 x
example : tests check_886aef6abb1e_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑河市寒区试车产业服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0076400452bf
原文节选
第二十八条（节选）　试车单位、试车服务机构应当强化试车人员安全教育和管理，遵守道路交通、边境管理等有关法律法规。
并列两项任务
-/
def check_886aef6abb1e_28 : Rule := ⟨"试车单位、试车服务机构", "强化试车人员安全教育和管理", "遵守道路交通、边境管理等有关法律法规", []⟩
theorem rule_886aef6abb1e_28 (x : Record) :
    review check_886aef6abb1e_28 x = .missing ↔ gap check_886aef6abb1e_28 x :=
  missing_iff check_886aef6abb1e_28 x
example : tests check_886aef6abb1e_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第五条（节选）　市、县（市、区）人民政府应当实行城市数字化管理，建立市容环境卫生管理信息共享机制，推进公安、卫生、环境保护、交通运输、市场监督等部门公共数据互联互通和开放共享。
并列三项任务
-/
def check_0667f4dd3dec_5 : Rule := ⟨"市、县（市、区）人民政府", "实行城市数字化管理", "建立市容环境卫生管理信息共享机制", ["推进公安、卫生、环境保护、交通运输、市场监督等部门公共数据互联互通和开放共享"]⟩
theorem rule_0667f4dd3dec_5 (x : Record) :
    review check_0667f4dd3dec_5 x = .missing ↔ gap check_0667f4dd3dec_5 x :=
  missing_iff check_0667f4dd3dec_5 x
example : tests check_0667f4dd3dec_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当制定文明行为促进工作措施，建设完善相关公共服务设施，明确部门职责分工。
并列三项任务
-/
def check_b6d9d8eb846f_28 : Rule := ⟨"市、县（市、区）人民政府", "制定文明行为促进工作措施", "建设完善相关公共服务设施", ["明确部门职责分工"]⟩
theorem rule_b6d9d8eb846f_28 (x : Record) :
    review check_b6d9d8eb846f_28 x = .missing ↔ gap check_b6d9d8eb846f_28 x :=
  missing_iff check_b6d9d8eb846f_28 x
example : tests check_b6d9d8eb846f_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb
原文节选
第二十九条（节选）　市、县（市、区）精神文明建设指导委员会办公室以及有关部门应当完善文明行为促进的相关工作制度和机制，组织开展文明实践活动，促进全社会文明行为习惯的养成。
并列三项任务
-/
def check_b6d9d8eb846f_29 : Rule := ⟨"市、县（市、区）精神文明建设指导委员会办公室以及有关部门", "完善文明行为促进的相关工作制度和机制", "组织开展文明实践活动", ["促进全社会文明行为习惯的养成"]⟩
theorem rule_b6d9d8eb846f_29 (x : Record) :
    review check_b6d9d8eb846f_29 x = .missing ↔ gap check_b6d9d8eb846f_29 x :=
  missing_iff check_b6d9d8eb846f_29 x
example : tests check_b6d9d8eb846f_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑河市网格化管理服务条例》
https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda
原文节选
第四条（节选）　工会、共青团、妇联等人民团体应当发挥职能作用，协助做好网格化管理服务工作。
并列两项任务
-/
def check_0b076f2f1946_4 : Rule := ⟨"工会、共青团、妇联等人民团体", "发挥职能作用", "协助做好网格化管理服务工作", []⟩
theorem rule_0b076f2f1946_4 (x : Record) :
    review check_0b076f2f1946_4 x = .missing ↔ gap check_0b076f2f1946_4 x :=
  missing_iff check_0b076f2f1946_4 x
example : tests check_0b076f2f1946_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑河市网格化管理服务条例》
https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当加强网格化管理服务信息平台建设，完善使用功能，推动网格化管理服务有序高效运行。
并列三项任务
-/
def check_0b076f2f1946_24 : Rule := ⟨"市、县（市、区）人民政府", "加强网格化管理服务信息平台建设", "完善使用功能", ["推动网格化管理服务有序高效运行"]⟩
theorem rule_0b076f2f1946_24 (x : Record) :
    review check_0b076f2f1946_24 x = .missing ↔ gap check_0b076f2f1946_24 x :=
  missing_iff check_0b076f2f1946_24 x
example : tests check_0b076f2f1946_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑河市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a3313c9b04af
原文节选
第六条（节选）　市、县（市、区）人民政府应当建立饮用水水源生态保护补偿机制，保护和改善水源保护区的生态环境，提高水源水体自净能力。
并列三项任务
-/
def check_a86f8e2c5bfa_6 : Rule := ⟨"市、县（市、区）人民政府", "建立饮用水水源生态保护补偿机制", "保护和改善水源保护区的生态环境", ["提高水源水体自净能力"]⟩
theorem rule_a86f8e2c5bfa_6 (x : Record) :
    review check_a86f8e2c5bfa_6 x = .missing ↔ gap check_a86f8e2c5bfa_6 x :=
  missing_iff check_a86f8e2c5bfa_6 x
example : tests check_a86f8e2c5bfa_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
