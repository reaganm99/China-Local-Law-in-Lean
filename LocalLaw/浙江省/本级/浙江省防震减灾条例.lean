import Std

/- 《浙江省防震减灾条例》
浙江省人民代表大会常务委员会 · 索引公布日 2021-03-26，施行日 2021-03-26
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d99fe1921ed8
-/

namespace LocalLaw.«浙江省».«本级».«浙江省防震减灾条例»

/- 原文
第十五条　下列区域所在的市、县人民政府应当安排必要的经费和技术力量，组织制定地震小区划图：
（一）地震重点监视防御区内的城市、镇规划区；
（二）位于地震活动断层等复杂地质条件区域内的城市、镇规划区；
（三）需要开发利用但现有地震资料无法确定抗震设防要求的海岛、海域等区域。
-/

/- 市、县政府组织制定地震小区划图的适用区域。前两项要求属于城市、镇规划区，第三项同时要求开发利用需求及地震资料不足 -/
def requiresMicrozonation (urbanOrTownPlan priorityZone complexGeology
    islandSeaOrSimilar developmentNeeded insufficientData : Bool) : Bool :=
  (urbanOrTownPlan && (priorityZone || complexGeology)) ||
    (islandSeaOrSimilar && developmentNeeded && insufficientData)

theorem developmentAreaRequiresMicrozonation (priorityZone complexGeology : Bool) :
    requiresMicrozonation false priorityZone complexGeology true true true = true := by
  rfl

example : requiresMicrozonation true false true false false false = true := by decide
example : requiresMicrozonation false true true true true false = false := by decide

/- 原文
第十八条　不需要进行地震安全性评价的建设工程，按照地震动参数区划图或者地震小区划图确定抗震设防要求。其中，学校、幼儿园、养老院、医院、机场、车站、体育场馆、大型商场、大型娱乐场所等人员密集场所的建设工程，应当按照国家有关规定，在当地建筑抗震设防要求的基础上提高一档进行抗震设防。
-/

/- 无需地震安全性评价的人员密集场所工程。在按区划图确定的当地抗震设防要求上提高一档 -/
def mappedSeismicTier (requiresSafetyEvaluation crowdedVenue : Bool)
    (localTier : Nat) : Option Nat :=
  if requiresSafetyEvaluation then none
  else if crowdedVenue then some (localTier + 1)
  else some localTier

theorem crowdedProjectRaisesTier (localTier : Nat) :
    mappedSeismicTier false true localTier = some (localTier + 1) := by
  rfl

example : mappedSeismicTier false true 6 = some 7 := by decide
example : mappedSeismicTier false false 6 = some 6 := by decide
example : mappedSeismicTier true true 6 = none := by decide

end LocalLaw.«浙江省».«本级».«浙江省防震减灾条例»
