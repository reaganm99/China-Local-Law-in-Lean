import Std

/- 《秦皇岛市餐厨废弃物管理条例》
秦皇岛市人民代表大会常务委员会 · 索引公布日 2025-11-28，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b023cd8711614
-/

namespace LocalLaw.«河北省».«秦皇岛市».«秦皇岛市餐厨废弃物管理条例»

/- 原文
第三条　本条例所称餐厨废弃物，是指除居民日常生活以外的食品加工、餐饮服务、集体供餐等活动中产生的食物残余和废弃食用油脂等废弃物。
废弃食用油脂，是指不可再食用的动植物油脂和各类油水混合物。
-/

/- 餐厨废弃物的定义及适用范围。对食品加工、餐饮服务、集体供餐等活动产生的明确列举废弃物，居民日常生活来源不纳入本定义；不可再食用的动植物油脂与各类油水混合物均属于废弃食用油脂 -/
def discardedEdibleOil (nonEdibleAnimalOrPlantOil oilWaterMixture : Bool) : Bool :=
  nonEdibleAnimalOrPlantOil || oilWaterMixture

def listedKitchenWaste
    (residentialDailyLife listedFoodActivity foodResidue nonEdibleAnimalOrPlantOil
      oilWaterMixture : Bool) : Bool :=
  !residentialDailyLife && listedFoodActivity &&
    (foodResidue || discardedEdibleOil nonEdibleAnimalOrPlantOil oilWaterMixture)

theorem kitchenWasteDefinition (activity residue oil mixture : Bool) :
    listedKitchenWaste true activity residue oil mixture = false ∧
      (mixture = true → listedKitchenWaste false true residue oil mixture = true) := by
  cases activity <;> cases residue <;> cases oil <;> cases mixture <;> decide

example : listedKitchenWaste false true false false true = true := by decide
example : listedKitchenWaste true true true true true = false := by decide
example : listedKitchenWaste false false true true false = false := by decide

end LocalLaw.«河北省».«秦皇岛市».«秦皇岛市餐厨废弃物管理条例»
