import Std

/- 《乌鲁木齐市高新技术产业开发区管理条例》
乌鲁木齐市人民代表大会常务委员会 · 国家库快照版本 2c90e5ba6a291d8f016d6739fb99606a
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6739fb99606a
-/

namespace LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市高新技术产业开发区管理条例»

/- 原文
第二十条　在高新区投资兴办各类企、事业项目或从事高新技术企业，应当向管委会提出申请，按规定权限审查批准后，依法办理工商登记和税务登记等手续。
-/

/- 高新区项目办理登记。在高新区投资兴办企事业项目或从事高新技术企业，应向管委会申请并按规定权限获批后依法办理登记。 -/
def registrationStage (inZone establishesProject conductsHighTechBusiness
    appliesToCommittee approvedWithinAuthority : Bool) : Bool :=
  inZone && (establishesProject || conductsHighTechBusiness) &&
    appliesToCommittee && approvedWithinAuthority

theorem registrationStage_of_project_and_approval
    (appliesToCommittee approvedWithinAuthority : Bool)
    (application : appliesToCommittee = true) (approval : approvedWithinAuthority = true) :
    registrationStage true true false appliesToCommittee approvedWithinAuthority = true := by
  simp [registrationStage, application, approval]

example : registrationStage true false true true true = true := by decide
example : registrationStage true true false true false = false := by decide
example : registrationStage false true false true true = false := by decide

/- 原文
第二十三条　禁止在高新区兴办法律、法规禁止的或污染环境又无有效治理措施和技术落后的项目。
-/

/- 高新区禁止兴办项目。在高新区，法律法规禁止的项目禁止兴办。对同时污染环境、无有效治理措施且技术落后的项目亦适用禁令。 -/
def projectProhibition (inZone prohibitedByLaw polluting effectiveControl
    technologicallyBackward : Bool) : Bool :=
  inZone && (prohibitedByLaw || (polluting && !effectiveControl && technologicallyBackward))

theorem projectProhibition_of_environmental_and_technical_conditions
    (prohibitedByLaw : Bool) :
    projectProhibition true prohibitedByLaw true false true = true := by
  simp [projectProhibition]

example : projectProhibition true false true false true = true := by decide
example : projectProhibition false false true false true = false := by decide
example : projectProhibition true true false true false = true := by decide

end LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市高新技术产业开发区管理条例»


/- 《乌鲁木齐市高新技术产业开发区管理条例》
乌鲁木齐市人民代表大会常务委员会 · 国家库快照版本 2c90e5ba6a291d8f016d6739fb99606a
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6739fb99606a
-/

namespace LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市高新技术产业开发区管理条例».Extra6

/- 原文
第六条　管委会对高新区的集中开发建设区、科技园区、工业园区、创业园区和出口加工可实行封闭式管理。
-/

/- 管理授权行政适用条件。管委会对条文明列开发区、园区及出口加工区可实行封闭管理。模型仅核对主管权限及适用区域。 -/
def developmentZoneManagementAuthority (zoneManagementCommittee listedDevelopmentArea : Bool) : Bool :=
  zoneManagementCommittee && listedDevelopmentArea

theorem developmentZoneManagementAuthorityIff (zoneManagementCommittee listedDevelopmentArea : Bool) :
    developmentZoneManagementAuthority zoneManagementCommittee listedDevelopmentArea = true ↔ zoneManagementCommittee = true ∧ listedDevelopmentArea = true := by
  simp [developmentZoneManagementAuthority, Bool.and_eq_true]

example : developmentZoneManagementAuthority true true = true := by decide
example : developmentZoneManagementAuthority false true = false := by decide
example : developmentZoneManagementAuthority true false = false := by decide

/- 原文
第八条　高新区所在区（县）人民政府和市政府各工作部门应为高新区的发展创造良好的投资与经营环境，高新区应支持所在区（县）发展经济，配合市政府各工作部门的工作。
-/

/- 区县和市级部门协作。区县政府及市部门改善投资经营环境，高新区支持属地区县并配合市政府部门。 -/
def highTechZoneGovernmentSupport (districtImprovesInvestmentEnvironment cityDepartmentsImproveBusinessEnvironment zoneSupportsDistrictEconomy zoneCooperatesWithMunicipalDepartments : Bool) : Bool :=
  districtImprovesInvestmentEnvironment && cityDepartmentsImproveBusinessEnvironment && zoneSupportsDistrictEconomy && zoneCooperatesWithMunicipalDepartments

theorem highTechZoneGovernmentSupportIff (districtImprovesInvestmentEnvironment cityDepartmentsImproveBusinessEnvironment zoneSupportsDistrictEconomy zoneCooperatesWithMunicipalDepartments : Bool) :
    highTechZoneGovernmentSupport districtImprovesInvestmentEnvironment cityDepartmentsImproveBusinessEnvironment zoneSupportsDistrictEconomy zoneCooperatesWithMunicipalDepartments = true ↔ districtImprovesInvestmentEnvironment = true ∧ cityDepartmentsImproveBusinessEnvironment = true ∧ zoneSupportsDistrictEconomy = true ∧ zoneCooperatesWithMunicipalDepartments = true := by
  simp [highTechZoneGovernmentSupport, Bool.and_eq_true, and_assoc]

