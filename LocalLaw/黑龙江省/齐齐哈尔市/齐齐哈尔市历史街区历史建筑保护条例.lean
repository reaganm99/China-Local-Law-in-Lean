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
