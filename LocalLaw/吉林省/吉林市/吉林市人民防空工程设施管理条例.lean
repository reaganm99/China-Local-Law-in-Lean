import Std

/- 《吉林市人民防空工程设施管理条例》
吉林市人民代表大会常务委员会 · 索引公布日 2025-04-15，施行日 2025-04-15
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2240101f2
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市人民防空工程设施管理条例»

/- 原文
第十一条　结合民用建筑修建防空地下室的，必须列入该建设项目计划，所需资金应纳入建设项目的总投资计划。
-/

/- 建设项目计划与总投资计划。结合民用建筑修建防空地下室时，建设事项和所需资金分别纳入项目计划和总投资计划。 -/
def planningRequirementsSatisfied
    (builtWithCivilBuilding includedInProjectPlan includedInTotalInvestmentPlan : Bool) : Bool :=
  !builtWithCivilBuilding || (includedInProjectPlan && includedInTotalInvestmentPlan)

theorem projectPlanAloneInsufficient :
    planningRequirementsSatisfied true true false = false := rfl

example : planningRequirementsSatisfied true true true = true := rfl
example : planningRequirementsSatisfied true false true = false := rfl
example : planningRequirementsSatisfied false false false = true := rfl

/- 原文
第二十七条　使用公用人防工程设施的，须经人防主管部门批准，签订使用合同。使用单位人防工程设施的，须经人防主管部门审查同意。
未经人防主管部门批准，任何单位和个人不得转让和转租公用人防工程设施。
-/

/- 设施使用手续。公用设施使用须经主管部门批准并签订合同，单位设施使用须经主管部门审查同意。 -/
inductive FacilityOwnership where
  | publicFacility | unitFacility

def useProceduresSatisfied (ownership : FacilityOwnership)
    (approved reviewedAndAgreed contractSigned : Bool) : Bool :=
  match ownership with
  | .publicFacility => approved && contractSigned
  | .unitFacility => reviewedAndAgreed

theorem publicUseApprovalRequiresContract (reviewedAndAgreed : Bool) :
    useProceduresSatisfied .publicFacility true reviewedAndAgreed false = false := rfl

example : useProceduresSatisfied .publicFacility true false true = true := rfl
example : useProceduresSatisfied .publicFacility false true true = false := rfl
example : useProceduresSatisfied .unitFacility false true false = true := rfl
example : useProceduresSatisfied .unitFacility true false true = false := rfl

/- 原文
第三十三条　当事人对处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。逾期不申请复议，不提起诉讼，又不履行行政处罚决定的，依照有关法律规定予以强制执行。
-/

/- 处罚决定救济及强制执行条件。当事人不服处罚决定可依法申请复议或提起诉讼；逾期未申请复议、未提起诉讼且未履行决定时依法强制执行。 -/
def defaultEnforcementConditions
    (deadlineExpired requestedReconsideration broughtLitigation complied : Bool) : Bool :=
  deadlineExpired && !requestedReconsideration && !broughtLitigation && !complied

theorem reconsiderationPrecludesDefaultEnforcement
    (deadlineExpired broughtLitigation complied : Bool) :
    defaultEnforcementConditions deadlineExpired true broughtLitigation complied = false := by
  simp [defaultEnforcementConditions]

example : defaultEnforcementConditions true false false false = true := rfl
example : defaultEnforcementConditions true false true false = false := rfl
example : defaultEnforcementConditions false false false false = false := rfl
example : defaultEnforcementConditions true false false true = false := rfl

end LocalLaw.«吉林省».«吉林市».«吉林市人民防空工程设施管理条例»


/- 《吉林市人民防空工程设施管理条例》
吉林市人民代表大会常务委员会 · 索引公布日 2025-04-15，施行日 2025-04-15
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2240101f2
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市人民防空工程设施管理条例».Extra1

/- 原文
第一条　为加强人民防空工程设施的建设、管理和使用，适应未来战争需要，充分发挥社会和经济效益，根据有关法律、法规，结合我市实际，制定本条例。
-/

