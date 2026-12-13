import Std

/- 《内蒙古自治区实施《中华人民共和国残疾人保障法》办法》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2026-07-29，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国残疾人保障法》办法»

/- 原文
第九条　旗县级以上人民政府和有关部门开展与残疾人权益相关的康复医疗、教育培训、劳动就业、文化体育、社会保障、无障碍环境建设等工作的监督、检查，应当吸收同级残疾人联合会参加。
-/

/- 残疾人权益工作监督检查。旗县级以上政府或者有关部门监督检查相关工作时，应吸收同级残疾人联合会参加。 -/
def participationRequired (countyOrAbove government relevantDepartment rightsWork supervision inspection : Bool) : Bool :=
  countyOrAbove && (government || relevantDepartment) && rightsWork && (supervision || inspection)

theorem federationParticipationForInspection :
    participationRequired true false true true false true = true := by decide

example : participationRequired true true false true true false = true := by decide
example : participationRequired true true false false true false = false := by decide
example : participationRequired false true false true true true = false := by decide

/- 原文
第三十七条　残疾人参加旗县级以上人民政府和有关部门组织的文化、体育活动，所在单位应当给予支持和帮助。在集训、演出、比赛、交流期间，残疾学生所在的学校应当为其提供便利，残疾职工所在单位不得扣减其工资和福利待遇。对无固定收入的残疾人，活动组织者应当给予补贴。
-/

/- 政府组织文化体育活动的补贴。残疾人参加旗县级以上政府或者有关部门组织的文化体育活动且无固定收入的，由活动组织者给予补贴。 -/
def subsidyRequired (countyOrAbove eligibleOrganizer culturalOrSports participantWithDisability fixedIncome : Bool) : Bool :=
  countyOrAbove && eligibleOrganizer && culturalOrSports && participantWithDisability && !fixedIncome

theorem organizerSubsidyForParticipant (fixedIncome : Bool) :
    subsidyRequired true true true true fixedIncome = !fixedIncome := by
  cases fixedIncome <;> decide

example : subsidyRequired true true true true false = true := by decide
example : subsidyRequired true true true true true = false := by decide
example : subsidyRequired true false true true false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国残疾人保障法》办法»
