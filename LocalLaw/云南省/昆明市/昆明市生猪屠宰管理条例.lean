import Std

/- 《昆明市生猪屠宰管理条例》
昆明市人民代表大会常务委员会 · 索引公布日 2024-12-09，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136
-/

namespace LocalLaw.«云南省».«昆明市».«昆明市生猪屠宰管理条例»

/- 原文
第一条　为了加强生猪屠宰管理，保证生猪产品质量安全，保障人民身体健康，根据《中华人民共和国畜牧法》、《中华人民共和国动物防疫法》、《中华人民共和国食品安全法》、《生猪屠宰管理条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。将加强屠宰管理与保障产品质量安全列为目的 -/
def slaughterPolicyPurpose (strengthenManagement protectProductSafety : Bool) : Bool :=
  strengthenManagement && protectProductSafety

theorem slaughterPolicyPurposeRequiresStrengthenmanagement (strengthenManagement protectProductSafety : Bool)
    (h : slaughterPolicyPurpose strengthenManagement protectProductSafety = true) : strengthenManagement = true := by
  simp [slaughterPolicyPurpose, Bool.and_eq_true] at h
  exact h.1

example : slaughterPolicyPurpose true true = true := by decide
example : slaughterPolicyPurpose true false = false := by decide

/- 原文
第八条　从事生猪屠宰、生猪产品生产经营的单位和个人，应当做好消毒、检测、隔离、无害化处理等动物防疫工作，承担动物防疫相关责任。
-/

/- 动物防疫责任主体。从事屠宰或者产品生产经营的单位与个人承担防疫相关责任 -/
def operatorDutyCompliance (engagesInCoveredBusiness assumesPreventionDuties : Bool) : Bool :=
  !engagesInCoveredBusiness || assumesPreventionDuties

theorem operatorDutyComplianceWhenTriggered (assumesPreventionDuties : Bool)
    (h : operatorDutyCompliance true assumesPreventionDuties = true) : assumesPreventionDuties = true := by
  simpa [operatorDutyCompliance] using h

example : operatorDutyCompliance true true = true := by decide
example : operatorDutyCompliance true false = false := by decide
example : operatorDutyCompliance false false = true := by decide

/- 原文
第十八条　生猪定点屠宰厂（场）屠宰生猪，应当遵守国家规定的操作规程、技术要求和生猪屠宰质量管理规范，并严格执行消毒技术规范。发生动物疫情时，应当按照国务院农业农村主管部门的规定，开展动物疫病检测，做好动物疫情排查和报告。
-/

/- 疫情报告义务。指定屠宰厂发生动物疫情时履行报告义务 -/
def outbreakReportCompliance (animalOutbreakOccurs reportMade : Bool) : Bool :=
  !animalOutbreakOccurs || reportMade

theorem outbreakReportComplianceWhenTriggered (reportMade : Bool)
    (h : outbreakReportCompliance true reportMade = true) : reportMade = true := by
  simpa [outbreakReportCompliance] using h

example : outbreakReportCompliance true true = true := by decide
example : outbreakReportCompliance true false = false := by decide
example : outbreakReportCompliance false false = true := by decide

/- 原文
第十九条　生猪定点屠宰厂（场）屠宰生猪应当符合操作规程和技术要求，严禁下列行为：
（一）屠宰未经检疫或者经检疫不合格的生猪；
（二）屠宰病死或者死因不明的生猪；
（三）屠宰注水或者注入其他物质的生猪；
（四）使用对人体有害的物质；
（五）违反法律、法规、规章规定的其他行为。
-/

/- 检疫手续。禁止屠宰未经检疫的生猪 -/
def inspectionPrerequisite (slaughtersPig inspectionCompleted : Bool) : Bool :=
  !slaughtersPig || inspectionCompleted

theorem inspectionPrerequisiteWhenTriggered (inspectionCompleted : Bool)
    (h : inspectionPrerequisite true inspectionCompleted = true) : inspectionCompleted = true := by
  simpa [inspectionPrerequisite] using h

example : inspectionPrerequisite true true = true := by decide
example : inspectionPrerequisite true false = false := by decide
example : inspectionPrerequisite false false = true := by decide

