import Std

/- 《常州市居民住宅区消防安全条例》
常州市人民代表大会常务委员会 · 索引公布日 2026-06-08，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
-/

namespace LocalLaw.«江苏省».«常州市».«常州市居民住宅区消防安全条例»

/- 原文
第十条　本市实行居民住宅区消防安全统一管理人制度。居民住宅区应当确定消防安全统一管理人，对居民住宅区共有部分的消防安全实行统一管理。消防安全统一管理人应当协调、指导、督促业主和房屋使用人共同做好居民住宅区消防安全工作。
实行物业管理的居民住宅区，委托物业服务企业管理的，物业服务企业为消防安全统一管理人。物业服务合同应当约定消防安全防范服务事项，并不得违反法律、法规、规章、相关技术标准和其他消防安全规定；由业主自行管理的，自行管理机构为消防安全统一管理人，履行消防安全管理责任。
未实行物业管理的居民住宅区，村民委员会、居民委员会按照法律、法规、规章的规定履行消防安全责任。
-/

/- 实行物业管理小区的消防安全统一管理人。按委托物业服务企业管理或业主自行管理两种模式，确定消防安全统一管理人。 -/
inductive PropertyManagement where
  | commissionedCompany
  | ownersManaged
  | none

inductive UnifiedManager where
  | propertyServiceCompany
  | selfManagementBody

def designatedManager : PropertyManagement → Option UnifiedManager
  | .commissionedCompany => some .propertyServiceCompany
  | .ownersManaged => some .selfManagementBody
  | .none => none

theorem owners_managed_has_self_management_body :
    designatedManager .ownersManaged = some .selfManagementBody := rfl

example : designatedManager .commissionedCompany = some .propertyServiceCompany := rfl
example : designatedManager .commissionedCompany ≠ some .selfManagementBody := by
  intro h
  cases h

/- 原文
第四十五条　违反本条例第三十五条第一款、第三十九条第二款规定，消防技术服务机构、消防审验技术服务机构、消防安全统一管理人未按照规定向市居民住宅区消防管理服务平台上传有关信息的，由消防救援、住房城乡建设部门按照各自职权责令限期改正，可以通报批评。
-/

/- 未按规定上传相关信息的行政处理。对列明主体违反所引条款上传义务的情形，有职权的部门责令限期改正，并可通报批评。 -/
inductive UploadActor where
  | fireTechnicalService
  | fireAcceptanceTechnicalService
  | unifiedManager
  | other

def listedUploadActor : UploadActor → Bool
  | .other => false
  | _ => true

def correctionRequired (actor : UploadActor) (applicableDuty uploadCompliant hasAuthority : Bool) : Bool :=
  listedUploadActor actor && applicableDuty && !uploadCompliant && hasAuthority

def criticismPermitted (actor : UploadActor) (applicableDuty uploadCompliant hasAuthority : Bool) : Bool :=
  correctionRequired actor applicableDuty uploadCompliant hasAuthority

theorem upload_compliance_excludes_correction (actor : UploadActor) (duty authority : Bool) :
    correctionRequired actor duty true authority = false := by
  simp [correctionRequired]

example : correctionRequired .fireTechnicalService true false true = true := rfl
example : criticismPermitted .unifiedManager true false true = true := rfl
example : criticismPermitted .unifiedManager true false false = false := rfl
example : correctionRequired .other true false true = false := rfl

end LocalLaw.«江苏省».«常州市».«常州市居民住宅区消防安全条例»
