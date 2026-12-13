import Std

/- 《昆明市人民防空工程管理条例》
昆明市人民代表大会常务委员会 · 索引公布日 2023-12-14，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c909689477dbf
-/

namespace LocalLaw.«云南省».«昆明市».«昆明市人民防空工程管理条例»

/- 原文
第一条　为了加强人民防空工程管理，提高人民防空工程的战备效益、社会效益和经济效益，保护人民生命和财产安全，根据《中华人民共和国人民防空法》《云南省实施〈中华人民共和国人民防空法〉办法》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。将加强工程管理与保护人民生命财产安全列为目的 -/
def civilDefensePurpose (strengthenManagement protectLifeAndProperty : Bool) : Bool :=
  strengthenManagement && protectLifeAndProperty

theorem civilDefensePurposeRequiresStrengthenmanagement (strengthenManagement protectLifeAndProperty : Bool)
    (h : civilDefensePurpose strengthenManagement protectLifeAndProperty = true) : strengthenManagement = true := by
  simp [civilDefensePurpose, Bool.and_eq_true] at h
  exact h.1

example : civilDefensePurpose true true = true := by decide
example : civilDefensePurpose true false = false := by decide

/- 原文
第四条　市、县（市、区）人民政府应当组织人民防空主管部门会同自然资源规划部门共同编制人民防空工程建设专项规划，并将其纳入国土空间规划，同时在国土空间详细规划中明确人民防空工程主要建设指标。
-/

/- 规划编制程序。主管部门与自然资源规划部门共同编制并纳入国土空间规划 -/
def planningProcedure (jointlyPrepared includedInSpatialPlan : Bool) : Bool :=
  jointlyPrepared && includedInSpatialPlan

theorem planningProcedureRequiresJointlyprepared (jointlyPrepared includedInSpatialPlan : Bool)
    (h : planningProcedure jointlyPrepared includedInSpatialPlan = true) : jointlyPrepared = true := by
  simp [planningProcedure, Bool.and_eq_true] at h
  exact h.1

example : planningProcedure true true = true := by decide
example : planningProcedure true false = false := by decide

/- 原文
第五条　重要经济目标建设应当落实人民防空需要，其规划设计应当征求市、县（市、区）人民防空主管部门的意见。
本条例所称重要经济目标，包括重要的工矿企业、科研基地、交通枢纽、通信枢纽、桥梁、水库、仓库、电站等。
-/

/- 规划设计征求意见。重要经济目标的规划设计应征求人民防空主管部门意见 -/
def consultationCompliance (importantEconomicTarget authorityConsulted : Bool) : Bool :=
  !importantEconomicTarget || authorityConsulted

theorem consultationComplianceWhenTriggered (authorityConsulted : Bool)
    (h : consultationCompliance true authorityConsulted = true) : authorityConsulted = true := by
  simpa [consultationCompliance] using h

example : consultationCompliance true true = true := by decide
example : consultationCompliance true false = false := by decide
example : consultationCompliance false false = true := by decide

/- 原文
第八条　人民防空工程建设主体和所需经费来源按照下列规定确定：
（一）市、县（市、区）人民政府人民防空指挥工程、公用的人员掩蔽工程和疏散干道工程，由市、县（市、区）人民防空主管部门负责组织修建，所需经费由同级人民政府统筹安排；
（二）防空专业队、医疗救护、物资储备等专用工程，由有关部门分别负责组织修建，所需经费由有关部门自筹或者财政安排；
（三）有关单位负责修建本单位的人员与物资掩蔽工程，所需经费由有关单位承担；
（四）城镇开发边界范围内新建民用建筑应当依法修建防空地下室，由建设单位负责组织修建，所需经费由建设单位承担。
-/

/- 第四项建设责任和费用。依法负有修建义务的建设单位负责组织修建并承担经费 -/
def developerResponsibility (organizesConstruction fundsConstruction : Bool) : Bool :=
  organizesConstruction && fundsConstruction

theorem developerResponsibilityRequiresOrganizesconstruction (organizesConstruction fundsConstruction : Bool)
    (h : developerResponsibility organizesConstruction fundsConstruction = true) : organizesConstruction = true := by
  simp [developerResponsibility, Bool.and_eq_true] at h
  exact h.1

example : developerResponsibility true true = true := by decide
example : developerResponsibility true false = false := by decide

