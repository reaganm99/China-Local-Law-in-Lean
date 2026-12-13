import Std

/- 《武威市电动车管理条例》
武威市人民代表大会常务委员会 · 索引公布日 2025-06-04，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978b19a58634d1
-/

namespace LocalLaw.«甘肃省».«武威市».«武威市电动车管理条例»

/- 原文
第十七条　使用电动车从事网约配送的经营者应当建立健全并落实安全生产主体责任，依法对本单位电动车驾驶人以及用于本单位业务经营的电动车进行管理，并遵守下列规定：
（一）建立健全内部安全生产管理与考核制度，明确安全责任人；
（二）对电动车及电动车驾驶人进行登记，对电动车驾驶人开展交通安全和消防安全法律、法规的培训、考核；
（三）不得安排患有妨碍安全驾驶疾病、服用国家管制的精神药品或者麻醉药品以及其他存在安全隐患的驾驶人驾驶电动车；
（四）做好电动车的维护、保养和定期检测等工作；
（五）为电动自行车、电动摩托车驾驶人配备符合相关质量标准的安全防护用品，并监督、教育其按照使用规则佩戴、使用；
（六）完善配送考核制度和订单分派机制，优化配送往返路线，合理设定配送时间，必要时进行防疲劳提示，引导电动车驾驶人安全守法文明配送；
（七）法律、法规关于安全生产主体责任的其他规定。
-/

/- 第二项经营者的车辆及驾驶人登记。使用电动车从事网约配送的经营者须对其业务车辆和驾驶人均进行登记。 -/
def deliveryRegistrationSatisfied (deliveryOperator vehiclesRegistered driversRegistered : Bool) : Bool :=
  !deliveryOperator || (vehiclesRegistered && driversRegistered)

theorem vehicleRegistrationAloneInsufficient :
    deliveryRegistrationSatisfied true true false = false := rfl

example : deliveryRegistrationSatisfied true true true = true := rfl
example : deliveryRegistrationSatisfied true false true = false := rfl

/- 原文
第二十二条　公共建筑、公共场所的管理者、经营者和居民住宅小区的物业服务人应当宣传、教育、引导电动车使用人规范停放电动车，加强管理区域内电动车停放、充电的日常巡查巡检，对违法停放、充电行为予以劝阻、制止，对不听劝阻、制止的，应当及时向公安机关、消防救援机构报告。
-/

/- 劝阻、制止无效后的报告程序。条文所列管理者、经营者和物业服务人，对不听劝阻、制止的违法停放或充电行为，应及时向公安机关、消防救援机构报告。 -/
def parkingChargeReportRequired
    (coveredManagementRole unlawfulParkingOrCharging interventionIgnored : Bool) : Bool :=
  coveredManagementRole && unlawfulParkingOrCharging && interventionIgnored

theorem ignoredInterventionTriggersReport :
    parkingChargeReportRequired true true true = true := rfl

example : parkingChargeReportRequired true true true = true := rfl
example : parkingChargeReportRequired true true false = false := rfl
example : parkingChargeReportRequired true false true = false := rfl

end LocalLaw.«甘肃省».«武威市».«武威市电动车管理条例»
