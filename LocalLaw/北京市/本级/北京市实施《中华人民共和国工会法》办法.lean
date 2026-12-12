import Std

/- 《北京市实施《中华人民共和国工会法》办法》
国家库镜像公布日 2026-03-27，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
-/

namespace LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国工会法》办法»

/- 原文 · 第二十六条
第二十六条　企业、事业单位、社会组织违反劳动法律法规规定，有下列侵犯职工劳动权益情形之一的，工会应当代表职工与其交涉，要求停止侵害，采取措施予以改正；单位应当予以研究处理，并在十五日内向工会作出书面答复；拒不改正的，工会有权提请人力资源社会保障、应急管理和卫生健康等部门依法处理：
（一）克扣、拖欠职工工资的；
（二）不提供劳动安全卫生设施、条件或者劳动安全卫生设施、条件不符合国家规定的；
（三）随意延长劳动时间的；
（四）不按照规定支付加班费的；
（五）未依法为职工缴纳社会保险费、住房公积金的；
（六）侵犯女职工、残疾职工或者未成年工特殊权益的；
（七）其他严重侵犯职工劳动权益的。
人力资源社会保障、应急管理和卫生健康等部门接到工会书面处理建议，应当依法作出处理，并自作出处理决定之日起十五个工作日内将处理结果书面告知工会。
-/

/-- 1 号「自作出处理决定之日起十五个工作日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft26 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, true => some (15 - (elapsed : Int))
  | _, _ => none

theorem notOverdue26 (elapsed : Nat) :
    ((∃ r : Int, daysLeft26 1 true elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 15) := by
  all_goals simp [daysLeft26] <;> omega

example : (daysLeft26 1 true 14, daysLeft26 1 true 15, daysLeft26 1 true 16, daysLeft26 1 false 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 原文 · 第五十一条
第五十一条　工会对违反本办法规定侵犯其合法权益的，有权提请人民政府或者有关部门予以处理，或者向人民法院提起诉讼。
人民政府或者有关部门接到工会提出的申请，应当依法作出处理，并自作出处理决定之日起十五个工作日内将处理结果书面告知工会。
-/

/-- 1 号「自作出处理决定之日起十五个工作日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft51 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, true => some (15 - (elapsed : Int))
  | _, _ => none

theorem notOverdue51 (elapsed : Nat) :
    ((∃ r : Int, daysLeft51 1 true elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 15) := by
  all_goals simp [daysLeft51] <;> omega

example : (daysLeft51 1 true 14, daysLeft51 1 true 15, daysLeft51 1 true 16, daysLeft51 1 false 15) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国工会法》办法»
