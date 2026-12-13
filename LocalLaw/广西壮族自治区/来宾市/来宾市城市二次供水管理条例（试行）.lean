import Std

/- 《来宾市城市二次供水管理条例（试行）》
来宾市人民代表大会常务委员会 · 索引公布日 2023-04-12，施行日 2023-06-01
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0a3de1879d3
-/

namespace LocalLaw.«广西壮族自治区».«来宾市».«来宾市城市二次供水管理条例（试行）»

/- 原文
第三条　本条例所称城市二次供水，是指当城市居民生活用水对水压、水量的要求超过城市公共供水管网能力时，将城市公共供水经储存、加压后再供给用户的供水方式。
城市二次供水设施，是指为二次供水设置的水泵房、水箱（水池）、水泵机组、阀门、电控装置、消毒设备、压力水容器、供水管道、自动控制与监视系统等相关设备，包括建筑区划红线至二次供水设备的引入管道和用户终端计量装置（城市公共供水接入点除外）。
-/

/- 二次供水方式定义。当地居民生活用水的水压或水量需求超出公共供水管网能力时，公共供水经储存及加压后供用户使用 -/
def secondarySupply (pressureDemandExceeds volumeDemandExceeds publicWater stored pressurized supplied : Bool) : Bool :=
  (pressureDemandExceeds || volumeDemandExceeds) && publicWater && stored && pressurized && supplied
theorem storageWithoutPressurizationInsufficient :
    secondarySupply true true true true false true = false := by decide
example : secondarySupply true false true true true true = true := by decide
example : secondarySupply false false true true true true = false := by decide

/- 原文
第十四条　城市二次供水设施不得与消防、非生活用水等设施混用，水泵房应当独立设置，配套设置防入侵的技防、物防安全防范系统，实行封闭管理。
-/

/- 设施分设要求。二次供水设施不得与消防或非生活用水设施混用，水泵房须独立设置 -/
def meetsSeparationRequirement (sharedWithFireFacilities sharedWithNonDomesticWater independentPumpRoom : Bool) : Bool :=
  !sharedWithFireFacilities && !sharedWithNonDomesticWater && independentPumpRoom
theorem independentPumpRoomDoesNotCureSharing :
    meetsSeparationRequirement true false true = false := by decide
example : meetsSeparationRequirement false false true = true := by decide
example : meetsSeparationRequirement false false false = false := by decide

end LocalLaw.«广西壮族自治区».«来宾市».«来宾市城市二次供水管理条例（试行）»