/- 立法目的的管理层面。加强人防设施建设管理使用，发挥社会和经济效益，依据有关法规并结合地方实际。 -/
def civilDefenseEnactmentPurposes (strengthensConstructionGovernance strengthensManagement strengthensUseGovernance promotesSocialBenefit promotesEconomicBenefit followsLegalFramework reflectsLocalConditions : Bool) : Bool :=
  strengthensConstructionGovernance && strengthensManagement && strengthensUseGovernance && promotesSocialBenefit && promotesEconomicBenefit && followsLegalFramework && reflectsLocalConditions

theorem civilDefenseEnactmentPurposesIff (strengthensConstructionGovernance strengthensManagement strengthensUseGovernance promotesSocialBenefit promotesEconomicBenefit followsLegalFramework reflectsLocalConditions : Bool) :
    civilDefenseEnactmentPurposes strengthensConstructionGovernance strengthensManagement strengthensUseGovernance promotesSocialBenefit promotesEconomicBenefit followsLegalFramework reflectsLocalConditions = true ↔ strengthensConstructionGovernance = true ∧ strengthensManagement = true ∧ strengthensUseGovernance = true ∧ promotesSocialBenefit = true ∧ promotesEconomicBenefit = true ∧ followsLegalFramework = true ∧ reflectsLocalConditions = true := by
  simp [civilDefenseEnactmentPurposes, Bool.and_eq_true, and_assoc]

example : civilDefenseEnactmentPurposes true true true true true true true = true := by decide
example : civilDefenseEnactmentPurposes false true true true true true true = false := by decide
example : civilDefenseEnactmentPurposes true false true true true true true = false := by decide
example : civilDefenseEnactmentPurposes true true false true true true true = false := by decide
example : civilDefenseEnactmentPurposes true true true false true true true = false := by decide
example : civilDefenseEnactmentPurposes true true true true false true true = false := by decide
example : civilDefenseEnactmentPurposes true true true true true false true = false := by decide
example : civilDefenseEnactmentPurposes true true true true true true false = false := by decide

/- 原文
第二条　本条例所称人民防空工程设施（以下简称人防工程设施）是指以各种形式投资建设的防空地道、坑道、地下室、大中型平战结合地下工程和口部伪装房、管理房及工程附属设施。
-/

/- 设施定义的投资与用途范围。本条例定义不限制投资形式；模型核对已归入条文明列类别的工程、管理用房或附属设施。 -/
inductive CivilFacilityCategory where
  | listedCivilDefenseProject | listedSupportBuilding | attachedFacility | other
  deriving DecidableEq
inductive FacilityInvestment where
  | publicFunds | privateFunds | mixedOrOther
def civilFacilityDefinition (_investment : FacilityInvestment) (category : CivilFacilityCategory) : Bool :=
  category != .other
theorem facilityCategoryIndependentOfInvestment (investment : FacilityInvestment) (category : CivilFacilityCategory) :
    civilFacilityDefinition investment category = true ↔ category ≠ .other := by
  cases category <;> simp [civilFacilityDefinition]
example : civilFacilityDefinition .privateFunds .attachedFacility = true := by decide
example : civilFacilityDefinition .publicFunds .other = false := by decide

/- 原文
第四条　人防工程设施的建设应着眼未来战争需要，实行长期准备、重点建设、平战结合的方针，坚持与城市建设相结合的原则。
-/

/- 建设管理方针。建设按长期准备、重点建设、平战结合方针，并与城市建设相结合。 -/
def civilDefenseConstructionPolicy (longTermPreparation prioritizesKeyConstruction integratesPeaceAndWartimeUse integratesWithUrbanConstruction : Bool) : Bool :=
  longTermPreparation && prioritizesKeyConstruction && integratesPeaceAndWartimeUse && integratesWithUrbanConstruction

theorem civilDefenseConstructionPolicyIff (longTermPreparation prioritizesKeyConstruction integratesPeaceAndWartimeUse integratesWithUrbanConstruction : Bool) :
    civilDefenseConstructionPolicy longTermPreparation prioritizesKeyConstruction integratesPeaceAndWartimeUse integratesWithUrbanConstruction = true ↔ longTermPreparation = true ∧ prioritizesKeyConstruction = true ∧ integratesPeaceAndWartimeUse = true ∧ integratesWithUrbanConstruction = true := by
  simp [civilDefenseConstructionPolicy, Bool.and_eq_true, and_assoc]

