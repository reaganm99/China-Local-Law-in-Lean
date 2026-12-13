import Std

/- 《临汾市文物建筑消防安全管理条例》
临汾市人民代表大会常务委员会 · 索引公布日 2024-04-10，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
-/

namespace LocalLaw.«山西省».«临汾市».«临汾市文物建筑消防安全管理条例»

/- 原文
第十四条　管理机构的法定代表人或者主要负责人为文物建筑消防安全责任人，私人所有的文物建筑，其所有人或者管理使用人依法履行消防安全责任人职责。
-/

/- 消防安全责任人职责的主体。管理机构法定代表人或主要负责人为责任人，私人所有时所有人或管理使用人依法履责 -/
def institutionResponsiblePerson (legalRepresentative principalOfficer : Bool) : Bool :=
  legalRepresentative || principalOfficer

def privateResponsiblePerson (privatelyOwned owner managingUser : Bool) : Bool :=
  privatelyOwned && (owner || managingUser)

theorem privateManagingUserPerformsDuties (owner : Bool) :
    privateResponsiblePerson true owner true = true := by
  cases owner <;> decide

example : institutionResponsiblePerson false true = true := by decide
example : privateResponsiblePerson true false false = false := by decide
example : privateResponsiblePerson false true true = false := by decide

/- 原文
第四十七条　管理机构不履行本条例相关规定的，责令限期改正；逾期不改正的，由本级文物行政主管部门对其直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/- 限期改正和处分。管理机构不履行规定时责令限期改正，逾期不改正时由本级文物行政主管部门依法处分直接负责人员 -/
def isCorrectionOrdered (institutionNoncompliance : Bool) : Bool :=
  institutionNoncompliance

def qualifiesForDiscipline (institutionNoncompliance overdueUncorrected
    directlyResponsibleSupervisor otherDirectlyResponsiblePerson : Bool) : Bool :=
  isCorrectionOrdered institutionNoncompliance && overdueUncorrected &&
    (directlyResponsibleSupervisor || otherDirectlyResponsiblePerson)

theorem bothDirectlyResponsibleRolesQualify :
    qualifiesForDiscipline true true true false = true ∧
    qualifiesForDiscipline true true false true = true := by decide

example : isCorrectionOrdered true = true := by decide
example : qualifiesForDiscipline true false true false = false := by decide
example : qualifiesForDiscipline true true false false = false := by decide

end LocalLaw.«山西省».«临汾市».«临汾市文物建筑消防安全管理条例»
