import Std

/- 《乌鲁木齐市道路交通安全管理条例》
乌鲁木齐市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127f9444e39f6
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9444e39f6
-/

namespace LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市道路交通安全管理条例»

/- 原文
第一条　为加强道路交通安全管理，维护道路交通秩序，预防和减少道路交通事故，保障道路交通安全，根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》、《新疆维吾尔自治区实施\<中华人民共和国道路交通安全法\>办法》以及有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目标。将维护道路交通秩序与预防和减少道路交通事故列为目标。 -/
def hasRoadTrafficPurposes (maintainsOrder : Bool) (preventsAccidents : Bool) : Bool :=
  maintainsOrder && preventsAccidents

theorem hasRoadTrafficPurposesCase : hasRoadTrafficPurposes true true = true := by decide

example : hasRoadTrafficPurposes true true = true := by decide
example : hasRoadTrafficPurposes false true = false := by decide

/- 原文
第八条　机关、部队、企业事业单位、社会团体以及其他组织，应当对本单位的人员开展道路交通安全宣传教育，提高本单位人员的道路交通安全意识，维护道路交通秩序。
-/

/- 单位内部道路交通安全教育。规定范围内的单位应当对本单位人员开展宣传教育。 -/
def hasInternalTrafficEducationDuty (coveredOrganization : Bool) (ownPersonnel : Bool) : Bool :=
  coveredOrganization && ownPersonnel

theorem hasInternalTrafficEducationDutyCase : hasInternalTrafficEducationDuty true true = true := by decide

example : hasInternalTrafficEducationDuty true true = true := by decide
example : hasInternalTrafficEducationDuty true false = false := by decide

/- 原文
第十条　交通部门应当组织、指导、监督交通运输企业开展道路交通安全教育，对交通运输企业的交通事故和道路交通安全违法行为应当定期进行通报。
-/

/- 交通部门定期通报。运输企业的道路交通事故或安全违法行为纳入定期通报。 -/
def includedInPeriodicNotice (transportEnterprise : Bool) (accident : Bool) (violation : Bool) : Bool :=
  transportEnterprise && (accident || violation)

theorem includedInPeriodicNoticeCase : includedInPeriodicNotice true false true = true := by decide

example : includedInPeriodicNotice true false true = true := by decide
example : includedInPeriodicNotice false true true = false := by decide

/- 原文
第十二条　市公安机关交通管理部门应制定道路交通安全管理措施，依法履行职责，严格、公正、文明执法。
-/

/- 制定道路交通安全管理措施。由市公安机关交通管理部门制定道路交通安全管理措施。 -/
def hasMeasureDraftingDuty (cityLevel : Bool) (publicSecurityTrafficDepartment : Bool) : Bool :=
  cityLevel && publicSecurityTrafficDepartment

theorem hasMeasureDraftingDutyCase : hasMeasureDraftingDuty true true = true := by decide

example : hasMeasureDraftingDuty true true = true := by decide
example : hasMeasureDraftingDuty false true = false := by decide

/- 原文
第十四条　车辆管理单位应当遵循"谁主管、谁负责"的原则，落实交通安全责任制。车辆管理单位的法定代表人或者主要负责人为交通安全责任制的第一责任人，全面负责交通安全责任制的组织实施。
-/

/- 交通安全责任制的第一责任人。车辆管理单位的法定代表人或主要负责人为第一责任人。 -/
def isPrimaryTrafficSafetyOfficer (vehicleManagementUnit : Bool) (legalRepresentative : Bool) (principalOfficer : Bool) : Bool :=
  vehicleManagementUnit && (legalRepresentative || principalOfficer)

theorem isPrimaryTrafficSafetyOfficerCase : isPrimaryTrafficSafetyOfficer true false true = true := by decide

example : isPrimaryTrafficSafetyOfficer true false true = true := by decide
example : isPrimaryTrafficSafetyOfficer true false false = false := by decide

/- 原文
第十六条　运输单位应当履行下列职责：
（一）制定生产经营指标或者签订承包、租赁、转包、挂靠、资产抵押经营等合同时，必须同时签订相应的交通安全责任书；
（二）建立安全行车管理台帐，主要包括：道路交通事故记录、道路交通违法记录、车辆安全行车里程记录、驾驶员出市境记录、车辆各级保养和检修记录、单位安全行车状况分析等；
（三）做好车辆运输过程中的现场监督管理，维护营运场所的交通秩序；
（四）承运危险品等特殊物品运输的，应当制订相应的防范措施，确保运输安全；
（五）及时了解、掌握驾驶员工作强度及遵守规章情况，采取切实措施，防止疲劳驾车和超载、超员等违法行为的发生；
（六）对当月违法记分累计满6分以上、记分周期内记分累计满12分以上或者发生重、特大交通事故的驾驶员实施离岗培训。
-/

