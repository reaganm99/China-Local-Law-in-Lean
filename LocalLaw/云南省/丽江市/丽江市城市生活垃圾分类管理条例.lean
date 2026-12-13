import Std

/- 《丽江市城市生活垃圾分类管理条例》
丽江市人民代表大会常务委员会 · 索引公布日 2023-12-01，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
-/

namespace LocalLaw.«云南省».«丽江市».«丽江市城市生活垃圾分类管理条例»

/- 原文
第三条　本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。
工业固体废物、建筑垃圾、农业固体废物、危险废物等固体废物的管理，按照相关法律、法规和规定执行。
-/

/- 生活垃圾定义。固体废物按生活活动、生活服务或依法视同归类，列举的专门管理废物适用相应规定。 -/
def municipalWaste (solid household dailyService legallyDeemed : Bool) : Bool :=
  solid && (household || dailyService || legallyDeemed)

def separateWasteRules (industrial construction agricultural hazardous : Bool) : Bool :=
  industrial || construction || agricultural || hazardous

theorem deemed_waste_qualifies (household dailyService : Bool) :
    municipalWaste true household dailyService true = true := by
  simp [municipalWaste]

example : municipalWaste true false true false = true := by decide
example : municipalWaste false true true true = false := by decide
example : separateWasteRules false true false false = true := by decide
example : separateWasteRules false false false false = false := by decide

/- 原文
第四十三条　本条例下列用语的含义：
（一）可回收物，是指适宜回收、可循环利用的生活废弃物。主要包括废纸类、废塑料、废金属、废包装物、废旧纺织物、废弃电器电子产品、废玻璃、废纸塑铝复合包装等。
（二）厨余垃圾，包括家庭厨余垃圾、餐厨垃圾和其他厨余垃圾。家庭厨余垃圾是指居民家庭日常生活过程中产生的菜帮、菜叶、瓜果皮壳、剩菜剩饭、废弃食物等易腐性垃圾；餐厨垃圾是指相关企业和公共机构在食品加工、饮食服务、单位供餐等活动中，产生的食物残渣、食品加工废料和废弃食用油脂等；其他厨余垃圾是指农贸市场、农产品批发市场产生的蔬菜瓜果垃圾、腐肉、肉碎骨、水产品、畜禽内脏等。
（三）有害垃圾，是指对人体健康和自然环境造成直接或者潜在危害的生活废弃物。主要包括废电池（镉镍电池、氧化汞电池、铅蓄电池等），废荧光灯管（日光灯管、节能灯等），废温度计，废血压计，废药品及其包装物，废油漆、溶剂及其包装物，废杀虫剂、消毒剂及其包装物，废胶片及废相纸等。
（四）其他垃圾，是指除可回收物、厨余垃圾和有害垃圾以外的生活垃圾。
（五）大件垃圾，是指日常生活中产生的重量超过5千克或者体积大于0.2立方米或者长度超过1米，且整体性强而需要拆解后再利用或者处理的废旧家具等废弃物及各类废家用电器、电子产品等。
-/

/- 生活垃圾分类及大件垃圾。依生活废弃物性质和厨余产生场景分类；大件垃圾按整体性、拆解需要和三项任一超限认定。 -/
inductive KitchenOrigin where
  | householdDaily | foodProcessing | mealService | institutionalCatering | market | other
  deriving DecidableEq

inductive KitchenType where
  | household | catering | market
  deriving DecidableEq

def kitchenType (foodDiscard : Bool) (origin : KitchenOrigin) : Option KitchenType :=
  if foodDiscard then
    match origin with
    | .householdDaily => some .household
    | .foodProcessing | .mealService | .institutionalCatering => some .catering
    | .market => some .market
    | .other => none
  else none

def recyclableWaste (municipal suitableForRecovery reusable : Bool) : Bool :=
  municipal && suitableForRecovery && reusable

def harmfulWaste (municipal directHarm potentialHarm : Bool) : Bool :=
  municipal && (directHarm || potentialHarm)

def otherWaste (municipal recyclable kitchen harmful : Bool) : Bool :=
  municipal && !(recyclable || kitchen || harmful)

def bulkyWaste (daily cohesive needsDismantling : Bool)
    (grams cubicCentimeters millimeters : Nat) : Bool :=
  daily && cohesive && needsDismantling &&
    decide (5000 < grams ∨ 200000 < cubicCentimeters ∨ 1000 < millimeters)

theorem bulky_excludes_exact_thresholds :
    bulkyWaste true true true 5000 200000 1000 = false := by decide

example : bulkyWaste true true true 5000 200000 1001 = true := by decide
example : bulkyWaste true true false 5001 200000 1001 = false := by decide
example : kitchenType true .institutionalCatering = some .catering := by decide
example : kitchenType false .market = none := by decide
example : otherWaste true false false false = true := by decide
example : otherWaste true false true false = false := by decide

end LocalLaw.«云南省».«丽江市».«丽江市城市生活垃圾分类管理条例»
