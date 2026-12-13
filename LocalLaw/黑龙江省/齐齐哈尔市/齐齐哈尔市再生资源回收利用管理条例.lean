import Std

/- 《齐齐哈尔市再生资源回收利用管理条例》
齐齐哈尔市人民代表大会常务委员会 · 索引公布日 2022-05-17，施行日 2022-05-17
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4acf8e12c02
-/

namespace LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市再生资源回收利用管理条例»

/- 原文
第八条　设立再生资源回收经营场地应当符合本市行业发展、回收体系建设规划和环保要求，不得在城市主干道、排洪道、河道两侧以及水源保护区内建设或者设置再生资源回收集散市场；不得在城市主要道路两侧，学校、医院、铁路、矿区、码头、军事禁区、大型工矿企业等附近设立再生资源经营网点。
-/

/- 再生资源回收集散市场选址。选取集散市场的选址要求，经营场地须符合规划和环保要求，且不得选在条文所列限制地段。 -/
def collectionMarketSiteComplies
    (industryPlanning collectionNetworkPlanning environmentalRequirements restrictedLocation : Bool) : Bool :=
  industryPlanning && collectionNetworkPlanning && environmentalRequirements && !restrictedLocation

theorem restrictedLocationDefeatsMarketCompliance
    (industryPlanning collectionNetworkPlanning environmentalRequirements : Bool) :
    collectionMarketSiteComplies industryPlanning collectionNetworkPlanning environmentalRequirements true = false := by
  cases industryPlanning <;> cases collectionNetworkPlanning <;> cases environmentalRequirements <;> decide

example : collectionMarketSiteComplies true true true false = true := by decide
example : collectionMarketSiteComplies true true true true = false := by decide

/- 原文
第十八条　鼓励乡、镇建立废旧农膜回收站（点）和乡村田间垃圾收集设施，所回收的农村废旧农膜、塑料制品以及包装袋等应当定点堆放，定期处理。
-/

/- 回收的农村废旧塑料制品等。选取农村废旧农膜、塑料制品及包装袋等回收后的管理要求，定点堆放并定期处理。 -/
def ruralRecoveredMaterialComplies
    (coveredRecoveredMaterial designatedStorage regularProcessing : Bool) : Bool :=
  !coveredRecoveredMaterial || (designatedStorage && regularProcessing)

theorem designatedStorageRequiresRegularProcessing (regularProcessing : Bool) :
    ruralRecoveredMaterialComplies true true regularProcessing = regularProcessing := by
  cases regularProcessing <;> decide

example : ruralRecoveredMaterialComplies true true true = true := by decide
example : ruralRecoveredMaterialComplies true true false = false := by decide

end LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市再生资源回收利用管理条例»
