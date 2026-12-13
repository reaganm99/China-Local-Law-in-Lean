import Std

/- 《南宁市居民生活用水二次供水管理规定》
南宁市人民代表大会常务委员会 · 索引公布日 2024-04-09，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cb1a9c443ef
-/

namespace LocalLaw.«广西壮族自治区».«南宁市».«南宁市居民生活用水二次供水管理规定»

/- 原文
第十八条　本规定所称二次供水设施，是指为居民住宅提供二次供水，从城市公共供水管道接入点至居民用户终端计量装置之间设置的管道以及相关附属设施，包括为二次供水设置的水泵房、供水管道及其附件、贮水设施、水泵、电器设备、电控装置、排水设施、通风装置、消毒设备、自动控制与监控系统、居民用户终端计量装置等，不包括城市公共供水管道接入点。
-/

/- 居民住宅二次供水设施定义的地理边界。为居民住宅二次供水设置的管道及其相关附属设施，终端计量装置纳入，公共供水管道接入点排除 -/
inductive SupplyLocation
  | publicConnection | betweenEndpoints | terminalMeter | outside

def withinFacilityDefinition (servesResidentialSecondarySupply : Bool)
    (location : SupplyLocation) : Bool :=
  match location with
  | .betweenEndpoints | .terminalMeter => servesResidentialSecondarySupply
  | .publicConnection | .outside => false

theorem connectionPointExcluded (serves : Bool) :
    withinFacilityDefinition serves .publicConnection = false := rfl

example : withinFacilityDefinition true .terminalMeter = true := rfl
example : withinFacilityDefinition false .betweenEndpoints = false := rfl

end LocalLaw.«广西壮族自治区».«南宁市».«南宁市居民生活用水二次供水管理规定»
