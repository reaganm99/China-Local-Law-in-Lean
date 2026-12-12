import Std

/- 《浙江省民用航空条例》
浙江省人民代表大会常务委员会 · 索引公布日 2026-05-28，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52
-/

namespace LocalLaw.«浙江省».«本级».«浙江省民用航空条例»

/- 原文
第十六条　民用机场运营人、航空运输企业以及其他相关驻场单位应当提升民用机场区域值机、中转、安检、登机等方面的便利性，完善无障碍设施设备配备，为孕妇、老年人、残疾人、重病患者等提供便利化服务。
-/

/- 民用机场的便利化服务。民用机场运营人、航空运输企业及其他相关驻场单位承担完善无障碍设施和提供便利化服务的义务。 -/
inductive AirportServiceProvider where
  | airportOperator | airCarrier | relevantStationedEntity | other

def airportAccessibilityDuty : AirportServiceProvider → Bool
  | .airportOperator | .airCarrier | .relevantStationedEntity => true
  | .other => false

def airportConvenienceServiceDuty (provider : AirportServiceProvider)
    (eligiblePassenger : Bool) : Bool :=
  airportAccessibilityDuty provider && eligiblePassenger

theorem stationedUnitAccessibilityService (eligiblePassenger : Bool) :
    airportConvenienceServiceDuty .relevantStationedEntity eligiblePassenger =
      eligiblePassenger := by
  rfl

example : airportConvenienceServiceDuty .airCarrier true = true := by decide
example : airportConvenienceServiceDuty .other true = false := by decide
example : airportAccessibilityDuty .airportOperator = true := by decide

/- 原文
第十七条　开通国际和地区业务的公共航空运输机场所在地设区的市、县（市、区）人民政府应当支持和协调海关、边检等国家机关驻浙江管理机构，采取通关便利措施，优化通关流程，提高通关效率。
-/

/- 公共航空运输机场所在地政府的通关协调。开通国际和地区业务的公共航空运输机场所在地设区的市及县级人民政府承担通关便利措施的支持和协调义务。 -/
inductive AirportHostGovernment where
  | districtCity | countyLevel | other

def airportHostLevelCovered : AirportHostGovernment → Bool
  | .districtCity | .countyLevel => true
  | .other => false

def airportClearanceCoordination (level : AirportHostGovernment)
    (isHost publicAirTransport internationalAndRegionalBusiness : Bool) : Bool :=
  airportHostLevelCovered level && isHost && publicAirTransport &&
    internationalAndRegionalBusiness

theorem countyAirportClearanceCoordination
    (publicAirTransport internationalAndRegionalBusiness : Bool) :
    airportClearanceCoordination .countyLevel true publicAirTransport
        internationalAndRegionalBusiness =
      (publicAirTransport && internationalAndRegionalBusiness) := by
  rfl

example : airportClearanceCoordination .districtCity true true true = true := by decide
example : airportClearanceCoordination .countyLevel true true false = false := by decide
example : airportClearanceCoordination .districtCity false true true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省民用航空条例»
