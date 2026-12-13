import Std

/- 《莆田市湄洲岛保护管理条例》
莆田市人民代表大会常务委员会 · 索引公布日 2019-08-01，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4
-/

namespace LocalLaw.«福建省».«莆田市».«莆田市湄洲岛保护管理条例»

/- 原文
第十八条　岛上的车辆管理应当以生态环境承载力为前提，严格控制总量。全面推广使用清洁能源机动车，岛上现有的燃油机动车依法逐步淘汰。除军队车辆、武警部队车辆、制式警车、抢险救灾车辆以及专业作业车辆外，禁止其他燃油机动车上岛。
-/

/- 燃油机动车上岛禁令。军队车辆、武警部队车辆、制式警车、抢险救灾车辆和专业作业车辆属于燃油机动车上岛禁令的例外。 -/
inductive IslandVehicleClass where
  | military | armedPolice | markedPolice | emergencyRescue | specialistOperations | ordinary
  deriving DecidableEq

def islandEntryBanned (fuelPowered : Bool) (vehicleClass : IslandVehicleClass) : Bool :=
  fuelPowered && decide (vehicleClass = .ordinary)

theorem specialistVehicleExemptFromEntryBan (fuelPowered : Bool) :
    islandEntryBanned fuelPowered .specialistOperations = false := by
  cases fuelPowered <;> decide

example : islandEntryBanned true .ordinary = true := by decide
example : islandEntryBanned true .emergencyRescue = false := by decide

/- 原文
第十九条　岛上实行生活垃圾户分类投放、村（居）分类收集、镇分类运输和湄洲岛管委会分类处理。
湄洲岛管委会应当统筹规划，合理设置垃圾和危险废物等回收、堆放网点，统一进行减量化、资源化、无害化处理。
禁止向海域、陆域水体倾倒垃圾，丢弃废旧电池、农药包装废弃物等危险废物或者排放油类、酸液、碱液等污染物。
装运垃圾的车辆应当达到密闭运输要求，防止运载的垃圾遗撒。
-/

/- 垃圾运输车辆密闭要求。车辆装运垃圾时应当达到密闭运输要求。 -/
def satisfiesWasteVehicleRequirement (carriesWaste sealedTransport : Bool) : Bool :=
  !carriesWaste || sealedTransport

theorem wasteCarriageRequiresSealedTransport (sealedTransport : Bool) :
    satisfiesWasteVehicleRequirement true sealedTransport = sealedTransport := by
  simp [satisfiesWasteVehicleRequirement]

example : satisfiesWasteVehicleRequirement true true = true := by decide
example : satisfiesWasteVehicleRequirement true false = false := by decide

end LocalLaw.«福建省».«莆田市».«莆田市湄洲岛保护管理条例»


/- 《莆田市湄洲岛保护管理条例》
莆田市人民代表大会常务委员会 · 索引公布日 2019-08-01，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4
-/

namespace LocalLaw.«福建省».«莆田市».«莆田市湄洲岛保护管理条例».Extra15

/- 原文
第十五条　推进"智慧湄洲岛"建设，完善信息基础建设和信息数据资源，建立应用平台，推广人工智能新技术、新产品。
-/

/- 智慧湄洲岛建设。将完善信息基础建设和信息数据资源、建立应用平台及推广人工智能新技术和新产品分别纳入建设任务。 -/
def smartMeizhouTasks
    (informationInfrastructure dataResources applicationPlatform
      aiNewTechnology aiNewProducts : Bool) : Bool :=
  informationInfrastructure && dataResources && applicationPlatform &&
    aiNewTechnology && aiNewProducts

theorem smartMeizhouTasks_requireNewProductPromotion
    (infrastructure data platform technology : Bool) :
    smartMeizhouTasks infrastructure data platform technology false = false := by
  simp [smartMeizhouTasks]

example : smartMeizhouTasks true true true true true = true := by decide
example : smartMeizhouTasks true true false true true = false := by decide

end LocalLaw.«福建省».«莆田市».«莆田市湄洲岛保护管理条例».Extra15
