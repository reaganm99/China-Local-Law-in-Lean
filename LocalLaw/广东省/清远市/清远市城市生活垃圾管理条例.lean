import Std

/- 《清远市城市生活垃圾管理条例》
清远市人民代表大会常务委员会 · 索引公布日 2021-06-01，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a36c64b6703de
-/

namespace LocalLaw.«广东省».«清远市».«清远市城市生活垃圾管理条例»

/- 原文
第十五条　生活垃圾分类收集点应当设置规范的标志、标线，设置供电、供水和排污等设施，做好除尘、防臭、消毒工作，防止污染环境，满足收集运输作业要求和清洁要求。
-/

/- 生活垃圾分类收集点。收集点应具备规范标志标线和所列基础设施，落实除尘、防臭、消毒，并达到环境保护、收运及清洁要求。 -/
def collectionPointMeetsRequirements
    (standardSigns standardMarkings electricity water drainage
      dustControl odorControl disinfection pollutionPrevention
      collectionAndTransport cleanliness : Bool) : Bool :=
  standardSigns && standardMarkings && electricity && water && drainage &&
    dustControl && odorControl && disinfection && pollutionPrevention &&
    collectionAndTransport && cleanliness

theorem missingDrainageFails
    (signs markings electricity water dust odor disinfection prevention transport clean : Bool) :
    collectionPointMeetsRequirements signs markings electricity water false
      dust odor disinfection prevention transport clean = false := by
  simp [collectionPointMeetsRequirements]

example : collectionPointMeetsRequirements
    true true true true true true true true true true true = true := by decide

example : collectionPointMeetsRequirements
    true true true true true true true false true true true = false := by decide

end LocalLaw.«广东省».«清远市».«清远市城市生活垃圾管理条例»
