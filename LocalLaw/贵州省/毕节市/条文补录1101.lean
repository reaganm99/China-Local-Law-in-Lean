import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《毕节市多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf12d25cf03c4
原文节选
第十九条（节选）　人民法院应当建立健全诉调对接机制，推动诉讼与行政机关、仲裁机构、人民调解组织、行业调解组织等具有调解职能的组织协调配合，加强对调解组织的业务指导。
并列三项任务
-/
def check_8818c79ee13a_19 : Rule := ⟨"人民法院", "建立健全诉调对接机制", "推动诉讼与行政机关、仲裁机构、人民调解组织、行业调解组织等具有调解职能的组织协调配合", ["加强对调解组织的业务指导"]⟩
theorem rule_8818c79ee13a_19 (x : Record) :
    review check_8818c79ee13a_19 x = .missing ↔ gap check_8818c79ee13a_19 x :=
  missing_iff check_8818c79ee13a_19 x
example : tests check_8818c79ee13a_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《毕节市多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf12d25cf03c4
原文节选
第二十八条（节选）　有关国家机关、人民团体和社会组织应当建立和完善调解员培训机制，定期组织业务培训，提高职业道德水平，推动调解员专业化建设。
并列四项任务
-/
def check_8818c79ee13a_28 : Rule := ⟨"有关国家机关、人民团体和社会组织", "建立和完善调解员培训机制", "定期组织业务培训", ["提高职业道德水平", "推动调解员专业化建设"]⟩
theorem rule_8818c79ee13a_28 (x : Record) :
    review check_8818c79ee13a_28 x = .missing ↔ gap check_8818c79ee13a_28 x :=
  missing_iff check_8818c79ee13a_28 x
example : tests check_8818c79ee13a_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《毕节市百里杜鹃风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c
原文节选
第五条（节选）　市人民政府应当加强对风景名胜区保护管理工作的领导，建立协调机制，统筹解决风景名胜区保护管理工作中的重大问题；
并列三项任务
-/
def check_8682d7e20e7c_5 : Rule := ⟨"市人民政府", "加强对风景名胜区保护管理工作的领导", "建立协调机制", ["统筹解决风景名胜区保护管理工作中的重大问题"]⟩
theorem rule_8682d7e20e7c_5 (x : Record) :
    review check_8682d7e20e7c_5 x = .missing ↔ gap check_8682d7e20e7c_5 x :=
  missing_iff check_8682d7e20e7c_5 x
example : tests check_8682d7e20e7c_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
