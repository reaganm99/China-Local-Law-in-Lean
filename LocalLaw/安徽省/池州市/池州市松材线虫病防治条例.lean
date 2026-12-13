import Std

/- 《池州市松材线虫病防治条例》
池州市人民代表大会常务委员会 · 索引公布日 2022-10-14，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff808181844232f701844fbfb59a3710
-/

namespace LocalLaw.«安徽省».«池州市».«池州市松材线虫病防治条例»

/- 原文
第一条　为了保护池州市松林资源，维护自然生态安全，依据《中华人民共和国森林法》、国务院《植物检疫条例》《森林病虫害防治条例》和有关法律、行政法规，结合本市实际，制定本条例。
-/

/- 立法目的。条例旨在保护池州市松林资源并维护自然生态安全。 -/
def forestAndEcologyPurpose (protectsPineForests protectsEcologicalSafety : Bool) : Bool :=
  protectsPineForests && protectsEcologicalSafety

theorem forestAndEcologyPurposePositive : forestAndEcologyPurpose true true = true := by decide

example : forestAndEcologyPurpose true true = true := by decide
example : forestAndEcologyPurpose true false = false := by decide

/- 原文
第四条　市和县、区人民政府应当加强对松材线虫病防治工作的领导，建立健全松材线虫病防治工作协调机制，协调松材线虫病疫情处置、联防联治，并将松材线虫病防治经费纳入同级财政预算。
乡镇人民政府、街道办事处应当按照各自职责，组织开展松材线虫病防治工作。
各类开发区和自然保护地管理机构应当按照相关规定做好松材线虫病防治工作。
-/

/- 财政预算。市和县、区人民政府应将防治经费纳入同级财政预算。 -/
def fundingBudgetRequired (cityGovernment countyOrDistrictGovernment preventionFunding : Bool) : Bool :=
  (cityGovernment || countyOrDistrictGovernment) && preventionFunding

theorem fundingBudgetRequiredPositive : fundingBudgetRequired false true true = true := by decide

example : fundingBudgetRequired false true true = true := by decide
example : fundingBudgetRequired false false true = false := by decide

/- 原文
第五条　林业行政主管部门负责本行政区域内松材线虫病防治工作，开展松材线虫病防治知识和法律、法规的宣传，编制专项普查方案、制定防控应急预案并报本级人民政府批准后组织实施。
林业行政主管部门所属的林业有害生物防治检疫机构（以下简称林检机构）具体负责松材线虫病疫情监测预警、检验检疫、检疫执法以及相关技术服务、业务培训等工作。
-/

/- 行政方案批准。林业主管部门组织实施专项普查方案和防控应急预案前须取得本级政府批准。 -/
def mayOrganizePlanImplementation (surveyPlan emergencyPlan approvedBySameLevelGovernment : Bool) : Bool :=
  (surveyPlan || emergencyPlan) && approvedBySameLevelGovernment

theorem mayOrganizePlanImplementationPositive : mayOrganizePlanImplementation false true true = true := by decide

example : mayOrganizePlanImplementation false true true = true := by decide
example : mayOrganizePlanImplementation false true false = false := by decide

/- 原文
第七条　鼓励、支持单位和个人参与松材线虫病防治工作。
对在松材线虫病防治工作中及时报告疫情或者做出显著成绩的单位和个人，按照有关规定给予奖励。
-/

/- 奖励条件。单位或个人及时报告疫情或作出显著成绩的，按照有关规定给予奖励。 -/
def eligibleForReward (unitOrIndividual timelyReport notableContribution : Bool) : Bool :=
  unitOrIndividual && (timelyReport || notableContribution)

theorem eligibleForRewardPositive : eligibleForReward true false true = true := by decide

example : eligibleForReward true false true = true := by decide
example : eligibleForReward true false false = false := by decide