example : civilDefenseConstructionPolicy true true true true = true := by decide
example : civilDefenseConstructionPolicy false true true true = false := by decide
example : civilDefenseConstructionPolicy true false true true = false := by decide
example : civilDefenseConstructionPolicy true true false true = false := by decide
example : civilDefenseConstructionPolicy true true true false = false := by decide

/- 原文
第五条　市人民防空办公室是本市人防工程设施的主管部门。其主要职责是：
（一）贯彻执行有关人防工程设施的法律、法规、规章及政策；
（二）负责人防工程设施建设规划、计划的编制、审查工作；
（三）负责公用人防工程设施的建设、管理和使用；
（四）负责民用建筑防空地下室的新建、改建、扩建的审批；
（五）组织人防工程设施管理保护的宣传教育；
（六）监督检查指导各县（市、区）及单位人防工程设施的建设、管理和使用工作；
（七）会同有关部门查处破坏、危害人防工程设施的违法行为；
（八）有关法律、法规规定的其他职责。
各县级人防主管部门，负责本辖区人防工程设施的建设、管理和使用工作。
住房和城乡建设、发展和改革、规划和自然资源、市场监督管理、公安等有关部门，应按各自的职责配合人防主管部门做好人防工程设施的建设、管理和使用工作。
-/

/- 主管部门和协作分工。市人防主管部门负责法规执行、规划、公共设施、审批、宣传、监督和协同查处；县级主管部门主管辖区工作，其他部门依职配合。 -/
def civilDefenseAdministrativeResponsibilities (cityOfficeLeads implementsRules plansAndReviews administersPublicFacilities handlesRequiredApprovals organizesEducation supervisesAndGuides coordinatesEnforcement countiesAdministerOwnJurisdictions peerAuthoritiesCooperateWithinRemits : Bool) : Bool :=
  cityOfficeLeads && implementsRules && plansAndReviews && administersPublicFacilities && handlesRequiredApprovals && organizesEducation && supervisesAndGuides && coordinatesEnforcement && countiesAdministerOwnJurisdictions && peerAuthoritiesCooperateWithinRemits

theorem civilDefenseAdministrativeResponsibilitiesIff (cityOfficeLeads implementsRules plansAndReviews administersPublicFacilities handlesRequiredApprovals organizesEducation supervisesAndGuides coordinatesEnforcement countiesAdministerOwnJurisdictions peerAuthoritiesCooperateWithinRemits : Bool) :
    civilDefenseAdministrativeResponsibilities cityOfficeLeads implementsRules plansAndReviews administersPublicFacilities handlesRequiredApprovals organizesEducation supervisesAndGuides coordinatesEnforcement countiesAdministerOwnJurisdictions peerAuthoritiesCooperateWithinRemits = true ↔ cityOfficeLeads = true ∧ implementsRules = true ∧ plansAndReviews = true ∧ administersPublicFacilities = true ∧ handlesRequiredApprovals = true ∧ organizesEducation = true ∧ supervisesAndGuides = true ∧ coordinatesEnforcement = true ∧ countiesAdministerOwnJurisdictions = true ∧ peerAuthoritiesCooperateWithinRemits = true := by
  simp [civilDefenseAdministrativeResponsibilities, Bool.and_eq_true, and_assoc]

example : civilDefenseAdministrativeResponsibilities true true true true true true true true true true = true := by decide
example : civilDefenseAdministrativeResponsibilities false true true true true true true true true true = false := by decide
example : civilDefenseAdministrativeResponsibilities true false true true true true true true true true = false := by decide
example : civilDefenseAdministrativeResponsibilities true true false true true true true true true true = false := by decide
example : civilDefenseAdministrativeResponsibilities true true true false true true true true true true = false := by decide
example : civilDefenseAdministrativeResponsibilities true true true true false true true true true true = false := by decide
example : civilDefenseAdministrativeResponsibilities true true true true true false true true true true = false := by decide
example : civilDefenseAdministrativeResponsibilities true true true true true true false true true true = false := by decide
example : civilDefenseAdministrativeResponsibilities true true true true true true true false true true = false := by decide
example : civilDefenseAdministrativeResponsibilities true true true true true true true true false true = false := by decide
example : civilDefenseAdministrativeResponsibilities true true true true true true true true true false = false := by decide

