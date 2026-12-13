import Std

/- 《柳州市餐厨垃圾管理规定》
柳州市人民代表大会常务委员会 · 索引公布日 2021-12-01，施行日 2022-04-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913997aab568f
-/

namespace LocalLaw.«广西壮族自治区».«柳州市».«柳州市餐厨垃圾管理规定»

/- 原文
第三条　本规定所称餐厨垃圾，是指从事食品加工、餐饮服务、集体供餐活动的单位和个体工商户（以下简称餐厨垃圾产生者）在食品生产经营活动过程中产生的食物残余、食品加工废料、过期食品和废弃食用油脂。
前款所称废弃食用油脂，是指不可再食用的动植物油脂和各类油水混合物。
-/

/- 餐厨垃圾的来源和类别。单位或个体工商户从事食品加工、餐饮服务或集体供餐，在食品生产经营过程中产生的四类废弃物属于餐厨垃圾。 -/
inductive FoodBusiness where
  | processing | catering | groupMeals | other

inductive KitchenWasteKind where
  | leftovers | processingScrap | expiredFood | discardedEdibleOil | other

def isKitchenWaste (unitOrSoleProprietor duringFoodOperations : Bool)
    (business : FoodBusiness) (waste : KitchenWasteKind) : Bool :=
  let qualifyingBusiness :=
    match business with
    | .processing | .catering | .groupMeals => true
    | .other => false
  let qualifyingWaste :=
    match waste with
    | .leftovers | .processingScrap | .expiredFood | .discardedEdibleOil => true
    | .other => false
  unitOrSoleProprietor && duringFoodOperations && qualifyingBusiness && qualifyingWaste

theorem expiredFoodFromQualifyingActivity :
    isKitchenWaste true true .catering .expiredFood = true := rfl

example : isKitchenWaste true true .processing .processingScrap = true := rfl
example : isKitchenWaste true false .groupMeals .leftovers = false := rfl

end LocalLaw.«广西壮族自治区».«柳州市».«柳州市餐厨垃圾管理规定»
