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


/- 《常州市居民住宅区消防安全条例》
常州市人民代表大会常务委员会 · 索引公布日 2026-06-08，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
-/

namespace LocalLaw.«江苏省».«常州市».«常州市居民住宅区消防安全条例».Extra11

/- 原文
第十一条　消防安全统一管理人应当履行下列管理责任：
（一）制定并实施管理区域的消防安全制度、操作规程，对相关工作人员进行消防安全培训。
（二）定期对管理区域内的共用消防设施、器材进行维护管理，确保完好有效。
（三）定期对管理区域内的共用部位开展防火检查、巡查，保障疏散通道、安全出口、消防车通道、消防车登高操作场地畅通。
（四）组织开展经常性的消防宣传教育，督促业主、房屋使用人履行消防安全责任。
（五）制定灭火和应急疏散预案，并定期组织开展面向业主、房屋使用人的消防演练。
（六）按照规定建立并及时更新消防档案。
（七）配合政府以及有关部门和单位、村民委员会、居民委员会开展消防安全工作。
（八）及时向全体业主、业主委员会、物业管理委员会和村民委员会、居民委员会通报消防安全情况，提示消防安全风险；必要时向镇人民政府、街道办事处和有关部门报告。
（九）法律、法规、规章规定，合同约定的其他消防安全责任。
-/

/- 消防安全统一管理人的管理责任。统一管理人履行各项法定和约定管理责任，包括教育督促、档案、协作、通报和必要时的报告。各项履行状态作为输入。 -/
structure FireManagementDuties where
  rulesAndStaffTraining : Bool
  sharedEquipmentMaintenance : Bool
  inspectionsAndAccess : Bool
  educationAndSupervision : Bool
  emergencyPlanningAndDrills : Bool
  currentRecords : Bool
  cooperation : Bool
  timelyNoticeAndRiskInformation : Bool
  timelyReportWhenNecessary : Bool
  otherStatutoryAndContractualDuties : Bool

def fulfillsFireManagementDuties (reportNecessary : Bool) (duties : FireManagementDuties) :
    Bool :=
  duties.rulesAndStaffTraining && duties.sharedEquipmentMaintenance &&
  duties.inspectionsAndAccess && duties.educationAndSupervision &&
  duties.emergencyPlanningAndDrills && duties.currentRecords &&
  duties.cooperation && duties.timelyNoticeAndRiskInformation &&
  (!reportNecessary || duties.timelyReportWhenNecessary) &&
  duties.otherStatutoryAndContractualDuties

theorem necessaryReportCannotBeOmitted (duties : FireManagementDuties)
    (h : duties.timelyReportWhenNecessary = false) :
    fulfillsFireManagementDuties true duties = false := by
  simp [fulfillsFireManagementDuties, h]

example : fulfillsFireManagementDuties false
    ⟨true, true, true, true, true, true, true, true, false, true⟩ = true := rfl
example : fulfillsFireManagementDuties true
    ⟨true, true, true, true, true, true, true, true, false, true⟩ = false := rfl

end LocalLaw.«江苏省».«常州市».«常州市居民住宅区消防安全条例».Extra11
