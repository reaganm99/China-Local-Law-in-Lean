import Std

/- 《新余市仙女湖水体保护条例》
新余市人民代表大会常务委员会 · 索引公布日 2018-04-09，施行日 2018-06-01
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13
-/

namespace LocalLaw.«江西省».«新余市».«新余市仙女湖水体保护条例»

/- 原文
第四条　饮用水源一级保护区、二级保护区的水质，适用《地表水环境质量标准》Ⅱ类水质标准;准保护区的水质，适用《地表水环境质量标准》Ⅲ类水质标准。
-/

/- 保护区水质标准。饮用水源一级和二级保护区均适用Ⅱ类标准，准保护区适用Ⅲ类标准。 -/
inductive XiannvLakeProtectionZone where
  | primary | secondary | buffer

def xiannvLakeWaterStandard : XiannvLakeProtectionZone → Nat
  | .primary | .secondary => 2
  | .buffer => 3

theorem xiannvLakeWaterStandardByZone :
    xiannvLakeWaterStandard .primary = 2 ∧
    xiannvLakeWaterStandard .secondary = 2 ∧
    xiannvLakeWaterStandard .buffer = 3 := ⟨rfl, rfl, rfl⟩

example : xiannvLakeWaterStandard .secondary = 2 := rfl
example : xiannvLakeWaterStandard .buffer ≠ 2 := by
  unfold xiannvLakeWaterStandard
  decide

/- 原文
第二十二条　仙女湖区管委会负责对其管理范围内的仙女湖水质进行日常巡查管理，打捞和处置湖面垃圾、水草等漂浮物，编制生态养鱼计划和实施有利于净化水质的鱼苗投放计划,取消承包养殖。在饮用水源二级保护区外合理划定准钓区域。
-/

/- 管委会管理职责及准钓区域。将管理范围内日常水质巡查和漂浮物处置、生态养鱼及鱼苗投放的计划职责、取消承包养殖和准钓区域的选址条件编码为义务要件。 -/
structure XiannvLakeCommitteeWork where
  routineWaterInspection : Bool
  floatingDebrisRemovalAndDisposal : Bool
  ecologicalFishFarmingPlanPrepared : Bool
  waterPurifyingStockingPlanImplemented : Bool
  contractFarmingCancelled : Bool
  fishingAreaReasonablyDesignated : Bool
  fishingAreaOutsideSecondaryZone : Bool

def xiannvLakeCommitteeWorkComplies
    (withinManagementArea : Bool) (work : XiannvLakeCommitteeWork) : Bool :=
  (!withinManagementArea ||
    (work.routineWaterInspection && work.floatingDebrisRemovalAndDisposal)) &&
  work.ecologicalFishFarmingPlanPrepared &&
  work.waterPurifyingStockingPlanImplemented &&
  work.contractFarmingCancelled &&
  work.fishingAreaReasonablyDesignated &&
  work.fishingAreaOutsideSecondaryZone

theorem xiannvLakeCommitteeRequirements (work : XiannvLakeCommitteeWork) :
    xiannvLakeCommitteeWorkComplies true work = true ↔
      work.routineWaterInspection = true ∧
      work.floatingDebrisRemovalAndDisposal = true ∧
      work.ecologicalFishFarmingPlanPrepared = true ∧
      work.waterPurifyingStockingPlanImplemented = true ∧
      work.contractFarmingCancelled = true ∧
      work.fishingAreaReasonablyDesignated = true ∧
      work.fishingAreaOutsideSecondaryZone = true := by
  simp [xiannvLakeCommitteeWorkComplies, and_assoc]

example : xiannvLakeCommitteeWorkComplies true ⟨true, true, true, true, true, true, true⟩
    = true := rfl
example : xiannvLakeCommitteeWorkComplies true ⟨true, true, true, true, true, true, false⟩
    = false := rfl

end LocalLaw.«江西省».«新余市».«新余市仙女湖水体保护条例»
