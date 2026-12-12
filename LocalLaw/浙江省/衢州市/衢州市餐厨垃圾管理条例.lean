import Std

/- 《衢州市餐厨垃圾管理条例》
衢州市人民代表大会常务委员会 · 索引公布日 2026-11-02，施行日 2026-11-02
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab447b556f
-/

namespace LocalLaw.«浙江省».«衢州市».«衢州市餐厨垃圾管理条例»

/- 原文
第二条　本条例所称餐厨垃圾，是指从事餐饮服务、集体供餐、食品生产加工等活动的单位（含个体工商户）在生产经营过程中产生的食物残余和废弃食用油脂。
废弃食用油脂是指不可再食用的动植物油脂和各类油水混合物。
-/

/- 餐厨垃圾定义。从产生单位、生产经营环节及废物类别判断 -/
inductive WasteKind where
  | foodRemnant | inedibleAnimalOrPlantOil | oilWaterMixture | other
  deriving DecidableEq

def isKitchenWaste (coveredBusiness generatedInOperations : Bool)
    (waste : WasteKind) : Bool :=
  coveredBusiness && generatedInOperations && decide (waste ≠ .other)

theorem oilWaterMixtureFromBusinessCounts (coveredBusiness generatedInOperations : Bool)
    (hBusiness : coveredBusiness = true) (hOperations : generatedInOperations = true) :
    isKitchenWaste coveredBusiness generatedInOperations .oilWaterMixture = true := by
  subst coveredBusiness
  subst generatedInOperations
  decide

example : isKitchenWaste true true .foodRemnant = true := by decide
example : isKitchenWaste true false .inedibleAnimalOrPlantOil = false := by decide
example : isKitchenWaste true true .other = false := by decide

end LocalLaw.«浙江省».«衢州市».«衢州市餐厨垃圾管理条例»
