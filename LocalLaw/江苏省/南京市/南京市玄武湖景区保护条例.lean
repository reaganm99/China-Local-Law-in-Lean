import Std

/- 《南京市玄武湖景区保护条例》
南京市人民代表大会常务委员会 · 索引公布日 2010-06-22
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac
-/

namespace LocalLaw.«江苏省».«南京市».«南京市玄武湖景区保护条例»

/- 原文
第二十二条　玄武湖常规水位应当保持在黄海标高十点二米、正负五厘米范围内。水位不足或者超出范围时，玄武湖管理机构应当告知城市排水行政主管部门，城市排水行政主管部门应当及时引水、排水。
-/

/- 玄武湖常规水位。以厘米表示黄海标高，常规水位须在1015至1025厘米之间，含端点。超出范围时启动告知及相应引水或排水。 -/
def normalWaterLevel (centimeters : Int) : Bool :=
  decide (1015 ≤ centimeters ∧ centimeters ≤ 1025)

theorem normalWaterLevelIncludesEndpoints :
    normalWaterLevel 1015 = true ∧ normalWaterLevel 1025 = true := by
  decide

example : normalWaterLevel 1020 = true := by decide
example : normalWaterLevel 1014 = false := by decide
example : normalWaterLevel 1026 = false := by decide

/- 原文
第三十一条　在景区开展大型游乐、体育活动，拍摄商业性影视作品等，应当在指定的时间、区域内进行。
-/

/- 景区大型游乐、体育活动和商业性影视拍摄等活动。适用活动同时满足指定时间和指定区域要求。 -/
def meetsActivityTimingAndArea (designatedTime designatedArea : Bool) : Bool :=
  designatedTime && designatedArea

theorem designatedTimeStillRequiresDesignatedArea (area : Bool) :
    meetsActivityTimingAndArea true area = area := by
  cases area <;> decide

example : meetsActivityTimingAndArea true true = true := by decide
example : meetsActivityTimingAndArea false true = false := by decide
example : meetsActivityTimingAndArea true false = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市玄武湖景区保护条例»


/- 《南京市玄武湖景区保护条例》
南京市人民代表大会常务委员会 · 索引公布日 2010-06-22
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac
-/

namespace LocalLaw.«江苏省».«南京市».«南京市玄武湖景区保护条例».Extra2

/- 原文
第二条　玄武湖景区（以下简称景区）是南京钟山风景名胜区的组成部分，其范围以玄武湖公园为主体，东面、北面至龙蟠路（包括神策门公园），西面、南面至明城墙，以及九华山公园、鸡鸣寺、北极阁公园。
景区外围控制地带的范围为东面至龙蟠路以东一百米，北面至沪宁铁路，西面至中央路，南面至北京东路，以及玄武湖至紫金山、鼓楼至北极阁的景观走廊。
-/

/- 主范围与另列的九华山公园、鸡鸣寺、北极阁公园属于玄武湖景区。。主范围与另列的九华山公园、鸡鸣寺、北极阁公园属于玄武湖景区。 -/
def scenicArea (mainArea jiuhuashan jiming beijiGe : Bool) : Bool := mainArea || jiuhuashan || jiming || beijiGe
theorem scenicArea_criteria (mainArea jiuhuashan jiming beijiGe : Bool) : scenicArea mainArea jiuhuashan jiming beijiGe = (mainArea || jiuhuashan || jiming || beijiGe) := rfl
example : scenicArea false false true false = true := by decide
example : scenicArea false false false false = false := by decide

/- 原文
第三十三条　除景区的观光游览和养护车辆，抢险、消防、治安等执行公务的特种车辆以及残疾人专用非机动车辆外，其他车辆禁止进入玄武湖公园。
-/

/- 观光游览、养护、执行公务的特种车辆及残疾人专用非机动车辆可进入玄武湖公园。。观光游览、养护、执行公务的特种车辆及残疾人专用非机动车辆可进入玄武湖公园。 -/
def vehicleException (sightseeing maintenance specialVehicle officialDuty dedicatedAccessible nonMotorized : Bool) : Bool := sightseeing || maintenance || (specialVehicle && officialDuty) || (dedicatedAccessible && nonMotorized)
theorem vehicleException_criteria (sightseeing maintenance specialVehicle officialDuty dedicatedAccessible nonMotorized : Bool) : vehicleException sightseeing maintenance specialVehicle officialDuty dedicatedAccessible nonMotorized = (sightseeing || maintenance || (specialVehicle && officialDuty) || (dedicatedAccessible && nonMotorized)) := rfl
example : vehicleException false false false false true true = true := by decide
example : vehicleException false false true false false false = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市玄武湖景区保护条例».Extra2
