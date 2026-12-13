import Std

/- 《苏州市档案条例》
苏州市人民代表大会常务委员会 · 索引公布日 2018-01-24，施行日 2018-03-01
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市档案条例»

/- 原文
第十四条　国家机构、社会团体、企业事业单位和其他组织的工作人员在职务活动中形成的列入归档范围的材料，应当收集齐全并整理，定期向本单位档案机构或者档案工作人员移交，集中管理，不得拒绝归档或者据为己有。
-/

/- 职务活动形成的归档材料。对工作人员在职务活动中形成并列入归档范围的材料，应当收集齐全并整理，定期向本单位档案机构或档案工作人员移交，集中管理，且不得拒绝归档或据为己有。 -/
def filingDutyCompliant
    (officialActivity withinScope collected arranged periodicInternalTransfer
     centrallyManaged refused privatelyRetained : Bool) : Bool :=
  !(officialActivity && withinScope) ||
    (collected && arranged && periodicInternalTransfer && centrallyManaged &&
      !refused && !privatelyRetained)

theorem privateRetentionViolatesFilingDuty
    (collected arranged periodicInternalTransfer centrallyManaged refused : Bool) :
    filingDutyCompliant true true collected arranged periodicInternalTransfer
      centrallyManaged refused true = false := by
  simp [filingDutyCompliant]

example : filingDutyCompliant true true true true true true false false = true := by decide
example : filingDutyCompliant true true true true false true false false = false := by decide

/- 原文
第十九条　重大事项承办、处置单位在制定实施计划时，应当同时制定档案工作方案，确定专门人员负责相关材料的收集、整理、归档和保管工作。
-/

/- 重大事项实施计划与档案工作安排。重大事项承办、处置单位制定实施计划时，应当同步制定档案工作方案，并明确由专门人员负责材料收集、整理、归档和保管。 -/
def majorEventArchivePlanningCompliant
    (makingImplementationPlan concurrentArchivePlan assignedCollection
     assignedArrangement assignedFiling assignedCustody : Bool) : Bool :=
  !makingImplementationPlan ||
    (concurrentArchivePlan && assignedCollection && assignedArrangement &&
      assignedFiling && assignedCustody)

theorem staffingCannotReplaceConcurrentPlan :
    majorEventArchivePlanningCompliant true false true true true true = false := by decide

example : majorEventArchivePlanningCompliant true true true true true true = true := by decide
example : majorEventArchivePlanningCompliant true true true true true false = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市档案条例»


/- 《苏州市档案条例》
苏州市人民代表大会常务委员会 · 索引公布日 2018-01-24，施行日 2018-03-01
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市档案条例».Extra2

/- 原文
第二条　本条例所称档案，是指国家机构、社会团体、企业事业单位和其他组织以及个人从事政治、军事、经济、教育、科学、技术、文化、卫生、宗教等活动直接形成的，对国家和社会有保存价值的各种文字、图表、声像、电子文件、实物等不同形式的历史记录。
-/

/- 档案定义。列举主体的活动直接形成且对国家和社会有保存价值的历史记录属于本条例所称档案，形式不限于纸质 -/
inductive RecordMedium where
  | text | chart | audiovisual | electronic | physicalObject | other

def isArchive (coveredOrigin directFormation preservationValue historicalRecord : Bool)
    (_ : RecordMedium) : Bool :=
  coveredOrigin && directFormation && preservationValue && historicalRecord

theorem qualifying_electronic_records_are_archives :
    isArchive true true true true .electronic = true := rfl

example : isArchive true true true true .physicalObject = true := rfl
example : isArchive true false true true .electronic = false := rfl
example : isArchive true true false true .text = false := rfl

/- 原文
第九条　国家机构、社会团体、企业事业单位和其他组织的档案机构或者档案工作人员集中统一管理本单位的档案工作，并对所属机构的档案工作进行监督和指导。
-/

/- 单位档案职责。单位档案机构或档案工作人员统一管理本单位档案工作，并监督、指导所属机构档案工作 -/
inductive UnitRelationship where
  | ownUnit | subordinate | unrelated

inductive ArchivesDuty where
  | centralizedManagement | supervision | guidance

def hasArchivesDuty (isArchivesOffice isArchivesStaff : Bool)
    (relation : UnitRelationship) (duty : ArchivesDuty) : Bool :=
  (isArchivesOffice || isArchivesStaff) &&
    match relation, duty with
    | .ownUnit, .centralizedManagement => true
    | .subordinate, .supervision => true
    | .subordinate, .guidance => true
    | _, _ => false

theorem archives_roles_have_unit_duties (office staff : Bool)
    (responsible : office = true ∨ staff = true) :
    hasArchivesDuty office staff .ownUnit .centralizedManagement = true ∧
    hasArchivesDuty office staff .subordinate .supervision = true ∧
    hasArchivesDuty office staff .subordinate .guidance = true := by
  rcases responsible with h | h
  · simp [hasArchivesDuty, h]
  · simp [hasArchivesDuty, h]

example : hasArchivesDuty false true .subordinate .guidance = true := rfl
example : hasArchivesDuty true false .unrelated .supervision = false := rfl

end LocalLaw.«江苏省».«苏州市».«苏州市档案条例».Extra2
