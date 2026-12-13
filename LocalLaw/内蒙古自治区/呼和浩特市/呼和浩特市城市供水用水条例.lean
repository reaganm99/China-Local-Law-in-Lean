import Std

/- 《呼和浩特市城市供水用水条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2025-10-11，施行日 2025-10-11
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市城市供水用水条例»

/- 原文
第十一条　建设工程配套建设的供水设施，应当与主体工程同步设计、同步施工、同步验收交付使用。
-/

/- 配套供水设施。检查设计、施工、验收交付使用三个阶段与主体工程是否同步 -/
def supplyStagesAligned (design construction acceptanceAndHandover : Bool) : Bool :=
  design && construction && acceptanceAndHandover

theorem handover_required :
    supplyStagesAligned true true false = false := rfl

example : supplyStagesAligned true true true = true := rfl
example : supplyStagesAligned true false true = false := rfl

/- 原文
第十四条　在分质分类供水规划确定的供水区域内，新建住宅应当配套建设双管网、直饮水（深度净化水）等供水设施，已建住宅具备改造条件的，逐步实现分质分类供水。
-/

/- 规划供水区域内的住宅。以是否位于规划区域、是否新建以及已建住宅是否具备改造条件分别建模 -/
inductive SupplyRequirement where
  | newFacilities
  | phasedSupply
  | outsideModeledCases

def housingSupplyRequirement
    (inPlanningArea newHousing retrofitEligible : Bool) : SupplyRequirement :=
  if inPlanningArea then
    if newHousing then .newFacilities
    else if retrofitEligible then .phasedSupply
    else .outsideModeledCases
  else .outsideModeledCases

theorem existing_eligible_uses_phased_supply :
    housingSupplyRequirement true false true = .phasedSupply := rfl

example : housingSupplyRequirement true true false = .newFacilities := rfl
example : housingSupplyRequirement true false false = .outsideModeledCases := rfl
example : housingSupplyRequirement false false true = .outsideModeledCases := rfl

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市城市供水用水条例»
