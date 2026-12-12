import Std

/- 《苏州市道路交通安全条例》
苏州市人民代表大会常务委员会 · 索引公布日 2022-08-08，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市道路交通安全条例»

/- 原文
第二十三条　对电动车实行分类注册登记管理，未经登记的电动车不得上道路行驶。
符合强制性国家标准且获得强制性产品认证的电动自行车，按照有关规定实行非机动车登记管理。
电动轻便摩托车、电动摩托车、电动汽车等电动机动车，按照有关规定实行机动车登记管理。
电动车销售者应当在销售场所张贴电动机动车、电动自行车的产品认证信息及注册登记、驾驶资格要求等相关规定。
-/

/- 电动自行车非机动车登记分类。符合强制性国家标准且获得强制性产品认证的电动自行车，按照有关规定实行非机动车登记管理。 -/
def meetsElectricBicycleRegistrationConditions
    (meetsMandatoryNationalStandard hasMandatoryProductCertification : Bool) : Bool :=
  meetsMandatoryNationalStandard && hasMandatoryProductCertification

theorem electricBicycleRegistrationConditionsIff (standard certified : Bool) :
    meetsElectricBicycleRegistrationConditions standard certified = true ↔
      standard = true ∧ certified = true := by
  cases standard <;> cases certified <;> decide

example : meetsElectricBicycleRegistrationConditions true true = true := by decide
example : meetsElectricBicycleRegistrationConditions true false = false := by decide
example : meetsElectricBicycleRegistrationConditions false true = false := by decide

/- 原文
第三十一条　从事经营性客运活动的车辆应当符合国家规定。
不得使用摩托车、非机动车（经批准的人力客运三轮车除外）和国家规定禁止载客的其他车辆从事经营性客运活动。
-/

/- 经营性客运车辆禁用范围。摩托车、非机动车和国家规定禁止载客的其他车辆不得用于经营性客运。经批准的人力客运三轮车适用非机动车类别的例外。 -/
inductive CommercialPassengerVehicle where
  | motorcycle
  | pedalPassengerTricycle (approved : Bool)
  | otherNonMotorVehicle
  | otherVehicle (nationallyProhibitedForPassengers : Bool)

def prohibitedForCommercialPassengerService (vehicle : CommercialPassengerVehicle) : Bool :=
  match vehicle with
  | .motorcycle | .otherNonMotorVehicle => true
  | .pedalPassengerTricycle approved => !approved
  | .otherVehicle prohibited => prohibited

theorem pedalPassengerTricycleProhibitedIff (approved : Bool) :
    prohibitedForCommercialPassengerService (.pedalPassengerTricycle approved) = true ↔
      approved = false := by
  cases approved <;> decide

example : prohibitedForCommercialPassengerService (.pedalPassengerTricycle true) = false := by decide
example : prohibitedForCommercialPassengerService (.pedalPassengerTricycle false) = true := by decide
example : prohibitedForCommercialPassengerService .motorcycle = true := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市道路交通安全条例»
