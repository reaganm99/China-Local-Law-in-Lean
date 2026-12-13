import Std

/- 《大同市建筑安全生产监督管理条例》
大同市人民代表大会常务委员会 · 索引公布日 2019-08-09，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174340b76847cea
-/

namespace LocalLaw.«山西省».«大同市».«大同市建筑安全生产监督管理条例»

/- 原文
第十六条　建筑施工企业应按规定设立安全管理机构或者配备专职安全生产管理人员。
工程项目专职安全管理人员应持证上岗，对本工程项目的安全生产进行监督管理。
建筑施工企业主要负责人和安全生产管理人员必须具备与本单位所从事的建筑施工活动相应的安全生产知识和管理能力。
-/

/- 建筑施工企业安全生产管理的组织配置。企业应按规定设立安全管理机构或配备专职安全生产管理人员。本模型仅检查组织配置。 -/
def meetsOrganizationRequirement (managementBody dedicatedStaff : Bool) : Bool :=
  managementBody || dedicatedStaff

theorem dedicatedStaffMeetsOrganizationRequirement (managementBody : Bool) :
    meetsOrganizationRequirement managementBody true = true := by
  simp [meetsOrganizationRequirement]

example : meetsOrganizationRequirement true false = true := by decide
example : meetsOrganizationRequirement false false = false := by decide

/- 原文
第三十七条　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼，逾期不申请复议，又不起诉也不履行处罚决定的，由作出处罚决定的机关申请人民法院强制执行。
-/

/- 作出处罚决定的机关申请人民法院强制执行的条件。当事人逾期，且未申请复议、未起诉、未履行处罚决定时，由作出决定的机关申请人民法院强制执行。 -/
def requiresEnforcementApplication
    (overdue reconsideration lawsuit complied : Bool) : Bool :=
  overdue && !reconsideration && !lawsuit && !complied

theorem compliancePrecludesEnforcementApplication
    (overdue reconsideration lawsuit : Bool) :
    requiresEnforcementApplication overdue reconsideration lawsuit true = false := by
  simp [requiresEnforcementApplication]

example : requiresEnforcementApplication true false false false = true := by decide
example : requiresEnforcementApplication true true false false = false := by decide

end LocalLaw.«山西省».«大同市».«大同市建筑安全生产监督管理条例»


/- 《大同市建筑安全生产监督管理条例》
大同市人民代表大会常务委员会 · 索引公布日 2019-08-09，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174340b76847cea
-/

namespace LocalLaw.«山西省».«大同市».«大同市建筑安全生产监督管理条例».Extra5

/- 原文
第五条　鼓励采用先进的科学技术，支持施工安全科学技术研究，推广施工安全先进经验及安全防护技术，促进施工安全管理科学化、标准化和规范化。
-/

/- 施工安全科学技术政策覆盖。仅表示鼓励、支持和推广的政策事项。 -/
def promotesConstructionSafetyResearch (encouragesAdvancedScience supportsResearch promotesExperience promotesProtectionTechnology : Bool) : Bool := encouragesAdvancedScience && supportsResearch && promotesExperience && promotesProtectionTechnology
theorem promotesConstructionSafetyResearchRequiresEncouragesAdvancedScience (encouragesAdvancedScience supportsResearch promotesExperience promotesProtectionTechnology : Bool) (h : promotesConstructionSafetyResearch encouragesAdvancedScience supportsResearch promotesExperience promotesProtectionTechnology = true) :
    encouragesAdvancedScience = true := by
  cases encouragesAdvancedScience <;> simp_all [promotesConstructionSafetyResearch]
example : promotesConstructionSafetyResearch true true true true = true := by decide
example : promotesConstructionSafetyResearch false true true true = false := by decide

/- 原文
第十五条　建筑施工企业应按标准建立定期和专项安全检查制度，对施工现场的安全生产、文明施工、消防、治安、卫生等工作及各种安全设施、劳动防护用品进行检查，及时消除隐患，保证安全有效。
-/

/- 施工企业检查制度。仅表示定期和专项检查、符合标准及及时消除隐患。 -/
def compliesInspectionGovernance (regularInspections specializedInspections meetsInspectionStandard hazardsAddressedPromptly : Bool) : Bool := regularInspections && specializedInspections && meetsInspectionStandard && hazardsAddressedPromptly
theorem compliesInspectionGovernanceRequiresRegularInspections (regularInspections specializedInspections meetsInspectionStandard hazardsAddressedPromptly : Bool) (h : compliesInspectionGovernance regularInspections specializedInspections meetsInspectionStandard hazardsAddressedPromptly = true) :
    regularInspections = true := by
  cases regularInspections <;> simp_all [compliesInspectionGovernance]
example : compliesInspectionGovernance true true true true = true := by decide
example : compliesInspectionGovernance false true true true = false := by decide

/- 原文
第二十二条　从开工之日起，建筑施工现场应设置符合建筑施工安全检查标准的安全防护设施，经常性维护、保养，并定期检测，保证正常运转。
施工现场各类安全防护用具及施工机械设备，其技术指标和安全生产性能应符合国家标准和行业标准，并接受市住房城乡建设主管部门依法进行的监督管理。
-/

/- 施工现场安全设施管理。仅表示从开工起设置达标防护设施并经常维护、定期检测。 -/
def compliesSafetyFacilityManagement (installedFromCommencement conformsInspectionStandard maintained regularlyInspected : Bool) : Bool := installedFromCommencement && conformsInspectionStandard && maintained && regularlyInspected
theorem compliesSafetyFacilityManagementRequiresInstalledFromCommencement (installedFromCommencement conformsInspectionStandard maintained regularlyInspected : Bool) (h : compliesSafetyFacilityManagement installedFromCommencement conformsInspectionStandard maintained regularlyInspected = true) :
    installedFromCommencement = true := by
  cases installedFromCommencement <;> simp_all [compliesSafetyFacilityManagement]
example : compliesSafetyFacilityManagement true true true true = true := by decide
example : compliesSafetyFacilityManagement false true true true = false := by decide

/- 原文
第二十四条　建筑施工现场应建立各管理部门和管理人员的安全生产责任制，制定各工种安全技术操作规程和安全达标指标，实行目标管理。
-/

/- 施工现场安全生产责任制与目标管理。仅表示制度、规程、达标指标和管理责任，不表述技术操作。 -/
def compliesSiteAccountability (departmentsAssigned managersAssigned proceduresEstablished targetIndicators goalManagement : Bool) : Bool := departmentsAssigned && managersAssigned && proceduresEstablished && targetIndicators && goalManagement
theorem compliesSiteAccountabilityRequiresDepartmentsAssigned (departmentsAssigned managersAssigned proceduresEstablished targetIndicators goalManagement : Bool) (h : compliesSiteAccountability departmentsAssigned managersAssigned proceduresEstablished targetIndicators goalManagement = true) :
    departmentsAssigned = true := by
  cases departmentsAssigned <;> simp_all [compliesSiteAccountability]
example : compliesSiteAccountability true true true true true = true := by decide
example : compliesSiteAccountability false true true true true = false := by decide

end LocalLaw.«山西省».«大同市».«大同市建筑安全生产监督管理条例».Extra5
