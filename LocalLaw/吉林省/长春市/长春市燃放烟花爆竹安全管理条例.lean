import Std

/- 《长春市燃放烟花爆竹安全管理条例》
长春市人民代表大会常务委员会 · 索引公布日 2014-08-06
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f9f63887
-/

namespace LocalLaw.«吉林省».«长春市».«长春市燃放烟花爆竹安全管理条例»

/- 原文
第三条　各区、乡（镇）人民政府、开发区管委会和街道办事处应当做好烟花爆竹安全管理工作。
社区居民委员会、村民委员会、业主委员会或者物业服务企业应当协助做好烟花爆竹安全管理工作。
-/

/- 管理职责分工。列明承担管理职责与承担协助职责的主体。 -/
inductive Organization where
  | districtGovernment | townshipGovernment | developmentZoneCommittee | subdistrictOffice
  | communityResidentsCommittee | villageCommittee | ownersCommittee | propertyServiceEnterprise

inductive SafetyDuty where
  | manage | assist
  deriving DecidableEq

def assignedDuty : Organization → SafetyDuty
  | .districtGovernment | .townshipGovernment | .developmentZoneCommittee | .subdistrictOffice => .manage
  | .communityResidentsCommittee | .villageCommittee | .ownersCommittee | .propertyServiceEnterprise => .assist

theorem managementAndAssistanceAllocation :
    assignedDuty .subdistrictOffice = .manage ∧ assignedDuty .villageCommittee = .assist := by decide

example : assignedDuty .developmentZoneCommittee = .manage := by decide
example : assignedDuty .ownersCommittee ≠ .manage := by decide

/- 原文
第十二条　非法运输烟花爆竹的，由公安部门依照国务院《烟花爆竹安全管理条例》的规定予以处罚。
-/

/- 处罚机关。对非法运输，由公安部门依照国务院条例处罚。 -/
inductive TransportEnforcementBody where
  | publicSecurity | other

def transportPenaltyAssigned (illegalTransport : Bool) : TransportEnforcementBody → Bool
  | .publicSecurity => illegalTransport
  | .other => false

theorem publicSecurityHandlesIllegalTransport :
    transportPenaltyAssigned true .publicSecurity = true := by decide

example : transportPenaltyAssigned true .other = false := by decide
example : transportPenaltyAssigned false .publicSecurity = false := by decide

/- 原文
第十三条　违反本条例规定，非法生产和经营、储存烟花爆竹的，由安全生产监督管理部门、公安部门或者有关部门依法予以处罚。
-/

/- 处罚机关。对该条列明的非法生产、经营或储存，安全生产监督管理部门、公安部门或有关部门依法予以处罚。 -/
inductive ListedEnforcementBody where
  | workSafetySupervision | publicSecurity | otherRelevantDepartment | unrelatedDepartment

def listedForPenalty (coveredViolation : Bool) : ListedEnforcementBody → Bool
  | .workSafetySupervision | .publicSecurity | .otherRelevantDepartment => coveredViolation
  | .unrelatedDepartment => false

theorem publicSecurityAmongListedBodies :
    listedForPenalty true .publicSecurity = true := by decide

example : listedForPenalty true .otherRelevantDepartment = true := by decide
example : listedForPenalty true .unrelatedDepartment = false := by decide
example : listedForPenalty false .workSafetySupervision = false := by decide

end LocalLaw.«吉林省».«长春市».«长春市燃放烟花爆竹安全管理条例»
