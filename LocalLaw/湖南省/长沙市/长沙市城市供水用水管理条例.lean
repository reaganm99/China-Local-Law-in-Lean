import Std

/- 《长沙市城市供水用水管理条例》
长沙市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
-/

namespace LocalLaw.«湖南省».«长沙市».«长沙市城市供水用水管理条例»

/- 原文
第十五条　用于城市供水的新设备、新管网投产前或者旧设备、旧管网改造后，城市供水企业必须严格进行清洗消毒，按国家规定检测合格后方可投入使用。
-/

/- 新投产或改造供水设施的投入使用条件。新设备、新管网投产前和旧设备、旧管网改造后，供水企业须完成清洗消毒且按国家规定检测合格。 -/
inductive SupplyFacilityChange where
  | newEquipment | newNetwork | renovatedEquipment | renovatedNetwork

def passesCommissioningRequirements
    (change : SupplyFacilityChange) (cleanedAndDisinfected nationalTestPassed : Bool) : Bool :=
  match change with
  | .newEquipment | .newNetwork | .renovatedEquipment | .renovatedNetwork =>
    cleanedAndDisinfected && nationalTestPassed

theorem listedFacilitiesRequireBothChecks (change : SupplyFacilityChange)
    (cleanedAndDisinfected nationalTestPassed : Bool) :
    passesCommissioningRequirements change cleanedAndDisinfected nationalTestPassed = true ↔
      cleanedAndDisinfected = true ∧ nationalTestPassed = true := by
  cases change <;> cases cleanedAndDisinfected <;> cases nationalTestPassed <;> decide

example : passesCommissioningRequirements .renovatedNetwork true true = true := by decide
example : passesCommissioningRequirements .newEquipment true false = false := by decide

end LocalLaw.«湖南省».«长沙市».«长沙市城市供水用水管理条例»
