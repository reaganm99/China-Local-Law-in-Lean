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


/- 《长春市燃放烟花爆竹安全管理条例》
长春市人民代表大会常务委员会 · 索引公布日 2014-08-06
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f9f63887
-/

namespace LocalLaw.«吉林省».«长春市».«长春市燃放烟花爆竹安全管理条例».Extra4

/- 原文
第四条　本市四环路以内的区域，禁止燃放、经营、储存、运输烟花爆竹。
-/

/- 区域管制。四环内禁止烟花爆竹燃放经营储存运输。 -/
def urbanFireworkRestrictions4 (withinFourthRing discharge business storage transport : Bool) : Bool := withinFourthRing && (discharge || business || storage || transport)
theorem urbanFireworkRestrictions4Positive : urbanFireworkRestrictions4 true false false true false = true := rfl
example : urbanFireworkRestrictions4 true false false true false = true := rfl
example : urbanFireworkRestrictions4 false false false true false = false := rfl

/- 原文
第六条　遇有气象部门发布的6级以上大风以及中度以上霾天气预警信号，禁止燃放烟花爆竹。
-/

/- 预警管制。气象部门发布6级以上大风或达到法定中度霾预警条件时触发禁放。 -/
def fireworkWeatherBan6 (meteorologicalAuthority moderateHazeOrWorse : Bool) (windLevel : Nat) : Bool :=
  meteorologicalAuthority && (decide (6 ≤ windLevel) || moderateHazeOrWorse)
theorem fireworkWeatherBoundary6 : fireworkWeatherBan6 true false 6 = true := by decide
example : fireworkWeatherBan6 true true 5 = true := by decide
example : fireworkWeatherBan6 true false 5 = false := by decide

/- 原文
第九条　禁止携带烟花爆竹搭乘公共交通工具。
禁止携带烟花爆竹进入本条例规定的禁止燃放烟花爆竹的区域和地点。
-/

/- 行政禁令。禁止携带烟花爆竹搭公共交通或进入禁放地。 -/
def fireworksCarryingBan9 (carriesFireworks takesPublicTransit entersProhibitedArea : Bool) : Bool := carriesFireworks && (takesPublicTransit || entersProhibitedArea)
theorem fireworksCarryingBan9Positive : fireworksCarryingBan9 true false true = true := rfl
example : fireworksCarryingBan9 true false true = true := rfl
example : fireworksCarryingBan9 false false true = false := rfl

end LocalLaw.«吉林省».«长春市».«长春市燃放烟花爆竹安全管理条例».Extra4
