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
