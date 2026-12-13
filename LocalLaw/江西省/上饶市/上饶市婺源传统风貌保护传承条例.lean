import Std

/- 《上饶市婺源传统风貌保护传承条例》
上饶市人民代表大会常务委员会 · 索引公布日 2025-08-15，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0b3178a00e93
-/

namespace LocalLaw.«江西省».«上饶市».«上饶市婺源传统风貌保护传承条例»

/- 原文
第二十五条　国家机关及其工作人员在婺源传统风貌保护、传承及其监督管理工作中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/- 传统风貌保护传承工作的处分。国家机关及其工作人员在婺源传统风貌保护、传承及其监督管理工作中有列举行为之一且尚不构成犯罪时，对直接负责的主管人员和其他直接责任人员依法给予处分 -/
inductive ResponsibleRole where
  | directlyResponsibleSupervisor
  | otherDirectlyResponsiblePerson
  | otherPerson

def subjectToDiscipline
    (inCoveredWorkByStateOrganOrStaff abuseOfPower neglectOfDuty malpracticeForPersonalGain
     constitutesCrime : Bool) (role : ResponsibleRole) : Bool :=
  inCoveredWorkByStateOrganOrStaff &&
    (abuseOfPower || neglectOfDuty || malpracticeForPersonalGain) &&
    !constitutesCrime &&
    (match role with
     | .directlyResponsibleSupervisor | .otherDirectlyResponsiblePerson => true
     | .otherPerson => false)

theorem listedNoncriminalMisconductTriggersDisciplineForBothResponsibleRoles
    (abuseOfPower neglectOfDuty malpracticeForPersonalGain : Bool)
    (h : (abuseOfPower || neglectOfDuty || malpracticeForPersonalGain) = true) :
    subjectToDiscipline true abuseOfPower neglectOfDuty malpracticeForPersonalGain false
        .directlyResponsibleSupervisor = true ∧
    subjectToDiscipline true abuseOfPower neglectOfDuty malpracticeForPersonalGain false
        .otherDirectlyResponsiblePerson = true := by
  simp [subjectToDiscipline, h]

example : subjectToDiscipline true false true false false .otherDirectlyResponsiblePerson = true := by decide
example : subjectToDiscipline true false true false true .otherDirectlyResponsiblePerson = false := by decide
example : subjectToDiscipline true false true false false .otherPerson = false := by decide

end LocalLaw.«江西省».«上饶市».«上饶市婺源传统风貌保护传承条例»
