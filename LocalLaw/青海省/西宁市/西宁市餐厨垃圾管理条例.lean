import Std

/- 《西宁市餐厨垃圾管理条例》
西宁市人民代表大会常务委员会 · 索引公布日 2021-05-12，施行日 2021-05-12
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
-/

namespace LocalLaw.«青海省».«西宁市».«西宁市餐厨垃圾管理条例»

/- 原文
第二条　本条例所称餐厨垃圾，是指从事餐饮业、单位供餐、食品加工、屠宰加工等单位和个人（以下简称餐厨垃圾产生单位）在生产和经营过程中产生的食物残余、食品加工废料、屠宰加工废料和废弃食用油脂。
前款所称的废弃食用油脂，包括不可再食用的动植物油脂和各类油水混合物。
-/

/- 餐厨垃圾定义。餐厨垃圾须来自规定类型单位或个人的生产经营，并属于列举的废弃物。 -/
inductive Waste where
  | leftovers | foodScraps | slaughterScraps | inedibleOil | oilWater | other
def kitchenWaste (coveredProducer inBusiness : Bool) (waste : Waste) : Bool :=
  coveredProducer && inBusiness && (match waste with
    | .other => false
    | _ => true)
theorem businessOilWaterWaste : kitchenWaste true true .oilWater = true := by decide
example : kitchenWaste true true .foodScraps = true := by decide
example : kitchenWaste true false .leftovers = false := by decide

end LocalLaw.«青海省».«西宁市».«西宁市餐厨垃圾管理条例»
