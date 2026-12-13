import Std

/- 《徐州市房屋使用安全管理条例》
徐州市人民代表大会常务委员会 · 索引公布日 2019-01-09，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市房屋使用安全管理条例»

/- 原文
第十四条　房屋共有部分的日常管理，委托物业服务企业管理的，物业服务企业应当按照约定承担房屋安全检查、维修养护等日常管理责任；未委托物业服务企业管理的，其安全检查、维修养护等日常管理责任由房屋使用安全责任人依法共同承担。
-/

/- 房屋共有部分的日常管理。委托物业服务企业时由其按约定承担日常管理责任；否则由房屋使用安全责任人依法共同承担。 -/
inductive SharedMaintenanceBearer where
  | propertyServiceEnterpriseByAgreement
  | jointBuildingSafetyDutyHolders
  deriving DecidableEq

def sharedMaintenanceBearer (entrusted : Bool) : SharedMaintenanceBearer :=
  if entrusted then .propertyServiceEnterpriseByAgreement else .jointBuildingSafetyDutyHolders

theorem sharedMaintenanceAllocation (entrusted : Bool) :
    (sharedMaintenanceBearer entrusted = .propertyServiceEnterpriseByAgreement ↔ entrusted = true) ∧
    (sharedMaintenanceBearer entrusted = .jointBuildingSafetyDutyHolders ↔ entrusted = false) := by
  cases entrusted <;> decide

example : sharedMaintenanceBearer true = .propertyServiceEnterpriseByAgreement := by decide
example : sharedMaintenanceBearer false ≠ .propertyServiceEnterpriseByAgreement := by decide

/- 原文
第三十二条　房屋安全鉴定委托人或者利害关系人对房屋安全鉴定结论有异议的，可以向市房屋安全行政主管部门申请复核。市房屋安全行政主管部门应当自收到复核申请之日起三十日内组织相关专家进行论证，并出具复核意见。
危险房屋治理与应急处置
-/

/- 房屋安全鉴定结论复核。委托人或者利害关系人对结论有异议时可向市主管部门申请；主管部门收到复核申请后应在三十日内组织专家论证并出具意见。 -/
def mayRequestReview (commissioningParty interestedParty objects : Bool) : Bool :=
  objects && (commissioningParty || interestedParty)

def timelyAgencyReview (expertReviewDay opinionDay : Nat) : Bool :=
  decide (expertReviewDay ≤ 30) && decide (opinionDay ≤ 30)

theorem reviewDeadlineBoundary :
    timelyAgencyReview 30 30 = true ∧
    timelyAgencyReview 31 30 = false ∧ timelyAgencyReview 30 31 = false := by
  decide

example : mayRequestReview false true true = true := by decide
example : mayRequestReview true false false = false := by decide
example : timelyAgencyReview 20 30 = true := by decide
example : timelyAgencyReview 20 31 = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市房屋使用安全管理条例»


/- 《徐州市房屋使用安全管理条例》
徐州市人民代表大会常务委员会 · 索引公布日 2019-01-09，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市房屋使用安全管理条例».Extra11

/- 原文
第十一条　房屋所有权人为房屋使用安全责任人。
房屋属于国家或者集体所有的，管理人是房屋使用安全责任人。
房屋所有权人下落不明或者房屋权属不清的，房屋管理人或者使用人为房屋使用安全责任人。
-/

/- 责任人分配。通常由所有权人担责；国有或集体房屋由管理人担责；所有权人下落不明或权属不清时可由管理人或使用人担责。模型按已知权属核对。 -/
inductive HouseStatus where
  | ordinary | stateOrCollective | ownerWhereaboutsUnknown | unclearTitle
  deriving DecidableEq

inductive HousingRole where
  | owner | manager | user | other
  deriving DecidableEq

def housingUseResponsible (status : HouseStatus) (role : HousingRole) : Bool :=
  match status with
  | .ordinary => role == .owner
  | .stateOrCollective => role == .manager
  | .ownerWhereaboutsUnknown | .unclearTitle => (role == .manager) || (role == .user)

theorem uncertainTitleResponsiblePerson (role : HousingRole) :
    housingUseResponsible .unclearTitle role = true ↔ role = .manager ∨ role = .user := by
  cases role <;> decide

example : housingUseResponsible .stateOrCollective .manager = true := by decide
example : housingUseResponsible .stateOrCollective .user = false := by decide
example : housingUseResponsible .ownerWhereaboutsUnknown .user = true := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市房屋使用安全管理条例».Extra11
