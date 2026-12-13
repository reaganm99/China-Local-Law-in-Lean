import Std

/- 《洛阳市社会团体登记管理办法》
洛阳市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612846bc6805d7
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846bc6805d7
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市社会团体登记管理办法»

/- 原文
第三条　市、县（市、区）人民政府民政部门是本级人民政府的社会团体登记管理机关（以下简称登记管理机关）。
其他任何部门和单位无权审批登记、颁发社会团体证书。
-/

/- 同级社会团体登记机关。市、县级民政部门拥有登记审批和证书颁发权限。 -/
inductive RegistrationOffice where
  | cityCivilAffairs | countyLevelCivilAffairs | other
  deriving DecidableEq
def mayApproveRegistration : RegistrationOffice → Bool
  | .cityCivilAffairs | .countyLevelCivilAffairs => true
  | .other => false
def mayIssueCertificate (office : RegistrationOffice) : Bool :=
  mayApproveRegistration office
theorem otherUnitHasNoRegistrationAuthority :
    mayApproveRegistration .other = false ∧ mayIssueCertificate .other = false := by decide
example : mayApproveRegistration .cityCivilAffairs = true := by decide
example : mayIssueCertificate .countyLevelCivilAffairs = true := by decide
example : mayIssueCertificate .other = false := by decide

/- 原文
第四条　市、县（市、区）人民政府有关部门和市、县（市、区）人民政府授权的组织，是有关行业、学科或者业务范围内社会团体的业务主管单位（以下简称业务主管单位）。
-/

/- 本级业务主管单位资格。有关政府部门和本级政府授权组织须在相应行业、学科或业务范围内履职。 -/
def isSupervisingUnit (relevantDepartment authorizedOrganization withinScope : Bool) : Bool :=
  (relevantDepartment || authorizedOrganization) && withinScope
theorem authorizedOrganizationOutsideScope (department : Bool) :
    isSupervisingUnit department true false = false := by
  cases department <;> decide
example : isSupervisingUnit false true true = true := by decide
example : isSupervisingUnit false false true = false := by decide

/- 原文
第二十五条　业务主管单位的工作人员滥用职权、徇私舞弊、玩忽职守，依法给予行政处分。
-/

/- 行政处分触发条件。业务主管单位工作人员有滥用职权、徇私舞弊或玩忽职守之一，依法给予行政处分。 -/
def administrativeDisciplineRequired (staff abuse favoritism dereliction : Bool) : Bool :=
  staff && (abuse || favoritism || dereliction)
theorem derelictionTriggersAdministrativeDiscipline :
    administrativeDisciplineRequired true false false true = true := by decide
example : administrativeDisciplineRequired true false true false = true := by decide
example : administrativeDisciplineRequired true false false false = false := by decide

end LocalLaw.«河南省».«洛阳市».«洛阳市社会团体登记管理办法»
