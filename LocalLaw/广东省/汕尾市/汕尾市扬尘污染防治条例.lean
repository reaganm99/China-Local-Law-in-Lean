import Std

/- 《汕尾市扬尘污染防治条例》
汕尾市人民代表大会常务委员会 · 索引公布日 2026-10-14，施行日 2026-10-14
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
-/

namespace LocalLaw.«广东省».«汕尾市».«汕尾市扬尘污染防治条例»

/- 原文
第三条　本条例所称扬尘污染，是指下述活动和场所产生的粉尘颗粒物对大气环境造成的污染：
（一）房屋建筑、市政工程、水利工程、交通基础设施的建设、维修、拆除等建设工程施工；
（二）道路运输；
（三）市政公用设施、城市道路和公路的清扫保洁；
（四）绿化工程、绿化作业；
（五）预拌混凝土和预拌砂浆生产；
（六）矿产资源开采和加工活动；
（七）建筑材料、工艺品加工等工业生产活动；
（八）农村农用地平整等农业生产活动以及非道路移动农业机械作业；
（九）港口码头工程的贮存物料和工业企业的物料堆场；
（十）河道管理范围内的砂场；
（十一）城市建成区裸露地面；
（十二）其他易产生粉尘颗粒物的活动和场所。
-/

/- 道路运输产生的扬尘污染。道路运输产生的粉尘颗粒物污染大气环境时，属于本条例所称的扬尘污染。 -/
def qualifiesAsRoadTransportDust (roadTransport generatesDust pollutesAir : Bool) : Bool :=
  roadTransport && generatesDust && pollutesAir
theorem transportDustWithoutAirPollutionDoesNotQualify (roadTransport generatesDust : Bool) : qualifiesAsRoadTransportDust roadTransport generatesDust false = false := by
  cases roadTransport <;> cases generatesDust <;> rfl
example : qualifiesAsRoadTransportDust true true true = true := by decide
example : qualifiesAsRoadTransportDust true true false = false := by decide

/- 原文
第十二条　公安机关交通管理部门负责规定建筑垃圾、建筑土方、预拌混凝土等易产生扬尘污染的运输车辆的行驶路线和通行时间，依法查处上述车辆未按照规定的行驶路线、通行时间行驶等违法行为。
-/

/- 易产生扬尘污染的运输车辆违法查处。公安机关交通管理部门依法查处所述运输车辆违反规定路线或通行时间的行为。 -/
def isTransportEnforcementCase (coveredVehicle offRoute offSchedule : Bool) : Bool :=
  coveredVehicle && (offRoute || offSchedule)
theorem routeViolationTriggersTrafficEnforcement (offSchedule : Bool) : isTransportEnforcementCase true true offSchedule = true := by
  rfl
example : isTransportEnforcementCase true false true = true := by decide
example : isTransportEnforcementCase true false false = false := by decide

/- 原文
第二十二条　城市建成区内的拆除工程应当采取全封闭湿法作业，施工现场应当采取持续加压喷淋措施。
采取爆破作业的，应当在爆破作业区外围洒水喷湿，防止扬尘扩散。
在生态环境主管部门公布的重污染天气或者气象部门发布五级以上风力期间，应当停止土石方作业、建（构）筑物拆除和爆破等施工活动。
-/

/- 气象和重污染预警期间土石方停工。生态环境主管部门公布重污染天气，或者气象部门发布五级以上风力期间，应停止土石方作业。 -/
def mustStopEarthwork (publishedHeavyPollution weatherWindPublished : Bool) (windLevel : Nat) : Bool :=
  publishedHeavyPollution || (weatherWindPublished && decide (5 ≤ windLevel))
theorem windThresholdAppliesAtFive : mustStopEarthwork false true 5 = true := by
  decide
example : mustStopEarthwork false true 5 = true := by decide
example : mustStopEarthwork false true 4 = false := by decide

/- 原文
第二十八条　城市建成区的裸露地面，按照下列规定确定责任人进行绿化，不具备绿化条件的，应当实施铺装或者覆盖等有效扬尘污染防治措施：
（一）属于单位范围内的，由所在单位负责；
（二）属于居住区内的，由物业服务企业负责；没有物业服务企业的，由其管理单位或者所在地镇人民政府、街道办事处负责；
（三）属于市政道路、公共绿地、河道范围内的，由产权管理单位负责；
（四）属于储备土地的，由土地储备管理机构负责；
（五）属于闲置土地的，由土地使用权人负责；
（六）其他裸露地面，由所在地镇人民政府、街道办事处等单位负责。
-/

/- 城市建成区裸露储备土地责任人。城市建成区的裸露储备土地，由土地储备管理机构负责。 -/
def reserveAgencyResponsible (urbanBuiltUp bare reserveLand : Bool) : Bool :=
  urbanBuiltUp && bare && reserveLand
theorem bareUrbanReserveLandAssignsAgency : reserveAgencyResponsible true true true = true := by
  rfl
example : reserveAgencyResponsible true true true = true := by decide
example : reserveAgencyResponsible false true true = false := by decide

end LocalLaw.«广东省».«汕尾市».«汕尾市扬尘污染防治条例»