/- 原文
第二十一条　市、县（市、区）人民政府农业农村主管部门向依法设置的生猪定点屠宰厂（场）派驻官方兽医实施生猪屠宰检疫。检疫合格的，出具检疫证明、加施检疫标志，并在检疫证明、检疫标志上签字或者盖章，对检疫结论负责。
未经检疫或者经检疫不合格的生猪产品，不得出厂（场）。经检疫不合格的生猪及生猪产品，应当在市、县（市、区）人民政府农业农村主管部门的监督下，按照国家有关规定处理。
生猪定点屠宰厂（场）的兽医卫生检验人员，应当协助官方兽医实施检疫。
-/

/- 检疫合格证明与标志。检疫合格时出具证明并加施标志 -/
def successfulInspectionDocumentation (certificateIssued markApplied : Bool) : Bool :=
  certificateIssued && markApplied

theorem successfulInspectionDocumentationRequiresCertificateissued (certificateIssued markApplied : Bool)
    (h : successfulInspectionDocumentation certificateIssued markApplied = true) : certificateIssued = true := by
  simp [successfulInspectionDocumentation, Bool.and_eq_true] at h
  exact h.1

example : successfulInspectionDocumentation true true = true := by decide
example : successfulInspectionDocumentation true false = false := by decide

/- 原文
第二十四条　生猪定点屠宰厂（场）对其生产的生猪产品质量安全负责，发现其生产的生猪产品不符合食品安全标准、有证据证明可能危害人体健康、染疫或者疑似染疫的，应当立即停止屠宰，报告市、县（市、区）人民政府农业农村主管部门，通知销售者或者委托人，召回已经销售的生猪产品，并记录通知和召回情况。
生猪定点屠宰厂（场）应当对召回的生猪产品采取无害化处理等措施，防止其再次流入市场。
-/

/- 召回通知和召回记录。召回程序应记录通知和召回情况 -/
def recallRecords (notificationRecorded recallRecorded : Bool) : Bool :=
  notificationRecorded && recallRecorded

theorem recallRecordsRequiresNotificationrecorded (notificationRecorded recallRecorded : Bool)
    (h : recallRecords notificationRecorded recallRecorded = true) : notificationRecorded = true := by
  simp [recallRecords, Bool.and_eq_true] at h
  exact h.1

example : recallRecords true true = true := by decide
example : recallRecords true false = false := by decide

/- 原文
第三十条　生猪产品经营者储存生猪产品，应当保证生猪产品安全，定期对储存场所进行检查、清洁和消毒，确保储存环境的卫生安全。
-/

/- 储存场所检查。经营者储存生猪产品时须定期检查储存场所 -/
def storageInspectionCompliance (operatorStoresPorkProducts premisesRegularlyInspected : Bool) : Bool :=
  !operatorStoresPorkProducts || premisesRegularlyInspected

theorem storageInspectionComplianceWhenTriggered (premisesRegularlyInspected : Bool)
    (h : storageInspectionCompliance true premisesRegularlyInspected = true) : premisesRegularlyInspected = true := by
  simpa [storageInspectionCompliance] using h

example : storageInspectionCompliance true true = true := by decide
example : storageInspectionCompliance true false = false := by decide
example : storageInspectionCompliance false false = true := by decide

/- 原文
第四十条　本条例所称生猪产品，是指生猪屠宰后未经加工的胴体、肉、脂、脏器、血液、骨、头、蹄、皮。
-/

/- 生猪产品定义。生猪屠宰后未经加工的法定部位属于生猪产品 -/
def porkProductDefinition (listedPart unprocessedAfterSlaughter : Bool) : Bool :=
  listedPart && unprocessedAfterSlaughter

theorem porkProductDefinitionRequiresListedpart (listedPart unprocessedAfterSlaughter : Bool)
    (h : porkProductDefinition listedPart unprocessedAfterSlaughter = true) : listedPart = true := by
  simp [porkProductDefinition, Bool.and_eq_true] at h
  exact h.1

example : porkProductDefinition true true = true := by decide
example : porkProductDefinition true false = false := by decide

end LocalLaw.«云南省».«昆明市».«昆明市生猪屠宰管理条例»
