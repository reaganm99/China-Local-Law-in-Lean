import Std

/- 《苏州市妇女权益保障条例》
苏州市人民代表大会常务委员会 · 索引公布日 2020-08-10，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市妇女权益保障条例»

/- 原文
第十八条　女方产假期满，家庭照护一周岁以内婴儿确有困难的，经男方本人申请、用人单位批准，男方可以享受育婴假。育婴假时长、期间工资福利待遇由男方和其用人单位约定。
-/

/- 男方育婴假。女方产假期满、家庭照护一周岁以内婴儿确有困难，且男方本人申请经单位批准后，可以享受育婴假。 -/
def infantCareLeave (maternityLeaveEnded infantWithinOneYear careDifficulty personalApplication employerApproval : Bool) : Bool :=
  maternityLeaveEnded && infantWithinOneYear && careDifficulty && personalApplication && employerApproval

theorem infantCareLeaveWithoutApproval (ended age difficulty applied : Bool) :
    infantCareLeave ended age difficulty applied false = false := by
  simp [infantCareLeave]

example : infantCareLeave true true true true true = true := by decide
example : infantCareLeave true true false true true = false := by decide

/- 原文
第三十五条　公共场所母乳哺育设施的运行维护应当由所有权人负责，但所有权人、管理人和使用人之间对于维护责任另有约定的，从其约定。
已建成投入使用的公共场所母乳哺育设施不得擅自拆除、迁移、改变用途或者无故停止向社会公众开放。
任何单位和个人不得损坏、违法占用公共场所母乳哺育设施。
-/

/- 公共场所母乳哺育设施维护。原则上由所有权人负责运行维护，所有权人、管理人和使用人之间对维护责任另有约定时适用约定。 -/
inductive FacilityMaintenanceBasis where
  | owner
  | agreement
  deriving DecidableEq

def facilityMaintenanceBasis (separateAgreement : Bool) : FacilityMaintenanceBasis :=
  if separateAgreement then .agreement else .owner

theorem facilityMaintenanceAgreementGoverns :
    facilityMaintenanceBasis true = .agreement := rfl

example : facilityMaintenanceBasis false = .owner := by decide
example : facilityMaintenanceBasis true ≠ .owner := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市妇女权益保障条例»


/- 《苏州市妇女权益保障条例》
苏州市人民代表大会常务委员会 · 索引公布日 2020-08-10，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市妇女权益保障条例».Extra2

/- 原文
第二条　依法保障妇女在政治、经济、文化、教育、社会、人身、婚姻家庭等方面的权益是全社会的共同责任。
-/

/- 共同责任。依法保障妇女权益是各社会主体的共同责任，覆盖条文列举领域 -/
inductive RightsField where
  | political | economic | cultural | educational | social | personal | marriageFamily | other
  deriving DecidableEq

def sharedProtectionDuty (isSocietyMember : Bool) (hasLegalBasis : Bool)
    (_ : RightsField) : Bool :=
  isSocietyMember && hasLegalBasis

theorem members_share_protection_duty (f : RightsField) :
    sharedProtectionDuty true true f = true := rfl

example : sharedProtectionDuty true true .educational = true := rfl
example : sharedProtectionDuty true false .marriageFamily = false := rfl

end LocalLaw.«江苏省».«苏州市».«苏州市妇女权益保障条例».Extra2