/- 原文
第九条　建设人民防空工程应当依法取得建设用地使用权。
结合地面民用建筑修建的防空地下室一般应当与地面建筑同步规划、设计、施工、验收，防空地下室可以按照国家标准在项目用地范围内统筹修建。
防空地下室的抗力等级和战时用途，由市、县（市、区）人民防空主管部门按照人民防空工程建设专项规划和工作需要确定，应当修建的防空地下室面积按照有关规定执行。
-/

/- 建设用地使用权。建设人民防空工程应依法取得建设用地使用权 -/
def landUseCompliance (buildsCivilDefenseProject holdsLawfulLandUseRight : Bool) : Bool :=
  !buildsCivilDefenseProject || holdsLawfulLandUseRight

theorem landUseComplianceWhenTriggered (holdsLawfulLandUseRight : Bool)
    (h : landUseCompliance true holdsLawfulLandUseRight = true) : holdsLawfulLandUseRight = true := by
  simpa [landUseCompliance] using h

example : landUseCompliance true true = true := by decide
example : landUseCompliance true false = false := by decide
example : landUseCompliance false false = true := by decide

/- 原文
第十一条　人民防空工程易地建设费纳入预算管理，统筹安排并专项用于防空地下室易地建设或者公共人民防空工程等人民防空建设，任何单位和个人不得侵占、挪用或者截留。
-/

/- 易地建设费预算管理。费用纳入预算管理并专项用于规定用途 -/
def relocationFeeManagement (budgeted usedForDesignatedPurpose : Bool) : Bool :=
  budgeted && usedForDesignatedPurpose

theorem relocationFeeManagementRequiresBudgeted (budgeted usedForDesignatedPurpose : Bool)
    (h : relocationFeeManagement budgeted usedForDesignatedPurpose = true) : budgeted = true := by
  simp [relocationFeeManagement, Bool.and_eq_true] at h
  exact h.1

example : relocationFeeManagement true true = true := by decide
example : relocationFeeManagement true false = false := by decide

/- 原文
第十二条　按照人民防空工程建设专项规划要求，新建人民防空工程应当与相邻地下工程连通的，由建设单位负责修建，所需经费纳入项目预算。
-/

/- 项目预算。规划要求连通时所需经费纳入项目预算 -/
def projectBudgetCompliance (planRequiresConnection costsInProjectBudget : Bool) : Bool :=
  !planRequiresConnection || costsInProjectBudget

theorem projectBudgetComplianceWhenTriggered (costsInProjectBudget : Bool)
    (h : projectBudgetCompliance true costsInProjectBudget = true) : costsInProjectBudget = true := by
  simpa [projectBudgetCompliance] using h

example : projectBudgetCompliance true true = true := by decide
example : projectBudgetCompliance true false = false := by decide
example : projectBudgetCompliance false false = true := by decide

/- 原文
第二十条　租赁使用人民防空工程的，出租人应当明确告知承租人该租赁物属于人民防空工程，以及应当承担的人民防空相关义务。
-/

/- 租赁告知。出租人须告知租赁物性质及承租人应承担的相关义务 -/
def leaseDisclosure (natureDisclosed obligationsDisclosed : Bool) : Bool :=
  natureDisclosed && obligationsDisclosed

theorem leaseDisclosureRequiresNaturedisclosed (natureDisclosed obligationsDisclosed : Bool)
    (h : leaseDisclosure natureDisclosed obligationsDisclosed = true) : natureDisclosed = true := by
  simp [leaseDisclosure, Bool.and_eq_true] at h
  exact h.1

example : leaseDisclosure true true = true := by decide
example : leaseDisclosure true false = false := by decide

/- 原文
第二十一条　除法律、法规另有规定外，人民防空工程维护管理责任人以及维护管理费用按照下列规定确定：
（一）市、县（市、区）人民政府人民防空指挥工程、公用的人员掩蔽工程和疏散干道工程，由市、县（市、区）人民防空主管部门负责维护和管理，所需费用列入同级财政预算；
（二）防空专业队、医疗救护、物资储备等专用工程以及本单位人员、物资掩蔽工程，由有关部门、单位负责维护管理并承担有关费用；
（三）防空地下室、社会投资建设的人民防空工程由投资人或者使用人按照有关规定负责维护管理并承担有关费用。
-/

/- 第三项维护责任与经费。投资人或使用人依法负责维护管理并承担相关费用 -/
def investorOrUserDuties (maintainsProject coversMaintenanceCosts : Bool) : Bool :=
  maintainsProject && coversMaintenanceCosts

