import Std

/- 《江苏省财会监督条例》
江苏省人民代表大会常务委员会 · 索引公布日 2026-01-20，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
-/

namespace LocalLaw.«江苏省».«本级».«江苏省财会监督条例»

/- 原文
第二十七条　因与检查调查事项有关的数据、资料、实物等灭失、损毁，无法实施财会监督的，经部门负责人批准，财政部门、有关部门可以终止检查调查程序，并依照法律、法规的规定处理。
-/

/- 财会监督检查调查程序终止。与检查调查事项有关的数据、资料或实物等灭失、损毁，因而无法实施财会监督，且经部门负责人批准的，可以终止检查调查程序，并依法处理。 -/
def mayTerminateInvestigation
    (relatedMaterialLostOrDamaged preventsSupervision headApproval : Bool) : Bool :=
  relatedMaterialLostOrDamaged && preventsSupervision && headApproval

theorem terminationStillRequiresDepartmentHeadApproval (headApproval : Bool) :
    mayTerminateInvestigation true true headApproval = headApproval := by
  simp [mayTerminateInvestigation]

example : mayTerminateInvestigation true true true = true := by decide
example : mayTerminateInvestigation true true false = false := by decide
example : mayTerminateInvestigation true false true = false := by decide

/- 原文
第三十四条　财政部门、有关部门应当建立健全财政、财务、会计活动投诉、举报处理机制。对属于本部门职责范围的投诉、举报，应当受理并在规定时限内办理；对不属于本部门职责范围的投诉、举报，告知投诉人、举报人向有权处理的部门反映或者移交有权处理的部门处理。投诉、举报事项已经进入司法程序、行政复议程序、仲裁程序的，按照国家和省有关规定予以处理。
-/

/- 财政、财务、会计活动投诉举报的处理分支。事项已进入司法、行政复议或仲裁程序的，按国家和省有关规定处理。其余事项属于本部门职责的，应受理并按时办理，超出职责的则告知向有权部门反映或者移交。 -/
inductive ComplaintHandling where
  | acceptAndHandleInTime
  | directToCompetentDepartmentOrTransfer
  | followNationalAndProvincialRules
  deriving DecidableEq

def complaintHandling (inExistingProceeding withinDepartmentDuties : Bool) :
    ComplaintHandling :=
  if inExistingProceeding then .followNationalAndProvincialRules
  else if withinDepartmentDuties then .acceptAndHandleInTime
  else .directToCompetentDepartmentOrTransfer

theorem existingProceedingUsesApplicableRules (withinDepartmentDuties : Bool) :
    complaintHandling true withinDepartmentDuties = .followNationalAndProvincialRules := by
  rfl

example : complaintHandling false true = .acceptAndHandleInTime := by decide
example : complaintHandling false false = .directToCompetentDepartmentOrTransfer := by decide
example : complaintHandling true true ≠ .acceptAndHandleInTime := by decide

end LocalLaw.«江苏省».«本级».«江苏省财会监督条例»