/- 原文
第六条　公民战时有使用人防工程设施和享有人民防空保护的权利；平时有建设和保护人防工程设施的义务。
-/

/- 公民权利与义务。战时公民享有设施使用权和人防保护权；平时承担建设与保护义务。 -/
inductive CivilDefensePeriod where
  | peacetime | wartime
inductive CitizenPosition where
  | useRight | protectionRight | constructionDuty | preservationDuty
  deriving DecidableEq
def civilDefenseCitizenPosition : CivilDefensePeriod → List CitizenPosition
  | .peacetime => [.constructionDuty, .preservationDuty]
  | .wartime => [.useRight, .protectionRight]
theorem civilDefenseRightsAndDutiesByPeriod :
    CitizenPosition.useRight ∈ civilDefenseCitizenPosition .wartime ∧
    CitizenPosition.preservationDuty ∈ civilDefenseCitizenPosition .peacetime := by decide
example : CitizenPosition.protectionRight ∈ civilDefenseCitizenPosition .wartime := by decide
example : CitizenPosition.protectionRight ∉ civilDefenseCitizenPosition .peacetime := by decide

/- 原文
第八条　各级人民政府应将人防工程设施建设纳入国民经济和社会发展计划，根据未来战备需要按规定组织修建各种类型、配套的人防工程设施。
-/

/- 政府规划义务。各级政府将设施建设纳入国民经济和社会发展计划，依法依需组织配套建设。 -/
def civilDefensePlanningDuty (governmentAtEachLevel includedInEconomicAndSocialPlan organizesConstructionUnderRules providesSupportingFacilitiesBasedOnNeed : Bool) : Bool :=
  governmentAtEachLevel && includedInEconomicAndSocialPlan && organizesConstructionUnderRules && providesSupportingFacilitiesBasedOnNeed

theorem civilDefensePlanningDutyIff (governmentAtEachLevel includedInEconomicAndSocialPlan organizesConstructionUnderRules providesSupportingFacilitiesBasedOnNeed : Bool) :
    civilDefensePlanningDuty governmentAtEachLevel includedInEconomicAndSocialPlan organizesConstructionUnderRules providesSupportingFacilitiesBasedOnNeed = true ↔ governmentAtEachLevel = true ∧ includedInEconomicAndSocialPlan = true ∧ organizesConstructionUnderRules = true ∧ providesSupportingFacilitiesBasedOnNeed = true := by
  simp [civilDefensePlanningDuty, Bool.and_eq_true, and_assoc]

example : civilDefensePlanningDuty true true true true = true := by decide
example : civilDefensePlanningDuty false true true true = false := by decide
example : civilDefensePlanningDuty true false true true = false := by decide
example : civilDefensePlanningDuty true true false true = false := by decide
example : civilDefensePlanningDuty true true true false = false := by decide

/- 原文
第二十一条　任何单位和个人，必须遵守下列规定：
（一）不准向人防工程设施内及孔口附近排泄废水、废气、倾倒垃圾和便溺；
（二）不准在人防工程设施内存放易燃、易爆、剧毒、放射性和腐蚀性物品；
（三）不准损坏人防工程及其附属设备、设施；
（四）不准占用人防工程设施战备功能控制用地范围内的土地。
-/

/- 使用和保护禁令。按条文分别核对设施内及孔口附近排放、存放危险物、损坏设施及占用控制用地的禁令。 -/
inductive FacilityConduct where
  | dischargeOrDump | storeProhibitedMatter | damageFacility | occupyControlledLand | other
def civilFacilityConductBanned (conduct : FacilityConduct) (inside nearOpening isFacilityOrAttachment
    controlledLand : Bool) : Bool :=
  match conduct with
  | .dischargeOrDump => inside || nearOpening
  | .storeProhibitedMatter => inside
  | .damageFacility => isFacilityOrAttachment
  | .occupyControlledLand => controlledLand
  | .other => false