theorem investorOrUserDutiesRequiresMaintainsproject (maintainsProject coversMaintenanceCosts : Bool)
    (h : investorOrUserDuties maintainsProject coversMaintenanceCosts = true) : maintainsProject = true := by
  simp [investorOrUserDuties, Bool.and_eq_true] at h
  exact h.1

example : investorOrUserDuties true true = true := by decide
example : investorOrUserDuties true false = false := by decide

/- 原文
第二十二条　市、县（市、区）人民防空主管部门应当与人民防空工程维护管理责任人签订人民防空工程维护管理责任书，明确维护管理责任的具体要求以及相关责任等内容。
-/

/- 责任书内容。签订的维护管理责任书须明确具体要求和相关责任 -/
def maintenanceAgreement (requirementsSpecified responsibilitiesSpecified : Bool) : Bool :=
  requirementsSpecified && responsibilitiesSpecified

theorem maintenanceAgreementRequiresRequirementsspecified (requirementsSpecified responsibilitiesSpecified : Bool)
    (h : maintenanceAgreement requirementsSpecified responsibilitiesSpecified = true) : requirementsSpecified = true := by
  simp [maintenanceAgreement, Bool.and_eq_true] at h
  exact h.1

example : maintenanceAgreement true true = true := by decide
example : maintenanceAgreement true false = false := by decide

/- 原文
第二十三条　市、县（市、区）人民防空主管部门履行监督管理职责时，有权采取下列措施：
（一）要求有关单位和个人提供与监督检查事项相关的文件资料；
（二）要求有关单位和个人就监督检查事项作出解释和说明；
（三）进入人民防空工程进行现场检查；
（四）责令有关单位和个人停止相关违法行为；
（五）法律、法规规定的其他措施。
-/

/- 监督文件资料相关性。按第一项要求提供的文件资料应当与检查事项相关 -/
def documentRequestCompliance (requestsDocumentsUnderItemOne documentsRelevant : Bool) : Bool :=
  !requestsDocumentsUnderItemOne || documentsRelevant

theorem documentRequestComplianceWhenTriggered (documentsRelevant : Bool)
    (h : documentRequestCompliance true documentsRelevant = true) : documentsRelevant = true := by
  simpa [documentRequestCompliance] using h

example : documentRequestCompliance true true = true := by decide
example : documentRequestCompliance true false = false := by decide
example : documentRequestCompliance false false = true := by decide

end LocalLaw.«云南省».«昆明市».«昆明市人民防空工程管理条例»


/- 《昆明市人民防空工程管理条例》
昆明市人民代表大会常务委员会 · 索引公布日 2023-12-14，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c909689477dbf
-/

namespace LocalLaw.«云南省».«昆明市».«昆明市人民防空工程管理条例».Extra6

/- 原文
第六条　城市公共绿地、广场、操场和市政道路开发利用地下空间的，应当充分考虑人民防空需要，兼顾人民防空功能，修建人民防空工程的面积不得低于地下总建筑面积的百分之五十。
-/

/- 行政面积门槛。列举公共场地地下开发，防空工程面积至少占地下总建筑面积50%。 -/
def coveredCivilDefenseArea6 (coveredPublicSite : Bool) (defenseArea totalUndergroundArea : Nat) : Bool :=
  coveredPublicSite && decide (totalUndergroundArea ≤ 2 * defenseArea)
theorem undergroundAreaThreshold6 : coveredCivilDefenseArea6 true 100 200 = true := by decide
example : coveredCivilDefenseArea6 true 101 200 = true := by decide
example : coveredCivilDefenseArea6 true 99 200 = false := by decide

/- 原文
第十八条　人民防空工程的平时使用不得减损防护效能，不得增加平战转换成本。
-/

/- 管理约束。人民防空工程平时使用不得降低防护效能或增加转换成本。 -/
def civilDefensePeacetimeConstraint18 (peacetimeUse reducedProtectiveEffectiveness higherConversionCost : Bool) : Bool := peacetimeUse && !reducedProtectiveEffectiveness && !higherConversionCost
theorem civilDefensePeacetimeConstraint18Positive : civilDefensePeacetimeConstraint18 true false false = true := rfl
example : civilDefensePeacetimeConstraint18 true false false = true := rfl
example : civilDefensePeacetimeConstraint18 true false true = false := rfl

end LocalLaw.«云南省».«昆明市».«昆明市人民防空工程管理条例».Extra6
