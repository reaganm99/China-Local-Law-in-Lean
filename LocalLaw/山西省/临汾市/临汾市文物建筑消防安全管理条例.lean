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


/- 《临汾市文物建筑消防安全管理条例》
临汾市人民代表大会常务委员会 · 索引公布日 2024-04-10，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
-/

namespace LocalLaw.«山西省».«临汾市».«临汾市文物建筑消防安全管理条例».Extra16

/- 原文
第十六条　田野文物等无使用人的文物建筑，由县（市、区）人民政府配备的专职人员或者聘请的文物保护员在本级文物行政主管部门的指导下，组织实施该文物建筑的日常消防安全管理工作。
-/

/- 无使用人文物建筑消防管理。县级政府配备的专职人员或聘请的文保员，在同级文物部门指导下组织日常消防安全管理。 -/
def unoccupiedHeritageFireManagement (hasUser appointedStaff hiredConservationWorker
    sameLevelHeritageGuidance managesDaily : Bool) : Bool :=
  hasUser || ((appointedStaff || hiredConservationWorker) && sameLevelHeritageGuidance && managesDaily)

theorem unoccupiedHeritageFireManagementIff (appointedStaff hiredConservationWorker
    sameLevelHeritageGuidance managesDaily : Bool) :
    unoccupiedHeritageFireManagement false appointedStaff hiredConservationWorker
      sameLevelHeritageGuidance managesDaily = true ↔
    (appointedStaff = true ∨ hiredConservationWorker = true) ∧ sameLevelHeritageGuidance = true ∧
    managesDaily = true := by
  simp [unoccupiedHeritageFireManagement, Bool.and_eq_true, Bool.or_eq_true, and_assoc]

example : unoccupiedHeritageFireManagement false false true true true = true := by decide
example : unoccupiedHeritageFireManagement false false true false true = false := by decide

/- 原文
第二十四条　管理机构应当严格控制文物建筑使用易燃、可燃装饰装修材料，确需使用时应当符合文物保护要求和相关消防安全技术标准，并进行阻燃处理。
-/

/- 材料使用限制。管理机构严格控制相关材料；确需使用时须满足文保要求、消防技术标准及阻燃处理要求。 -/
def heritageMaterialCompliance (usesRegulatedMaterial strictlyControlled necessary heritageCompliant
    fireStandardCompliant flameRetardantTreatment : Bool) : Bool :=
  strictlyControlled && (!usesRegulatedMaterial ||
    (necessary && heritageCompliant && fireStandardCompliant && flameRetardantTreatment))

theorem flammableMaterialRequirements (strictlyControlled necessary heritageCompliant
    fireStandardCompliant flameRetardantTreatment : Bool) :
    heritageMaterialCompliance true strictlyControlled necessary heritageCompliant
      fireStandardCompliant flameRetardantTreatment = true ↔
    strictlyControlled = true ∧ necessary = true ∧ heritageCompliant = true ∧
    fireStandardCompliant = true ∧ flameRetardantTreatment = true := by
  simp [heritageMaterialCompliance, Bool.and_eq_true, and_assoc]

example : heritageMaterialCompliance true true true true true true = true := by decide
example : heritageMaterialCompliance true true true true true false = false := by decide

end LocalLaw.«山西省».«临汾市».«临汾市文物建筑消防安全管理条例».Extra16
