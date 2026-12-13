import Std

/- 《昌吉回族自治州城乡人居环境绿化条例》
昌吉回族自治州人民代表大会常务委员会 · 索引公布日 2019-12-20，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
-/

namespace LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州城乡人居环境绿化条例»

/- 原文
第二十七条　县（市）人民政府应当按照上一年度城乡人居环境绿化设施量和绿化养护定额，安排下一年度公共绿化的养护经费，养护经费应当专款专用。
县（市）人民政府应当根据行政村管护工作量，配备一到两名林木管护员。林木管护员由县（市）林业和草原主管部门管理，管护员工资从养护经费中列支。
-/

/- 县（市）公共绿化养护经费与行政村管护员配备。次年经费按上年设施量和养护定额安排，专款专用；按村管护工作量配备一至两人，工资从养护经费列支。 -/
def villageMaintenanceCompliant (usesPreviousYearFacilityCount usesMaintenanceQuota
    earmarked wagesFromMaintenanceFunds : Bool) (staffCount : Nat) : Prop :=
  usesPreviousYearFacilityCount = true ∧ usesMaintenanceQuota = true ∧
    earmarked = true ∧ wagesFromMaintenanceFunds = true ∧ 1 ≤ staffCount ∧ staffCount ≤ 2

theorem staffingCannotExceedTwo (staffCount : Nat)
    (h : villageMaintenanceCompliant true true true true staffCount) : staffCount ≤ 2 :=
  h.2.2.2.2.2

example : villageMaintenanceCompliant true true true true 2 := by unfold villageMaintenanceCompliant; decide
example : ¬ villageMaintenanceCompliant true true true true 3 := by unfold villageMaintenanceCompliant; decide

/- 原文
第三十二条　任何单位和个人不得擅自占用城市绿地。
临时占用城市绿地的期限不得超过一年。因特殊原因确需继续临时占用绿地的，应当提前一个月办理延长临时占用绿地的审批手续，延长时间不得超过一年。占用期满后，应当按照规定期限恢复绿化原状。
-/

/- 通常情形下城市绿地临时占用及其延长。初次临时占用最长一年；延长须有特殊原因且确需继续，提前一个月办理审批手续，延长最长一年。 -/
def temporaryGreenSpaceExtensionCompliant (specialReason continuedNeed
    filedAtLeastOneMonthBefore : Bool) (initialMonths extendedMonths : Nat) : Prop :=
  specialReason = true ∧ continuedNeed = true ∧ filedAtLeastOneMonthBefore = true ∧
    initialMonths ≤ 12 ∧ extendedMonths ≤ 12

theorem extensionOverOneYearFails (initialMonths extendedMonths : Nat)
    (h : 12 < extendedMonths) :
    ¬ temporaryGreenSpaceExtensionCompliant true true true initialMonths extendedMonths := by
  intro compliant
  exact (Nat.not_le_of_lt h) compliant.2.2.2.2

example : temporaryGreenSpaceExtensionCompliant true true true 12 12 := by unfold temporaryGreenSpaceExtensionCompliant; decide
example : ¬ temporaryGreenSpaceExtensionCompliant true true false 6 3 := by unfold temporaryGreenSpaceExtensionCompliant; decide

end LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州城乡人居环境绿化条例»


/- 《昌吉回族自治州城乡人居环境绿化条例》
昌吉回族自治州人民代表大会常务委员会 · 索引公布日 2019-12-20，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
-/

namespace LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州城乡人居环境绿化条例».Extra3

/- 原文
第三条　城乡人居环境绿化事业坚持创新、协调、绿色、开放、共享的发展理念，实行以人为本、生态优先，因地制宜、统筹规划，科学栽植、加强管护的原则。
-/

/- 城乡人居绿化原则。以人为本生态优先、因地制宜统筹规划并科学栽植加强管护 -/
def residentialGreeningPlanningPrinciples (residentCentered ecologyPriority adaptsToLocalConditions comprehensivePlanning scientificPlanting strengthenedStewardship : Bool) : Bool :=
  residentCentered && ecologyPriority && adaptsToLocalConditions && comprehensivePlanning && scientificPlanting && strengthenedStewardship

theorem residentialGreeningPlanningPrinciplesBoundary :
    residentialGreeningPlanningPrinciples true true true true true true = true ∧ residentialGreeningPlanningPrinciples true true true true true false = false := by decide