/- 签订交通安全责任书。制定生产经营指标或者签订所列经营合同时，同时签订相应责任书。 -/
def needsTrafficResponsibilityAgreement (setsOperatingTargets : Bool) (signsCoveredContract : Bool) : Bool :=
  setsOperatingTargets || signsCoveredContract

theorem needsTrafficResponsibilityAgreementCase : needsTrafficResponsibilityAgreement false true = true := by decide

example : needsTrafficResponsibilityAgreement false true = true := by decide
example : needsTrafficResponsibilityAgreement false false = false := by decide

/- 原文
第十八条　未取得机动车驾驶证、机动车驾驶证被吊销或者被暂扣期间驾驶机动车，或者将机动车交由未取得机动车驾驶证、机动车驾驶证被吊销或者被暂扣期间的人驾驶的，由公安机关交通管理部门按下列规定处罚：
（一）驾驶营运客车的，处2000元罚款；
（二）驾驶非营运客车的，处1500元罚款；
（三）驾驶载货汽车的，处1000元罚款；
（四）驾驶拖拉机、摩托车等其他机动车的，处以200元罚款。
-/

/- 营运客车的处罚条件。营运客车在无证、证件被吊销或被暂扣期间情形下驾驶或被交由相关人员驾驶，适用二千元档。 -/
def operatingPassengerFine (commercialPassengerVehicle coveredLicenceStatus drove entrusted : Bool) : Option Nat :=
  if commercialPassengerVehicle && coveredLicenceStatus && (drove || entrusted)
  then some 2000 else none

theorem operatingPassengerFineAppliesCase : operatingPassengerFine true true false true = some 2000 := rfl

example : operatingPassengerFine true true true false = some 2000 := rfl
example : operatingPassengerFine true false true false = none := rfl
example : operatingPassengerFine false true true false = none := rfl

/- 原文
第二十二条　叉车、履带式工程作业车等专用机械或专用设备违反规定在道路上行驶的，由公安机关交通管理部门处以1000元罚款。
-/

/- 专用机械或设备违规上道路。专用机械或专用设备违规在道路上行驶适用一千元罚款。 -/
def specialEquipmentFine (specialEquipment unlawfulRoadUse : Bool) : Option Nat :=
  if specialEquipment && unlawfulRoadUse then some 1000 else none

theorem specialEquipmentFineAppliesCase : specialEquipmentFine true true = some 1000 := rfl

example : specialEquipmentFine false true = none := rfl
example : specialEquipmentFine true false = none := rfl

/- 原文
第二十三条　违反本条例第十五条、第十六条规定，并且具有多次违法或者发生重、特大交通事故的，由公安机关交通管理部门责令限期整改；逾期不整改的，禁止其机动车上道路行驶。对负有直接责任的主管人员和其他直接责任人员依法给予行政处分；后果严重构成犯罪的，依法追究刑事责任。
-/

/- 限期整改的适用条件。违反第十五或第十六条，并有多次违法或重大、特大事故的，应责令限期整改。 -/
def mustOrderRectification (breachOfArticleFifteenOrSixteen : Bool) (repeatedViolations : Bool) (majorCrash : Bool) : Bool :=
  breachOfArticleFifteenOrSixteen && (repeatedViolations || majorCrash)

theorem mustOrderRectificationCase : mustOrderRectification true false true = true := by decide

example : mustOrderRectification true false true = true := by decide
example : mustOrderRectification false true true = false := by decide

/- 原文
第二十四条　违反道路交通安全法律、法规的其他违法行为，由公安机关交通管理部门依法予以处罚。
-/

/- 其他违法行为的处罚权限。其他道路交通安全违法行为由公安机关交通管理部门依法处罚。 -/
def hasOtherRoadViolationAuthority (otherRoadSafetyViolation : Bool) (trafficPoliceDepartment : Bool) : Bool :=
  otherRoadSafetyViolation && trafficPoliceDepartment

theorem hasOtherRoadViolationAuthorityCase : hasOtherRoadViolationAuthority true true = true := by decide

example : hasOtherRoadViolationAuthority true true = true := by decide
example : hasOtherRoadViolationAuthority false true = false := by decide

/- 原文
第二十六条　当事人对行政处罚决定不服的，可依法申请行政复议或提起行政诉讼。
-/

/- 对行政处罚不服的救济。可依法选择行政复议或诉讼。 -/
def mayChallengeTrafficPenalty (disputedAdministrativePenalty : Bool) (reconsideration : Bool) (lawsuit : Bool) : Bool :=
  disputedAdministrativePenalty && (reconsideration || lawsuit)

theorem mayChallengeTrafficPenaltyCase : mayChallengeTrafficPenalty true false true = true := by decide

example : mayChallengeTrafficPenalty true false true = true := by decide
example : mayChallengeTrafficPenalty false true true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市道路交通安全管理条例»