example : highTechZoneGovernmentSupport true true true true = true := by decide
example : highTechZoneGovernmentSupport false true true true = false := by decide
example : highTechZoneGovernmentSupport true false true true = false := by decide
example : highTechZoneGovernmentSupport true true false true = false := by decide
example : highTechZoneGovernmentSupport true true true false = false := by decide

/- 原文
第十二条　管委会所属的工作部门可依法对管理中发现的违法行为予以行政处罚。
-/

/- 行政处罚权限条件。管委会工作部门对管理中发现违法可依法处罚。 -/
def highTechZoneAdministrativePenaltyScope (committeeDepartment violationFoundDuringManagement lawfulPenaltyAuthority : Bool) : Bool :=
  committeeDepartment && violationFoundDuringManagement && lawfulPenaltyAuthority

theorem highTechZoneAdministrativePenaltyScopeIff (committeeDepartment violationFoundDuringManagement lawfulPenaltyAuthority : Bool) :
    highTechZoneAdministrativePenaltyScope committeeDepartment violationFoundDuringManagement lawfulPenaltyAuthority = true ↔ committeeDepartment = true ∧ violationFoundDuringManagement = true ∧ lawfulPenaltyAuthority = true := by
  simp [highTechZoneAdministrativePenaltyScope, Bool.and_eq_true, and_assoc]

example : highTechZoneAdministrativePenaltyScope true true true = true := by decide
example : highTechZoneAdministrativePenaltyScope false true true = false := by decide
example : highTechZoneAdministrativePenaltyScope true false true = false := by decide
example : highTechZoneAdministrativePenaltyScope true true false = false := by decide

/- 原文
第十八条　土地使用权出让或转让的受让人，可依法将其受让的土地使用权用于抵押、担保。
-/

/- 土地使用权抵押担保。出让或转让取得的土地使用权，可由受让人依法用于抵押和担保。 -/
def landRightSecurityPermission (transferee rightObtainedByGrantOrTransfer lawfulMortgageOrSecurity : Bool) : Bool :=
  transferee && rightObtainedByGrantOrTransfer && lawfulMortgageOrSecurity

theorem landRightSecurityPermissionIff (transferee rightObtainedByGrantOrTransfer lawfulMortgageOrSecurity : Bool) :
    landRightSecurityPermission transferee rightObtainedByGrantOrTransfer lawfulMortgageOrSecurity = true ↔ transferee = true ∧ rightObtainedByGrantOrTransfer = true ∧ lawfulMortgageOrSecurity = true := by
  simp [landRightSecurityPermission, Bool.and_eq_true, and_assoc]

example : landRightSecurityPermission true true true = true := by decide
example : landRightSecurityPermission false true true = false := by decide
example : landRightSecurityPermission true false true = false := by decide
example : landRightSecurityPermission true true false = false := by decide

/- 原文
第三十条　高新区开办创业园区，为归国留学人员、国内外科技人员、高学位获得者创业发展提供优惠条件。
-/

/- 创业园优惠服务。高新区开办创业园，为所列回国留学、国内外科技及高学位人员创业提供优惠。 -/
def highTechStartupParkSupport (eligibleEntrepreneur coveredStartupDevelopment preferentialConditionsProvided : Bool) : Bool :=
  !(eligibleEntrepreneur && coveredStartupDevelopment) || (preferentialConditionsProvided)
theorem highTechStartupParkSupportRequired (preferentialConditionsProvided : Bool) :
    highTechStartupParkSupport true true preferentialConditionsProvided = true ↔ preferentialConditionsProvided = true := by
  simp [highTechStartupParkSupport]
example : highTechStartupParkSupport true true true = true := by decide
example : highTechStartupParkSupport true true false = false := by decide

/- 原文
第三十二条　条例自公布之日起施行。
—1—
-/

/- 施行日。原文自公布日施行；题录未载绝对公布日期，模型以已查明的公布日为输入，核对相邻日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def highTechZoneOrdinanceEffective (publication currentDay : Nat) : Bool := decide (publication ≤ currentDay)
theorem highTechZonePublicationBoundary (previousDay : Nat) :
    highTechZoneOrdinanceEffective (previousDay + 1) (previousDay + 1) = true ∧
    highTechZoneOrdinanceEffective (previousDay + 1) previousDay = false := by
  simp [highTechZoneOrdinanceEffective]
example : highTechZoneOrdinanceEffective 51 51 = true := by decide
example : highTechZoneOrdinanceEffective 51 50 = false := by decide

end LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市高新技术产业开发区管理条例».Extra6
