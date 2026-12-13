import Std

/- 《海南藏族自治州城镇集中供热条例》
海南藏族自治州人民代表大会 · 索引公布日 2026-08-21，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c
-/

namespace LocalLaw.«青海省».«海南藏族自治州».«海南藏族自治州城镇集中供热条例»

/- 原文
第十七条　供热期内，在供热系统正常运行条件下，除不可抗力和热用户原因外，供热单位应当保障居民热用户卧室、起居室（客厅）的室温不低于二十摄氏度，其他区域温度应当符合设计规范标准要求。供用热合同另有约定的，从其约定。
非居民热用户的室内温度执行国家标准规范或者由供用热双方在合同中约定。
-/

/- 供热温度标准选择及居民卧室和起居室门槛。在居民默认保障条件下，卧室和起居室室温均不得低于二十摄氏度，其他区域符合设计规范。合同有另约定时按合同，非居民无合同约定时按国家标准规范 -/
inductive HeatingTemperatureStandard where
  | contract | national | residentialDefault | noDefaultDuty
  deriving DecidableEq

def heatingTemperatureStandard
    (residential contractOverride inSeason normalOperation forceMajeure userCause : Bool) :
    HeatingTemperatureStandard :=
  if contractOverride then .contract
  else if !residential then .national
  else if inSeason && normalOperation && !forceMajeure && !userCause then .residentialDefault
  else .noDefaultDuty

def residentialTemperatureMeetsDefault
    (bedroomTenths livingRoomTenths : Int) (otherAreasMeetDesign : Bool) : Bool :=
  decide (200 ≤ bedroomTenths) && decide (200 ≤ livingRoomTenths) && otherAreasMeetDesign

theorem residentialThresholdIncludesTwenty :
    residentialTemperatureMeetsDefault 200 200 true = true := by decide

example : heatingTemperatureStandard false false true true false false = .national := by decide
example : heatingTemperatureStandard true true true true false false = .contract := by decide
example : residentialTemperatureMeetsDefault 200 199 true = false := by decide

/- 原文
第二十条　因下列情形造成热用户室内温度不达标的，供热单位不承担责任：
（一）室内供热设施不能正常使用的；
（二）热用户擅自更改房屋结构或者室内供热设施、增加房屋面积的；
（三）室内装修不符合相关标准或者其他设施严重遮挡散热器，影响供热效果的；
（四）热用户拒绝、阻挠供热单位正常检修、抢修的；
（五）热用户未采取正常保温措施的；
（六）因政府实施统一停水、停电管控或者相关市政公用企业突发不可预见故障，供热单位已采取应急处置措施仍无法正常供热的；
（七）其他不属于供热单位责任的情形。
-/

/- 室内温度不达标时的供热单位免责。免责事由须造成温度不达标。政府统一停水停电管控或公用企业突发不可预见故障，还须满足已应急处置仍无法正常供热 -/
def heatProviderExempt
    (belowStandard unusableIndoorFacilities unauthorizedChanges
      noncompliantDecorationAffectingHeat obstructedMaintenance inadequateInsulation
      publicInterruption emergencyResponse stillUnableToHeat otherNonProviderCause : Bool) : Bool :=
  belowStandard &&
    (unusableIndoorFacilities || unauthorizedChanges || noncompliantDecorationAffectingHeat ||
     obstructedMaintenance || inadequateInsulation ||
     (publicInterruption && emergencyResponse && stillUnableToHeat) || otherNonProviderCause)

theorem interruptionRequiresEmergencyResponse (unable : Bool) :
    heatProviderExempt true false false false false false true false unable false = false := by
  rfl

example : heatProviderExempt true false false false false false true true true false = true := by decide
example : heatProviderExempt true false false false false false true true false false = false := by decide

end LocalLaw.«青海省».«海南藏族自治州».«海南藏族自治州城镇集中供热条例»
