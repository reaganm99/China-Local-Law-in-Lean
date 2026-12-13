import Std

/- 《武汉市专利管理条例》
武汉市人民代表大会常务委员会 · 索引公布日 2021-02-25，施行日 2021-02-25
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e71ac6902cd
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市专利管理条例»

/- 原文
第四条　  市、区人民政府管理专利工作的部门按照各自的职责负责本行政区域内的专利管理工作，其他有关部门按规定的职责做好专利管理工作。
-/

/- 负责本行政区域专利管理的专利工作部门。市、区专利工作部门在本行政区域内按各自职责负责专利管理，其他有关部门按规定职责参与。 -/
inductive PatentManagementDepartment where
  | cityPatent | districtPatent | otherRelevant

inductive PatentManagementRole where
  | responsible | participating | outsideScope
  deriving DecidableEq

def patentManagementRole (department : PatentManagementDepartment)
    (inOwnJurisdiction prescribedDuty : Bool) : PatentManagementRole :=
  match department with
  | .cityPatent | .districtPatent =>
      if inOwnJurisdiction && prescribedDuty then .responsible else .outsideScope
  | .otherRelevant =>
      if prescribedDuty then .participating else .outsideScope

theorem districtPatentDepartmentManagesWithinJurisdiction :
    patentManagementRole .districtPatent true true = .responsible := rfl

example : patentManagementRole .cityPatent false true ≠ .responsible := by decide
example : patentManagementRole .otherRelevant true true = .participating := by decide

/- 原文
第六条　  市设立的专利保护鉴定委员会受市管理专利工作的部门、人民法院、仲裁委员会的委托或者当事人的请求，进行与专利保护范围有关的鉴定工作。
-/

/- 委员会鉴定事项及其提出方式。鉴定须涉及专利保护范围，分别识别三个委托主体及当事人请求。 -/
inductive PatentAssessmentReferral where
  | cityPatentDepartmentCommission | courtCommission | arbitrationCommission
  | partyRequest | other

def patentAssessmentApplies (referral : PatentAssessmentReferral)
    (concernsScopeOfProtection : Bool) : Bool :=
  match referral with
  | .cityPatentDepartmentCommission | .courtCommission | .arbitrationCommission | .partyRequest =>
      concernsScopeOfProtection
  | .other => false

theorem courtCommissionQualifiesForPatentAssessment :
    patentAssessmentApplies .courtCommission true = true := rfl

example : patentAssessmentApplies .partyRequest true = true := rfl
example : patentAssessmentApplies .courtCommission false = false := rfl
example : patentAssessmentApplies .other true = false := rfl

end LocalLaw.«湖北省».«武汉市».«武汉市专利管理条例»
