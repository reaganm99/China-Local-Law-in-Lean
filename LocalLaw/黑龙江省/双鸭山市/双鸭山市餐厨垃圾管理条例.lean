import Std

/- 《双鸭山市餐厨垃圾管理条例》
双鸭山市人民代表大会常务委员会 · 索引公布日 2022-12-27，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185852b664116a5
-/

namespace LocalLaw.«黑龙江省».«双鸭山市».«双鸭山市餐厨垃圾管理条例»

/- 原文
第二条　本条例所称餐厨垃圾是从事餐饮业服务、集体供餐、食品加工等单位和个人（以下简称餐厨垃圾产生单位）在生产和经营过程中产生的食物残余、食品加工废料和废弃食用油脂。
前款所称的废弃食用油脂，包括不可再食用的动植物油脂和各类油水混合物。
-/

/- 餐厨垃圾定义中油水混合物的归类。适格产生者在生产经营过程中产生的油水混合物，属于废弃食用油脂所涵盖的餐厨垃圾 -/
inductive Material where
  | foodResidue
  | foodProcessingScrap
  | inedibleAnimalOrPlantOil
  | oilWaterMixture
  | other
  deriving DecidableEq

def isCoveredKitchenWaste (coveredProducer fromProductionOrOperation : Bool)
    (material : Material) : Prop :=
  coveredProducer = true ∧ fromProductionOrOperation = true ∧
    (material = .foodResidue ∨ material = .foodProcessingScrap ∨
      material = .inedibleAnimalOrPlantOil ∨ material = .oilWaterMixture)

theorem mixturesFromCoveredActivityAreKitchenWaste (producer origin : Bool)
    (material : Material) (hProducer : producer = true) (hOrigin : origin = true)
    (hMixture : material = .oilWaterMixture) :
    isCoveredKitchenWaste producer origin material :=
  ⟨hProducer, hOrigin, Or.inr (Or.inr (Or.inr hMixture))⟩

example : isCoveredKitchenWaste true true .oilWaterMixture :=
  mixturesFromCoveredActivityAreKitchenWaste true true .oilWaterMixture rfl rfl rfl

example : ¬ isCoveredKitchenWaste true false .oilWaterMixture := by
  intro h
  cases h.2.1

end LocalLaw.«黑龙江省».«双鸭山市».«双鸭山市餐厨垃圾管理条例»