example : residentialGreeningPlanningPrinciples true true true true true true = true := by decide
example : residentialGreeningPlanningPrinciples true true true true true false = false := by decide

/- 原文
第十七条　居住区配套绿化的初期建设由开发单位建设，居住区后期的绿化养护和管理由业主、物业服务企业或者受委托的其他服务机构负责。
居住区绿化以种植乔木和亚乔木为主，规划绿地中胸径不小于5cm的乔木，每亩不少于四十株。
-/

/- 绿化初建及后期的责任分工。初建由开发单位负责，后期由业主、物业企业或受委托服务机构养护管理 -/
def residentialGreenCareAssignment (initialDevelopment developer laterMaintenance owner propertyServiceCompany entrustedProvider : Bool) : Bool :=
  (initialDevelopment && developer) || (laterMaintenance && (owner || propertyServiceCompany || entrustedProvider))

theorem residentialGreenCareAssignmentBoundary :
    residentialGreenCareAssignment true true true true true true = true ∧ residentialGreenCareAssignment true false false true true true = false := by decide

example : residentialGreenCareAssignment true true true true true true = true := by decide
example : residentialGreenCareAssignment true false false true true true = false := by decide

/- 原文
第二十二条　城市、乡镇、道路、村庄居民点、农田防护林绿化年配水纳入县（市）年度用水总量分配方案。绿化用水不低于二轮承包土地的用水定额。
城市、乡镇、村庄居民点绿化用水定额内水费，按二轮承包土地限额内水价执行。农田防护林、道路防护林等生态林灌溉用水水费采取先征后返，由财政适当予以补贴。
-/

/- 绿化用水分配与收费类别。规定用水列入县市年度分配，城镇居民点等定额内依承包土地限额价计费，生态林灌溉先征后返 -/
def greeningWaterBudgetAndFee (listedGreeningUse annualWaterAllocation coveredResidentialGreening withinQuota contractLandQuotaPrice ecologicalForestIrrigation levyThenRefund : Bool) : Bool :=
  (listedGreeningUse && annualWaterAllocation) || (coveredResidentialGreening && withinQuota && contractLandQuotaPrice) || (ecologicalForestIrrigation && levyThenRefund)

theorem greeningWaterBudgetAndFeeBoundary :
    greeningWaterBudgetAndFee true true true true true true true = true ∧ greeningWaterBudgetAndFee true false true true false true false = false := by decide

example : greeningWaterBudgetAndFee true true true true true true true = true := by decide
example : greeningWaterBudgetAndFee true false true true false true false = false := by decide

/- 原文
第三十条　农牧民在房前屋后、庭院内、自留地种植的林木和在其承包耕地上种植的用材林归农牧民所有，林木的采伐不需办理相关批准手续。
-/

/- 农牧民林木所有权及采伐手续。农牧民在列明房屋周边自留地种植林木或在承包耕地种的用材林归该农牧民所有，采伐不需相关批准 -/
def personalTreeOwnershipAndLogging (farmerOrHerder plantedAtListedHomeLocation plantedTimberInOwnContractedLand : Bool) : Bool :=
  farmerOrHerder && (plantedAtListedHomeLocation || plantedTimberInOwnContractedLand)

theorem personalTreeOwnershipAndLoggingBoundary :
    personalTreeOwnershipAndLogging true true true = true ∧ personalTreeOwnershipAndLogging false true true = false := by decide

example : personalTreeOwnershipAndLogging true true true = true := by decide
example : personalTreeOwnershipAndLogging false true true = false := by decide

/- 原文
第三十三条　林地承包经营权人或者林木所有权人可以对其林地承包经营权和林木所有权，依法进行流转经营或者出资合作。
-/

/- 林地经营权及林木所有权流转合作。合法权利人可依法流转经营或出资合作 -/
def forestRightsBusinessTransfer (forestLandContractOperationHolder treeOwner lawful businessTransfer capitalCooperation : Bool) : Bool :=
  (forestLandContractOperationHolder || treeOwner) && lawful && (businessTransfer || capitalCooperation)

theorem forestRightsBusinessTransferBoundary :
    forestRightsBusinessTransfer true true true true true = true ∧ forestRightsBusinessTransfer true true false true true = false := by decide

example : forestRightsBusinessTransfer true true true true true = true := by decide
example : forestRightsBusinessTransfer true true false true true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州城乡人居环境绿化条例».Extra3
