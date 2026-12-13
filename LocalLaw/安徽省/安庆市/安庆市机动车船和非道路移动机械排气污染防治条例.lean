import Std

/- 《安庆市机动车船和非道路移动机械排气污染防治条例》
安庆市人民代表大会常务委员会 · 索引公布日 2025-12-12，施行日 2026-06-05
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba086d20a4f05
-/

namespace LocalLaw.«安徽省».«安庆市».«安庆市机动车船和非道路移动机械排气污染防治条例»

/- 原文
第二十九条　农业机械以及因国防、应急救援等公共利益需要使用的机动车船和非道路移动机械，适用国家有关规定。
-/

/- 农业机械及因公共利益需要使用的有关车辆、船舶和机械。农业机械，或者因公共利益需要使用的机动车船或非道路移动机械，适用国家有关规定 -/
inductive EmissionEquipment where
  | agriculturalMachinery | motorVehicle | vessel | nonRoadMobileMachinery | other
def nationalEmissionRulesApply (equipment : EmissionEquipment) (publicInterestUse : Bool) : Bool :=
  match equipment with
  | .agriculturalMachinery => true
  | .motorVehicle | .vessel | .nonRoadMobileMachinery => publicInterestUse
  | .other => false
theorem agricultural_machinery_national_rules (publicInterestUse : Bool) :
    nationalEmissionRulesApply .agriculturalMachinery publicInterestUse = true := rfl
example : nationalEmissionRulesApply .vessel true = true := rfl
example : nationalEmissionRulesApply .vessel false = false := rfl

end LocalLaw.«安徽省».«安庆市».«安庆市机动车船和非道路移动机械排气污染防治条例»
