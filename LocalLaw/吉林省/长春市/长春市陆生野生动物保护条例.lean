import Std

/- 《长春市陆生野生动物保护条例》
长春市人民代表大会常务委员会 · 索引公布日 2020-08-28，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b
-/

namespace LocalLaw.«吉林省».«长春市».«长春市陆生野生动物保护条例»

/- 原文
第一条　为了保护陆生野生动物（以下简称野生动物），维护生物多样性和生态平衡，防范重大公共卫生风险，保障人民群众生命健康安全，推进生态文明建设，根据《中华人民共和国野生动物保护法》《全国人民代表大会常务委员会关于全面禁止非法野生动物交易、革除滥食野生动物陋习、切实保障人民群众生命健康安全的决定》等有关法律、法规的规定，结合本市实际，制定本条例。
-/

/- 保护目标。保护陆生野生动物并维护生物多样性和生态平衡 -/
def wildlifeProtectionPurpose (protectsTerrestrialWildlife maintainsBiodiversityAndBalance : Bool) : Bool :=
  protectsTerrestrialWildlife && maintainsBiodiversityAndBalance

theorem wildlifeProtectionPurposeRequiresMaintainsBiodiversityAndBalance (protectsTerrestrialWildlife : Bool) : wildlifeProtectionPurpose protectsTerrestrialWildlife false = false := by
  cases protectsTerrestrialWildlife <;> decide

example : wildlifeProtectionPurpose true true = true := by decide
example : wildlifeProtectionPurpose true false = false := by decide

/- 原文
第二条　本市行政区域内野生动物的保护和管理，适用本条例。
本条例规定保护的野生动物，是指国家、省重点保护的野生动物和有重要生态、科学、社会价值的野生动物。
前款规定保护的野生动物以外的野生动物，按照本条例规定管理。
本条例规定的野生动物及其制品，是指野生动物的整体（含卵、蛋）、部分及其衍生物。
-/

/- 第一款地域和事项范围。本市行政区域内野生动物保护和管理适用本条例 -/
def wildlifeRulesScope (withinCity concernsWildlifeProtectionOrManagement : Bool) : Bool :=
  withinCity && concernsWildlifeProtectionOrManagement

theorem wildlifeRulesScopeRequiresConcernsWildlifeProtectionOrManagement (withinCity : Bool) : wildlifeRulesScope withinCity false = false := by
  cases withinCity <;> decide

example : wildlifeRulesScope true true = true := by decide
example : wildlifeRulesScope true false = false := by decide

/- 原文
第十三条　禁止在野生动物主要生息、繁衍场所堆积、倾倒污染物，经批准建设的项目，其排放污染物不得超过规定的排放标准。
-/

/- 获批项目排放标准。主要生息、繁衍场所获批建设项目的排放不得超过标准 -/
def approvedProjectDischarge (isApprovedProjectInCoveredHabitat meetsDischargeLimit : Bool) : Bool :=
  !isApprovedProjectInCoveredHabitat || meetsDischargeLimit

theorem approvedProjectDischargeOnTrigger (meetsDischargeLimit : Bool) : approvedProjectDischarge true meetsDischargeLimit = meetsDischargeLimit := by
  cases meetsDischargeLimit <;> decide

example : approvedProjectDischarge true true = true := by decide
example : approvedProjectDischarge true false = false := by decide

/- 原文
第十六条　市、县（市）区野生动物保护主管部门、兽医主管部门，应当按照职责分工对野生动物疫源疫病进行监测，组织开展预测、预报等工作，并按照规定制定野生动物疫情应急预案，报同级人民政府批准。
市、县（市）区野生动物保护主管部门、兽医主管部门、卫生健康主管部门，应当按照职责分工负责与人畜共患传染病有关的动物传染病的防治管理工作。
-/

/- 第一款预案审批。主管部门将规定的野生动物疫情应急预案报同级政府批准 -/
def wildlifePlanApprovalDuty (isCoveredEmergencyPlan submittedToSameLevelGovernment : Bool) : Bool :=
  !isCoveredEmergencyPlan || submittedToSameLevelGovernment

theorem wildlifePlanApprovalDutyOnTrigger (submittedToSameLevelGovernment : Bool) : wildlifePlanApprovalDuty true submittedToSameLevelGovernment = submittedToSameLevelGovernment := by
  cases submittedToSameLevelGovernment <;> decide

example : wildlifePlanApprovalDuty true true = true := by decide
example : wildlifePlanApprovalDuty true false = false := by decide

/- 原文
第十八条　禁止使用毒药、爆炸物、电击或者电子诱捕装置以及猎套、猎夹、地枪、排铳等工具进行猎捕；禁止使用夜间照明行猎、歼灭性围猎、捣毁巢穴、火攻、烟熏、网捕等方法进行猎捕，但因科学研究确需网捕、电子诱捕的除外。
前款规定以外的禁止使用的猎捕工具和方法，由市、县（市）区人民政府规定并公布。
-/

