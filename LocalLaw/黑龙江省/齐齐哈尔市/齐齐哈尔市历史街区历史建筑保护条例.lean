import Std

/- 《齐齐哈尔市历史街区历史建筑保护条例》
齐齐哈尔市人民代表大会常务委员会 · 索引公布日 2022-05-17，施行日 2022-05-17
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
-/

namespace LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市历史街区历史建筑保护条例»

/- 原文
第三十一条　历史建筑位于城市改造范围内的，城乡规划行政主管部门不得将其列在建设用地之外，产权人或者使用人享受该地段改造的同等政策，由政府按照国家、省、市相关政策予以征收安置，历史建筑予以保留。
-/

/- 城市改造中的历史建筑。对位于城市改造范围内的历史建筑，规划部门不得将其列在建设用地之外，历史建筑应予保留。 -/
def renewalPreservationComplies (inRenewalArea excludedFromConstructionLand retained : Bool) : Bool :=
  !inRenewalArea || (!excludedFromConstructionLand && retained)

theorem historicalBuildingCannotBeExcluded (retained : Bool) :
    renewalPreservationComplies true true retained = false := by
  cases retained <;> decide

example : renewalPreservationComplies true false true = true := by decide
example : renewalPreservationComplies true false false = false := by decide

/- 原文
第四十五条　历史建筑的所有权人和使用人应当按照历史建筑原有使用性质进行使用，确需改变使用性质的，应当经市住建部门批准并到相关部门办理手续。
-/

/- 历史建筑使用性质变更。确需改变历史建筑使用性质时，应经市住建部门批准并办理相关手续。 -/
def historicalBuildingUseComplies
    (originalUse changeNecessary housingAuthorityApproval proceduresCompleted : Bool) : Bool :=
  originalUse || (changeNecessary && housingAuthorityApproval && proceduresCompleted)

theorem approvalDoesNotReplaceProcedures (proceduresCompleted : Bool) :
    historicalBuildingUseComplies false true true proceduresCompleted = proceduresCompleted := by
  cases proceduresCompleted <;> decide

example : historicalBuildingUseComplies false true true true = true := by decide
example : historicalBuildingUseComplies false true true false = false := by decide

end LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市历史街区历史建筑保护条例»


/- 《齐齐哈尔市历史街区历史建筑保护条例》
齐齐哈尔市人民代表大会常务委员会 · 索引公布日 2022-05-17，施行日 2022-05-17
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
-/

namespace LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市历史街区历史建筑保护条例».Extra22

/- 原文
第二十二条　本市历史街区保护范围采取"核心保护范围"和"建设控制地带"二级保护的措施。
"核心保护范围"和"建设控制地带"在所编制的《历史街区保护规划》中划定。
-/

/- 历史街区两级保护规划。核心保护范围及建设控制地带在历史街区保护规划中划定 -/
def historicalDistrictProtectionPlanning (historicalDistrictPlan coreProtectedAreaDelineated constructionControlZoneDelineated : Bool) : Bool :=
  historicalDistrictPlan && coreProtectedAreaDelineated && constructionControlZoneDelineated

theorem historicalDistrictProtectionPlanningBoundary :
    historicalDistrictProtectionPlanning true true true = true ∧ historicalDistrictProtectionPlanning true true false = false := by decide

example : historicalDistrictProtectionPlanning true true true = true := by decide
example : historicalDistrictProtectionPlanning true true false = false := by decide

/- 原文
第三十三条　住建部门已接收，但尚未移交有关单位使用的历史建筑，由住建部门暂行管理。
-/

/- 住建部门暂行管理条件。住建部门已接收但尚未移交使用的历史建筑由其暂管 -/
def historicBuildingInterimCustody (historicBuilding receivedByHousingAuthority handedOverForUse : Bool) : Bool :=
  historicBuilding && receivedByHousingAuthority && !handedOverForUse

theorem historicBuildingInterimCustodyBoundary :
    historicBuildingInterimCustody true true false = true ∧ historicBuildingInterimCustody true true true = false := by decide

example : historicBuildingInterimCustody true true false = true := by decide
example : historicBuildingInterimCustody true true true = false := by decide

/- 原文
第五十一条　本条例实施前公布的保护建筑纳入历史建筑保护范围，但已列入文物保护单位的除外。
-/

/- 既有保护建筑纳入及例外。施行前公布的保护建筑纳入历史建筑保护，但已列为文物保护单位者除外 -/
def existingProtectedBuildingInclusion (publishedAsProtectedBeforeCommencement listedCulturalRelicProtectionUnit : Bool) : Bool :=
  publishedAsProtectedBeforeCommencement && !listedCulturalRelicProtectionUnit

theorem existingProtectedBuildingInclusionBoundary :
    existingProtectedBuildingInclusion true false = true ∧ existingProtectedBuildingInclusion true true = false := by decide

example : existingProtectedBuildingInclusion true false = true := by decide
example : existingProtectedBuildingInclusion true true = false := by decide

/- 原文
第五十二条　本条例所称"以上""以下"均含本数、本级在内。
-/

/- 以上以下均含本数本级。条文所称以上以下，包括本数或本级 -/
def closedBoundaryTerminology (termAbove termBelow sameNumber sameLevel : Bool) : Bool :=
  (termAbove || termBelow) && (sameNumber || sameLevel)

theorem closedBoundaryTerminologyBoundary :
    closedBoundaryTerminology true true true true = true ∧ closedBoundaryTerminology true true false false = false := by decide

example : closedBoundaryTerminology true true true true = true := by decide
example : closedBoundaryTerminology true true false false = false := by decide

end LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市历史街区历史建筑保护条例».Extra22
