import Std

/- 《毕节市城市公园和广场管理条例》
毕节市人民代表大会常务委员会 · 索引公布日 2025-10-15，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a33285cea38e1
-/

namespace LocalLaw.«贵州省».«毕节市».«毕节市城市公园和广场管理条例»

/- 原文
第三条　本条例所称城市公园，是指城市内具备园林景观和服务设施，具有改善生态、美化环境、休闲游憩、健身娱乐、传承文化、保护资源、科普教育和应急避难等功能，向公众开放的场所，包括利用公园绿地建设的公园和其他纳入城市公园名录的公园。
本条例所称城市广场，是指城市内具有一定绿地规模、配置一定公共设施和景观设施，供公众游憩或者进行纪念、集会、应急避难等公共活动的开放性空间。
-/

/- 城市公园与广场定义。公园须在城市内向公众开放，具备园林景观、服务设施和所列功能，并以公园绿地建设或另纳入名录。 -/
def isUrbanPark (city publicAccess landscape facilities functions parkGreenSpace listed : Bool) : Bool := city && publicAccess && landscape && facilities && functions && (parkGreenSpace || listed)
theorem isUrbanParkRule : isUrbanPark true true true true true false true = true := by decide
example : isUrbanPark true true true true true false true = true := by decide
example : isUrbanPark true true true false true true false = false := by decide

/- 原文
第二十二条　城市公园和广场内禁止车辆进入停车场以外的区域，但下列车辆除外：
（一）残疾人轮椅车、儿童车等专用的非机动车；
（二）城市公园和广场内专用观光车辆；
（三）执行任务的公安、城市管理、消防、救护、抢险等特种车辆以及电力、水务、通信、养护、施工等作业车辆；
（四）设有绿道的城市公园和广场允许通行的非机动车。
除执行紧急任务的车辆外，准许进入城市公园和广场的车辆，应当按照规定的速度和路线行驶，在指定的地点停放。
-/

/- 停车场外车辆通行。停车场外须属于专用非机动车、专用观光车辆、执行任务或作业的所列车辆、或获准在有绿道区域通行的非机动车。 -/
def parkVehicleEntry (parkingArea specialNonMotor sightseeing assignedVehicle greenwayAllowed : Bool) : Bool := parkingArea || specialNonMotor || sightseeing || assignedVehicle || greenwayAllowed
theorem parkVehicleEntryRule : parkVehicleEntry false false true false false = true := by decide
example : parkVehicleEntry false false true false false = true := by decide
example : parkVehicleEntry false false false false false = false := by decide

end LocalLaw.«贵州省».«毕节市».«毕节市城市公园和广场管理条例»
