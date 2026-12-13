import Std

/- 《吴忠市停车场条例》
吴忠市人民代表大会常务委员会 · 索引公布日 2023-09-27，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
-/

namespace LocalLaw.«宁夏回族自治区».«吴忠市».«吴忠市停车场条例»

/- 原文
第二条　本市行政区域内城市规划区以及市、县（市、区）人民政府确定实行城市化管理区域内停车场的规划、建设、使用和管理等活动，适用本条例。
公共交通、大型客货运输、危险品运输、工程运输等车辆停放站场的规划、建设和管理，不适用本条例。
-/

/- 条例适用区域和排除范围。规划区或确定的城市化管理区域内，且不属于列举的专门站场规划、建设、管理事项。 -/
def parkingScope (planning urban excludedStation : Bool) : Bool :=
  (planning || urban) && !excludedStation

theorem special_station_excluded : parkingScope true true true = false := by decide

example : parkingScope false true false = true := by decide
example : parkingScope true true true = false := by decide

/- 原文
第十七条　居民住宅区、商业街区、餐饮集聚区等停车供需矛盾突出区域的周边道路，具备节假日、夜间等时段停车条件的，公安交管部门可以会同城市管理主管部门设置限定时段道路内停车泊位，并在现场公示停放路段、停放时段等内容。
-/

/- 限定时段道路泊位。停车矛盾突出区域的周边道路具备相应时段条件时，可以由两部门协同设置并现场公示。 -/
def timedBayProcedure (localDemand timeSuitable jointSetting onsiteNotice : Bool) : Bool :=
  localDemand && timeSuitable && jointSetting && onsiteNotice

theorem timed_bays_require_onsite_notice : timedBayProcedure true true true false = false := by decide

example : timedBayProcedure true true true true = true := by decide
example : timedBayProcedure true false true true = false := by decide

/- 原文
第十八条　居民住宅区门口、公共交通换乘站点、学校、幼儿园、医院、公共厕所以及其他临街公共服务单位等停车需求集中的地段，公安交管部门应当根据道路交通状况设置机动车临停快走泊位。
新建交通客运换乘场站、学校、医院及其他客流集中的公共场所，应当在项目用地内设置落客区，便于机动车临时停靠上下乘客。
-/

/- 新建设施落客区。所列新建公共场所应在项目用地内设置落客区。 -/
def dropoffCompliant (coveredNewSite onProjectLand : Bool) : Bool :=
  !coveredNewSite || onProjectLand

theorem covered_site_requires_onsite_dropoff : dropoffCompliant true false = false := by decide

example : dropoffCompliant true true = true := by decide
example : dropoffCompliant true false = false := by decide

/- 原文
第三十三条　停放车辆应当遵守以下规定：
（一）在允许的时间和区域，按照停车标示方向在标线内有序停放；
（二）爱护停车场设施设备，保持停车场所环境卫生；
（三）按规定缴纳停车费用；
（四）不得占用、堵塞、封闭疏散通道、安全出口；
（五）不得占用、堵塞、封闭消防通道，妨碍消防车通行；
（六）不得装载易燃、易爆、有毒、有害等危险物品进入停车场或者停车泊位；
（七）非残疾人驾驶或者乘坐的车辆不得占用无障碍停车泊位；
（八）非新能源车辆不得占用新能源车辆充电车位，新能源车辆充电结束后应当及时腾挪车位；
（九）法律、法规的其他规定。
-/

/- 停放及缴费要求。停放应处于允许时段和区域，依标示方向在标线内停放，并按规定缴费。 -/
def parkingCompliant (allowedTime allowedArea rightDirection withinLines feesPaid : Bool) : Bool :=
  allowedTime && allowedArea && rightDirection && withinLines && feesPaid

theorem compliant_position_does_not_cure_unpaid_fee : parkingCompliant true true true true false = false := by decide

example : parkingCompliant true true true true true = true := by decide
example : parkingCompliant true true false true true = false := by decide

/- 原文
第四十六条　各工（农）业园区参照执行本条例。
-/

/- 园区参照执行。工业园区或农业园区落入本条规定的参照执行范围。 -/
def parksApplyByReference (industrial agricultural : Bool) : Bool :=
  industrial || agricultural

theorem agricultural_park_applies_by_reference : parksApplyByReference false true = true := by decide

example : parksApplyByReference true false = true := by decide
example : parksApplyByReference false false = false := by decide

end LocalLaw.«宁夏回族自治区».«吴忠市».«吴忠市停车场条例»