theorem facilityPollutionProhibitionIff (inside nearOpening a b : Bool) :
    civilFacilityConductBanned .dischargeOrDump inside nearOpening a b = true ↔
    inside = true ∨ nearOpening = true := by
  simp [civilFacilityConductBanned, Bool.or_eq_true]
example : civilFacilityConductBanned .dischargeOrDump false true false false = true := by decide
example : civilFacilityConductBanned .storeProhibitedMatter false true false false = false := by decide

/- 原文
第二十四条　市人防主管部门，应对管理范围内人防工程设施建立档案，建立健全人防工程设施管理制度，并实施监督检查。
-/

/- 档案制度及监督。市人防主管部门对管理范围内设施建档、健全制度、监督检查。 -/
def municipalFacilityOversight (underManagement archived governanceSystem inspections : Bool) : Bool :=
  !underManagement || (archived && governanceSystem && inspections)
theorem facilityRecordsAndOversightIff (archived governanceSystem inspections : Bool) :
    municipalFacilityOversight true archived governanceSystem inspections = true ↔
    archived = true ∧ governanceSystem = true ∧ inspections = true := by
  simp [municipalFacilityOversight, Bool.and_eq_true, and_assoc]
example : municipalFacilityOversight true true true true = true := by decide
example : municipalFacilityOversight true true true false = false := by decide

/- 原文
第二十五条　人防工程设施，除重要的指挥、通信枢纽工程设施外，均可有偿使用。
-/

/- 有偿使用例外。重要指挥工程与重要通信枢纽工程设施排除于本条有偿使用范围。 -/
def facilityPaidUse (civilFacility importantCommand importantCommunicationsHub : Bool) : Bool :=
  civilFacility && !importantCommand && !importantCommunicationsHub
theorem facilityPaidUseIff (civilFacility importantCommand importantCommunicationsHub : Bool) :
    facilityPaidUse civilFacility importantCommand importantCommunicationsHub = true ↔
    civilFacility = true ∧ importantCommand = false ∧ importantCommunicationsHub = false := by
  cases civilFacility <;> cases importantCommand <;> cases importantCommunicationsHub <;> decide
example : facilityPaidUse true false false = true := by decide
example : facilityPaidUse true false true = false := by decide

/- 原文
第三十一条　利用人防战备设施、设备等为社会服务所收取的使用费（租金）的标准和使用办法，按国家有关规定执行。
-/

/- 收费规范。用于社会服务所收使用费或租金的标准和使用办法均依国家有关规定。 -/
def civilDefenseFacilityFeeCompliance (feeStandardFollowsNationalRule feeUseFollowsNationalRule : Bool) : Bool :=
  feeStandardFollowsNationalRule && feeUseFollowsNationalRule

theorem civilDefenseFacilityFeeComplianceIff (feeStandardFollowsNationalRule feeUseFollowsNationalRule : Bool) :
    civilDefenseFacilityFeeCompliance feeStandardFollowsNationalRule feeUseFollowsNationalRule = true ↔ feeStandardFollowsNationalRule = true ∧ feeUseFollowsNationalRule = true := by
  simp [civilDefenseFacilityFeeCompliance, Bool.and_eq_true]

example : civilDefenseFacilityFeeCompliance true true = true := by decide
example : civilDefenseFacilityFeeCompliance false true = false := by decide
example : civilDefenseFacilityFeeCompliance true false = false := by decide

