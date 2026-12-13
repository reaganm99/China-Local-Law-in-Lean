import Std

/- 《徐州市出租汽车客运条例》
徐州市人民代表大会常务委员会 · 索引公布日 2025-12-08，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市出租汽车客运条例»

/- 原文
第十四条　从事巡游车经营的个体经营者，应当取得从业资格证和巡游车车辆经营权，并有符合运营要求的车辆及配套设施设备。
-/

/- 巡游车个体经营者条件。须取得从业资格证、巡游车车辆经营权，并有符合运营要求的车辆及配套设施设备。 -/
def individualCruisingRequirements
    (qualification operatingRight compliantVehicle compliantFacilities : Bool) : Bool :=
  qualification && operatingRight && compliantVehicle && compliantFacilities

theorem missingCruisingVehicleRight (qualification vehicle facilities : Bool) :
    individualCruisingRequirements qualification false vehicle facilities = false := by
  cases qualification <;> rfl

example : individualCruisingRequirements true true true true = true := by decide
example : individualCruisingRequirements true true true false = false := by decide

/- 原文
第四十七条　交通运输主管部门履职过程中，行政相对人应当提供或者确认自己准确的送达地址，并填写送达地址确认书。行政相对人拒绝提供自己的送达地址的，自然人以其户籍登记中的住所地或者经常居住地为送达地址；法人或者其他组织以其工商登记或者其他依法登记、备案的住所地为送达地址。
-/

/- 送达地址确认及拒绝提供时的地址。一般应提供或者确认准确送达地址并填写确认书。拒绝提供时，自然人采用户籍住所地或者经常居住地，法人或者其他组织采用工商登记或者其他依法登记、备案的住所地。 -/
inductive ServiceRecipient where
  | naturalPerson
  | organization

def confirmedServiceAddress (suppliedAccurate confirmedAccurate formFilled : Bool) : Bool :=
  (suppliedAccurate || confirmedAccurate) && formFilled

def refusalAddressAllowed (recipient : ServiceRecipient)
    (householdResidence habitualResidence businessRegisteredResidence
      otherLegallyRegisteredOrFiledResidence : Bool) : Bool :=
  match recipient with
  | .naturalPerson => householdResidence || habitualResidence
  | .organization => businessRegisteredResidence || otherLegallyRegisteredOrFiledResidence

theorem refusingOrganizationUsesRegisteredAddress
    (household habitual business otherRegistrationOrFiling : Bool) :
    refusalAddressAllowed .organization household habitual business otherRegistrationOrFiling =
      (business || otherRegistrationOrFiling) := rfl

example : confirmedServiceAddress false true true = true := by decide
example : confirmedServiceAddress true false false = false := by decide
example : refusalAddressAllowed .naturalPerson false true false false = true := by decide
example : refusalAddressAllowed .organization true true false false = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市出租汽车客运条例»


/- 《徐州市出租汽车客运条例》
徐州市人民代表大会常务委员会 · 索引公布日 2025-12-08，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市出租汽车客运条例».Extra27

/- 原文
第二十七条　出租汽车在载客途中，经过依法设置的收费站点所支付的车辆通行费由乘客负担。
-/

/- 全文。载客中通过合法收费站支付的车辆通行费由乘客负担。 -/
def taxiRoadTollPassenger27 (taxi carryingPassenger legallyEstablishedTollStation tollPaid : Bool) : Bool := taxi && carryingPassenger && legallyEstablishedTollStation && tollPaid
theorem taxiRoadTollPassenger27Positive : taxiRoadTollPassenger27 true true true true = true := rfl
example : taxiRoadTollPassenger27 true true true true = true := rfl
example : taxiRoadTollPassenger27 true false true true = false := rfl

/- 原文
第三十九条　出租汽车客运经营者和驾驶员因服从统一调度，承担突发事件、抢险救灾以及其他应急运输任务产生的费用和造成的经济损失，依法给予补偿。
-/

/- 全文。运营者或驾驶员服从应急统一调度产生费用或经济损失依法补偿。 -/
def taxiEmergencyCompensation39 (operatorOrDriver unifiedDispatch emergencyTask expenses economicLoss : Bool) : Bool := operatorOrDriver && unifiedDispatch && emergencyTask && (expenses || economicLoss)
theorem taxiEmergencyCompensation39Positive : taxiEmergencyCompensation39 true true true false true = true := rfl
example : taxiEmergencyCompensation39 true true true false true = true := rfl
example : taxiEmergencyCompensation39 true false true false true = false := rfl

end LocalLaw.«江苏省».«徐州市».«徐州市出租汽车客运条例».Extra27