/- 原文
第九条　有关单位应当按照规定，开展松材线虫病疫情调查，及时向所在地林业行政主管部门报告疫情调查情况：
（一）国有林场负责其经营管理的松科植物及其制品的疫情调查；
（二）乡镇人民政府、街道办事处负责辖区内集体和个人所有的松科植物及其制品的疫情调查；
（三）各类开发区、自然保护地管理机构负责其管理范围内的松科植物及其制品的疫情调查；
（四）城市园林绿化部门负责城市公共绿化范围内的松科植物及其制品的疫情调查；
（五）交通运输、铁路部门配合公路、铁路用地范围内的松科植物及其制品的疫情调查。
-/

/- 调查情况报告。有调查职责的单位应及时向所在地林业行政主管部门报告调查情况。 -/
def surveyReportComplies (hasSurveyDuty timely filedWithLocalForestryAuthority : Bool) : Bool :=
  !hasSurveyDuty || (timely && filedWithLocalForestryAuthority)

theorem surveyReportCompliesPositive : surveyReportComplies true true true = true := by decide

example : surveyReportComplies true true true = true := by decide
example : surveyReportComplies true true false = false := by decide

/- 原文
第十三条　公路、铁路、水运、邮政、民航和其他从事运输的单位或者个人承运或者邮寄松科植物及其制品，应当凭《植物检疫证书》办理运递手续，无《植物检疫证书》或者货证不符的，不得运递。
-/

/- 运递证件。对条文所列货物办理运递须有植物检疫证书且货证相符。 -/
def mayProcessConsignment (certificatePresent consignmentMatches : Bool) : Bool :=
  certificatePresent && consignmentMatches

theorem mayProcessConsignmentPositive : mayProcessConsignment true true = true := by decide

example : mayProcessConsignment true true = true := by decide
example : mayProcessConsignment true false = false := by decide

/- 原文
第十五条　单位或者个人在松林及周边实施工程作业，如有使用松科植物及其制品承载、包装、铺垫、支撑、加固设施设备等情形的，应当事先将施工方案以及材料使用情况报送当地林检机构，林检机构应当依法进行松材线虫病检疫检查、查看有关资料和采样检验。
-/

/- 事先报送。在松林及周边工程使用条文所列材料时，应事先向当地林检机构报送施工方案和材料使用情况。 -/
def advanceFilingComplies (nearPineForest coveredMaterials filedPlanInAdvance filedMaterialUseInAdvance : Bool) : Bool :=
  !(nearPineForest && coveredMaterials) || (filedPlanInAdvance && filedMaterialUseInAdvance)

theorem advanceFilingCompliesPositive : advanceFilingComplies true true true true = true := by decide

example : advanceFilingComplies true true true true = true := by decide
example : advanceFilingComplies true true true false = false := by decide

/- 原文
第二十三条　本条例所称松材线虫病，是指通过松褐天牛等媒介昆虫携带松材线虫侵入感染松科植物而造成的一种毁灭性病害。
松科植物及其制品，是指可能感染松材线虫病或者被媒介昆虫寄生的树木及其制品，但不含经高温、高压等工艺处理的刨花板、纤维板。
疫木，是指松材线虫病疫区内未经除害处理的松科植物及其制品或者疫区外染疫的松科植物及其制品。
疫区，是指依照有关法律法规划定和公布的，以县级行政区为单位的松材线虫病发生区。
重点区域，是指经省人民政府划定并公布，需要特别保护的重点生态功能区。
-/

/- 重点区域定义。重点区域由省人民政府划定并公布，且为需要特别保护的重点生态功能区。 -/
def isKeyProtectionArea (designatedByProvince announcedByProvince keyEcologicalFunction needsSpecialProtection : Bool) : Bool :=
  designatedByProvince && announcedByProvince && keyEcologicalFunction && needsSpecialProtection

theorem isKeyProtectionAreaPositive : isKeyProtectionArea true true true true = true := by decide

example : isKeyProtectionArea true true true true = true := by decide
example : isKeyProtectionArea true false true true = false := by decide

end LocalLaw.«安徽省».«池州市».«池州市松材线虫病防治条例»
