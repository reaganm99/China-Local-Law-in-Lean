import Std

/- 《常州市天目湖保护条例》
常州市人民代表大会常务委员会 · 索引公布日 2021-04-16，施行日 2021-04-16
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b
-/

namespace LocalLaw.«江苏省».«常州市».«常州市天目湖保护条例»

/- 原文
第十条　核心保护区由下列区域构成：
（一）以沙河、大溪水库取水口为中心，半径五百米范围内的陆域和水域；
（二）沙河、大溪水库水域、岛屿和校核洪水位以下的区域。
-/

/- 核心保护区的范围。取水口五百米范围内的陆域和水域以及两座水库的水域、岛屿和校核洪水位以下的区域均属核心保护区。模型以距两个指定取水口中较近者的距离表示第一项条件。 -/
def inCoreProtectionArea (nearestIntakeDistanceMetres : Rat)
    (isLandOrWater reservoirWater reservoirIsland belowCheckFloodLevel : Bool) : Bool :=
  (isLandOrWater && decide (0 ≤ nearestIntakeDistanceMetres ∧ nearestIntakeDistanceMetres ≤ 500)) ||
    reservoirWater || reservoirIsland || belowCheckFloodLevel

theorem landAtRadiusBoundaryIncluded :
    inCoreProtectionArea 500 true false false false = true := by decide

example : inCoreProtectionArea 501 true false false false = false := by decide
example : inCoreProtectionArea 501 true false true false = true := by decide

/- 原文
第十三条　溧阳市自然资源和规划主管部门会同有关部门和单位组织编制天目湖保护规划，经溧阳市人民政府批准后，报溧阳市人民代表大会常务委员会备案。
天目湖保护规划应当明确保护区具体范围。
天目湖保护规划应当自本条例施行之日起一年内编制完成。
-/

/- 天目湖保护规划的编制、报批与备案。以事实输入表示会同编制、保护区具体范围、施行后一年内编制完成、市政府批准以及批准后向市人大常委会报备案。 -/
def protectionPlanSatisfiesArticle13
    (jointlyPrepared specifiesZoneBoundaries completedWithinOneYear
     approvedByMunicipalGovernment filedWithStandingCommitteeAfterApproval : Bool) : Bool :=
  jointlyPrepared && specifiesZoneBoundaries && completedWithinOneYear &&
    approvedByMunicipalGovernment && filedWithStandingCommitteeAfterApproval

theorem approvalAloneDoesNotCompleteFiling :
    protectionPlanSatisfiesArticle13 true true true true false = false := by decide

example : protectionPlanSatisfiesArticle13 true true true true true = true := by decide
example : protectionPlanSatisfiesArticle13 true true false true true = false := by decide

end LocalLaw.«江苏省».«常州市».«常州市天目湖保护条例»
