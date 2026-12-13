import Std

/- 《辽宁省实施《中华人民共和国气象法》办法》
辽宁省人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285a490319aa
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a490319aa
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国气象法》办法»

/- 原文
第十七条　布设人工影响天气作业固定站（点）和购置人工影响天气作业装备，由当地人民政府责成本级气象主管机构向省气象主管机构申报计划，经审查批准后组织实施。
-/

/- 计划申报与审批。当地政府责成本级气象主管机构向省气象主管机构申报，计划经审查批准后方组织实施 -/
def planImplementationPrerequisites
    (assignedLocally submittedToProvince approvedAfterReview : Bool) : Prop :=
  assignedLocally = true ∧ submittedToProvince = true ∧ approvedAfterReview = true

theorem submissionWithoutApprovalFailsPrerequisites :
    ¬ planImplementationPrerequisites true true false := by
  unfold planImplementationPrerequisites
  decide

example : planImplementationPrerequisites true true true := by
  unfold planImplementationPrerequisites
  decide

example : ¬ planImplementationPrerequisites true false true := by
  unfold planImplementationPrerequisites
  decide

/- 原文
第十八条　气象主管机构依法管理本行政区域内的雷电灾害防御工作。负责组织防雷装置的设计审核、施工监督和竣工验收，并会同有关部门定期组织防雷装置检测。
-/

/- 行政辖区与联合组织。气象主管机构依法履行辖区内职责，并会同有关部门定期组织检测 -/
def periodicJointOrganization (inJurisdiction periodic withRelevantDepartments : Bool) : Prop :=
  inJurisdiction = true ∧ periodic = true ∧ withRelevantDepartments = true

theorem periodicUnilateralOrganizationFailsJointRequirement :
    ¬ periodicJointOrganization true true false := by
  unfold periodicJointOrganization
  decide

example : periodicJointOrganization true true true := by
  unfold periodicJointOrganization
  decide

example : ¬ periodicJointOrganization true false true := by
  unfold periodicJointOrganization
  decide

end LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国气象法》办法»
