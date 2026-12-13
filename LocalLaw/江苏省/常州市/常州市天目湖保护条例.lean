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


/- 《常州市天目湖保护条例》
常州市人民代表大会常务委员会 · 索引公布日 2021-04-16，施行日 2021-04-16
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b
-/

namespace LocalLaw.«江苏省».«常州市».«常州市天目湖保护条例».Extra12

/- 原文
第十二条　一般保护区由核心保护区和重要保护区以外的沙河、大溪水库流域范围构成。
-/

/- 一般保护区的范围。一般保护区由沙河、大溪水库流域内扣除核心保护区和重要保护区后的范围构成。 -/
def inGeneralProtectionZone (inShaheOrDaxiWatershed inCore inImportant : Bool) :
    Bool :=
  inShaheOrDaxiWatershed && !inCore && !inImportant

theorem importantZoneExcludedFromGeneral (inWatershed inCore : Bool) :
    inGeneralProtectionZone inWatershed inCore true = false := by
  simp [inGeneralProtectionZone]

example : inGeneralProtectionZone true false false = true := rfl
example : inGeneralProtectionZone false false false = false := rfl

/- 原文
第二十九条　加强保护区内车辆管理，核心保护区和重要保护区禁止危险化学品运输车辆进入。
-/

/- 保护区车辆管理和危险化学品运输车辆禁入。加强保护区内车辆管理。危险化学品运输车辆进入核心保护区或重要保护区时触发本条禁入规则。 -/
def protectedZoneVehicleRules (inGeneral inCore inImportant transportsHazardousChemicals : Bool) :
    Bool × Bool :=
  (inGeneral || inCore || inImportant, transportsHazardousChemicals && (inCore || inImportant))

theorem importantZoneTriggersTransportBan (inGeneral inCore : Bool) :
    (protectedZoneVehicleRules inGeneral inCore true true).2 = true := by
  simp [protectedZoneVehicleRules]

example : protectedZoneVehicleRules true false false true = (true, false) := rfl
example : protectedZoneVehicleRules false true false true = (true, true) := rfl

end LocalLaw.«江苏省».«常州市».«常州市天目湖保护条例».Extra12
