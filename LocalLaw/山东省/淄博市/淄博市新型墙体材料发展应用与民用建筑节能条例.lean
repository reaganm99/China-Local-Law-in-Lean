import Std

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
淄博市人民代表大会常务委员会 · 索引公布日 2020-09-28，施行日 2020-09-28
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
-/

namespace LocalLaw.«山东省».«淄博市».«淄博市新型墙体材料发展应用与民用建筑节能条例»

/- 原文
第九条　鼓励研制、开发、引进、推广、使用建筑节能新技术、新工艺、新材料和新设备，限制使用或者禁止使用能源消耗高的技术、工艺、材料和设备。建设单位、设计单位、施工单位不得在民用建筑活动中使用国家、省列入禁止使用目录的技术、工艺、材料和设备。
-/

/- 民用建筑节能技术、工艺、材料和设备。鼓励节能创新；高耗能项目受限制或禁止；建设、设计和施工单位不得在民用建筑活动中使用国家或省目录所列禁用项目。 -/
inductive BuildingActor where
| developer | designer | contractor | other

inductive EnergyEfficiencyAction where
  | research | develop | introduce | promote | use

def encouragedEnergyEfficiencyAction (action : EnergyEfficiencyAction)
    (energySavingInnovation : Bool) : Bool :=
  match action, energySavingInnovation with
  | .research, true | .develop, true | .introduce, true | .promote, true | .use, true => true
  | _, _ => false

inductive EnergyUseControl where
  | restrictionOrProhibition | noHighConsumptionControl

def controlForEnergyConsumption (highConsumption : Bool) : EnergyUseControl :=
  if highConsumption then .restrictionOrProhibition else .noHighConsumptionControl

def catalogUseProhibited (actor : BuildingActor)
    (civilBuilding inNationalCatalog inProvincialCatalog : Bool) : Bool :=
  match actor with
  | .developer | .designer | .contractor =>
      civilBuilding && (inNationalCatalog || inProvincialCatalog)
  | .other => false

theorem eitherCatalogTriggersProhibition (national provincial : Bool)
    (listed : national || provincial = true) :
    catalogUseProhibited .developer true national provincial = true ∧
    catalogUseProhibited .designer true national provincial = true ∧
    catalogUseProhibited .contractor true national provincial = true := by
  simpa [catalogUseProhibited] using listed

example : catalogUseProhibited .contractor true false true = true := rfl
example : catalogUseProhibited .designer true false false = false := rfl
example : catalogUseProhibited .developer false true true = false := rfl

end LocalLaw.«山东省».«淄博市».«淄博市新型墙体材料发展应用与民用建筑节能条例»