/- 第二款补充禁止事项程序。补充禁止使用的工具和方法由市、县（市）区政府规定并公布 -/
def additionalHuntingRestrictions (setByCoveredGovernment published : Bool) : Bool :=
  setByCoveredGovernment && published

theorem additionalHuntingRestrictionsRequiresPublished (setByCoveredGovernment : Bool) : additionalHuntingRestrictions setByCoveredGovernment false = false := by
  cases setByCoveredGovernment <;> decide

example : additionalHuntingRestrictions true true = true := by decide
example : additionalHuntingRestrictions true false = false := by decide

/- 原文
第二十五条　人工繁育国家重点保护野生动物应当有利于物种保护及其科学研究，不得破坏野外种群资源，并根据野生动物习性确保其具有必要的活动空间和生息繁衍、卫生健康条件，具备与其繁育目的、种类、发展规模相适应的场所、设施、技术，符合有关技术标准和防疫要求，不得虐待野生动物。
-/

/- 国家重点保护动物人工繁育保护要求。繁育应有利于物种保护及其科研并避免破坏野外种群 -/
def breedingConservationRequirements (supportsConservationAndResearch preservesWildPopulations : Bool) : Bool :=
  supportsConservationAndResearch && preservesWildPopulations

theorem breedingConservationRequirementsRequiresPreservesWildPopulations (supportsConservationAndResearch : Bool) : breedingConservationRequirements supportsConservationAndResearch false = false := by
  cases supportsConservationAndResearch <;> decide

example : breedingConservationRequirements true true = true := by decide
example : breedingConservationRequirements true false = false := by decide

/- 原文
第二十六条　人工繁育野生动物应当遵守城市建设、环境保护和公共安全等有关规定。
-/

/- 建设和环境规定。人工繁育同时遵守城市建设和环境保护相关规定 -/
def breedingConstructionAndEnvironment (followsUrbanConstructionRules followsEnvironmentalRules : Bool) : Bool :=
  followsUrbanConstructionRules && followsEnvironmentalRules

theorem breedingConstructionAndEnvironmentRequiresFollowsEnvironmentalRules (followsUrbanConstructionRules : Bool) : breedingConstructionAndEnvironment followsUrbanConstructionRules false = false := by
  cases followsUrbanConstructionRules <;> decide

example : breedingConstructionAndEnvironment true true = true := by decide
example : breedingConstructionAndEnvironment true false = false := by decide

/- 原文
第二十八条　人工繁育野生动物的单位和个人，应当依法获取野生动物，不得擅自人工繁育非法获取的野生动物。
-/

/- 取得来源合法性。人工繁育单位和个人必须依法获取野生动物 -/
def breedingAcquisitionDuty (acquiredForArtificialBreeding lawfullyObtained : Bool) : Bool :=
  !acquiredForArtificialBreeding || lawfullyObtained

theorem breedingAcquisitionDutyOnTrigger (lawfullyObtained : Bool) : breedingAcquisitionDuty true lawfullyObtained = lawfullyObtained := by
  cases lawfullyObtained <;> decide

example : breedingAcquisitionDuty true true = true := by decide
example : breedingAcquisitionDuty true false = false := by decide

/- 原文
第二十九条　因科研、药用、展示等特殊情况，需要对野生动物进行非食用性利用的，应当按照国家有关规定实行严格审批和检疫检验。
-/

/- 非食用利用审批。特殊情况确需非食用性利用须按照国家规定实行严格审批 -/
def nonFoodUseApproval (isCoveredSpecialNonFoodUse strictApprovalUnderNationalRules : Bool) : Bool :=
  !isCoveredSpecialNonFoodUse || strictApprovalUnderNationalRules

theorem nonFoodUseApprovalOnTrigger (strictApprovalUnderNationalRules : Bool) : nonFoodUseApproval true strictApprovalUnderNationalRules = strictApprovalUnderNationalRules := by
  cases strictApprovalUnderNationalRules <;> decide

example : nonFoodUseApproval true true = true := by decide
example : nonFoodUseApproval true false = false := by decide

/- 原文
第三十二条　野生动物保护主管部门对依法没收的野生动物及其制品，除应当放生的以外，应当按照国家和省的有关规定处理。
-/

/- 没收后非放生处理。依法没收且不属应当放生的情形按国家和省有关规定处理 -/
def confiscationHandling (lawfullyConfiscatedAndNotForRelease handledUnderNationalAndProvincialRules : Bool) : Bool :=
  !lawfullyConfiscatedAndNotForRelease || handledUnderNationalAndProvincialRules

theorem confiscationHandlingOnTrigger (handledUnderNationalAndProvincialRules : Bool) : confiscationHandling true handledUnderNationalAndProvincialRules = handledUnderNationalAndProvincialRules := by
  cases handledUnderNationalAndProvincialRules <;> decide

example : confiscationHandling true true = true := by decide
example : confiscationHandling true false = false := by decide

end LocalLaw.«吉林省».«长春市».«长春市陆生野生动物保护条例»