/- 原文
第三十二条　对违反本条例的，由人防主管部门会同有关部门或提请有关部门，按下列规定予以处罚；涉嫌犯罪的，依法追究刑事责任。
（一）违反第十二条规定，给予警告，并责令限期修建或者补建，不能修建、补建的，应当按照应建地下室工程造价交纳易地建设费，由人民防空主管部门统一修建；逾期不修建、补建或者不交纳易地建设费的，按应建地下室工程造价的百分之五并处罚款，但最高不得超过十万元。
（二）违反第十三条、第十七条规定，建设、维护人防工程设施未达到规定标准的，由县级以上人民防空主管部门对当事人给予警告，并责令限期改正违法行为，可以对个人并处五千元以下的罚款、对单位并处一万元至五万元的罚款；造成损失的，应当依法赔偿损失。
（三）违反第十九条规定，随意侵占或拆除人防工程设施的，应对当事人予以警告，并责令限期改正违法行为，侵占人民防空工程面积一百平方米以下的，对个人处以三千元以下罚款，对单位处以一万元以上三万元以下罚款；侵占一百平方米以上的，对个人处以三千元以上五千元以下罚款，对单位处以三万元以上五万元以下罚款。
（四）违反第二十条规定，不按规定回填或封闭已报废人防工程设施的，除限期回填或封闭外，并视情节，处以五千元至一万元的罚款。
（五）违反第二十一条第一项规定，向人防工程设施内排泄废水、废气、倾倒垃圾的，除责令限期清除外，对个人处以三千元以下罚款，对单位处以一万元以上三万元以下罚款；情节严重的，对个人处以三千元以上五千元以下罚款，对单位处以三万元以上五万元以下罚款。
（六）违反第二十一条第二项规定，在人防工程设施内存放易燃、易爆、剧毒等物品尚不构成犯罪的，依照《中华人民共和国治安管理处罚法》的有关规定处罚。
（七）违反第二十一条第三项规定，损坏人防工程设施及附属设备的，对当事人给予警告，并责令限期改正违法行为，可以对个人并处五千元以下的罚款、对单位并处一万元至五万元的罚款；造成损失的，应当依法赔偿损失。
（八）违反第二十一条第四项规定，占用人防工程设施战备功能控制用地修建建（构）筑物的，对当事人给予警告，并责令限期改正违法行为，可以对个人并处五千元以下的罚款、对单位并处一万元至五万元的罚款；造成损失的，应当依法赔偿损失。
（九）违反第二十二条规定，在危及人防工程设施安全范围内采石、挖沙、取土，擅自埋设管线及修建地面工程设施的，对当事人给予警告，并责令限期改正违法行为，可以对个人并处五千元以下的罚款、对单位并处一万元至五万元的罚款；造成损失的，应当依法赔偿损失。
（十）违反第二十三条规定，擅自改造人防工程设施的，对当事人给予警告，并责令限期改正违法行为，可以对个人并处五千元以下的罚款、对单位并处一万元至五万元的罚款；造成损失的，应当依法赔偿损失。
（十一）违反第二十九条规定，按安全防火有关规定处罚。
-/

/- 执法程序与分支节选。人防主管部门会同或提请有关部门处罚，涉嫌犯罪依法追责；以排污分支核对限期清除及按个人、单位和情节区分的罚款。 -/
def civilFacilityEnforcement (ordinanceViolation suspectedCrime cooperates requestsOtherAuthority
    pursuesCriminalResponsibilityLawfully : Bool) : Bool :=
  (!ordinanceViolation || cooperates || requestsOtherAuthority) &&
  (!suspectedCrime || pursuesCriminalResponsibilityLawfully)
def pollutionPenalty (organization serious : Bool) (amount : Nat) : Prop :=
  match organization, serious with
  | false, false => amount ≤ 3000
  | false, true => 3000 ≤ amount ∧ amount ≤ 5000
  | true, false => 10000 ≤ amount ∧ amount ≤ 30000
  | true, true => 30000 ≤ amount ∧ amount ≤ 50000
def pollutionRemedy (organization serious removalOrdered : Bool) (amount : Nat) : Prop :=
  removalOrdered = true ∧ pollutionPenalty organization serious amount
theorem seriousOrganizationPollutionPenalty (removalOrdered : Bool) (amount : Nat) :
    pollutionRemedy true true removalOrdered amount ↔
    removalOrdered = true ∧ 30000 ≤ amount ∧ amount ≤ 50000 := by rfl
example : pollutionRemedy true true true 50000 := by unfold pollutionRemedy pollutionPenalty; decide
example : ¬ pollutionRemedy true true true 50001 := by unfold pollutionRemedy pollutionPenalty; decide
example : civilFacilityEnforcement true true true false false = false := by decide

end LocalLaw.«吉林省».«吉林市».«吉林市人民防空工程设施管理条例».Extra1
