import Std

/- 《晋城市电动车管理条例》
晋城市人民代表大会常务委员会 · 索引公布日 2020-08-10，施行日 2020-12-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
-/

namespace LocalLaw.«山西省».«晋城市».«晋城市电动车管理条例»

/- 原文
第十三条　电动车应当在取得本市、县(市)公安机关交通管理部门核发的有效号牌、行驶证后，方可上道路行驶。
公共电动自行车和互联网租赁电动自行车应当由运营企业办理号牌和行驶证后方可投入运营。
-/

/- 公共及互联网租赁电动自行车投入运营。运营企业须办理号牌和行驶证 -/
def meetsSharedBikeOperationDocumentRule (operatorObtainedPlate operatorObtainedPermit : Bool) :
    Bool :=
  operatorObtainedPlate && operatorObtainedPermit

theorem plate_alone_insufficient_for_shared_operation :
    meetsSharedBikeOperationDocumentRule true false = false := by decide

example : meetsSharedBikeOperationDocumentRule true true = true := by decide
example : meetsSharedBikeOperationDocumentRule false true = false := by decide

/- 原文
第二十三条　驾驶电动自行车（公共电动自行车、互联网租赁电动自行车除外）上道路行驶，应当携带行驶证；驾驶其他电动车上道路行驶，应当携带行驶证、驾驶证。
-/

/- 道路驾驶时随车携带证件。普通电动自行车应携带行驶证，公共及互联网租赁电动自行车排除在该项要求外，其他电动车应携带行驶证与驾驶证 -/
inductive RoadVehicleType where
  | ordinaryElectricBicycle
  | publicElectricBicycle
  | onlineRentalElectricBicycle
  | otherElectricVehicle

def meetsRoadDocumentRule (vehicle : RoadVehicleType) (vehiclePermit drivingLicence : Bool) :
    Bool :=
  match vehicle with
  | .ordinaryElectricBicycle => vehiclePermit
  | .publicElectricBicycle | .onlineRentalElectricBicycle => true
  | .otherElectricVehicle => vehiclePermit && drivingLicence

theorem other_vehicle_needs_driving_licence (permit : Bool) :
    meetsRoadDocumentRule .otherElectricVehicle permit false = false := by
  cases permit <;> decide

example : meetsRoadDocumentRule .ordinaryElectricBicycle true false = true := by decide
example : meetsRoadDocumentRule .onlineRentalElectricBicycle false false = true := by decide
example : meetsRoadDocumentRule .otherElectricVehicle false true = false := by decide

end LocalLaw.«山西省».«晋城市».«晋城市电动车管理条例»


/- 《晋城市电动车管理条例》
晋城市人民代表大会常务委员会 · 索引公布日 2020-08-10，施行日 2020-12-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
-/

namespace LocalLaw.«山西省».«晋城市».«晋城市电动车管理条例».Extra49

/- 原文
第四十九条　本条例所称电动自行车属于非机动车;电动普通摩托车、电动轻便摩托车、电动三轮汽车属于机动车;四轮低速电动汽车按照同类型机动车管理。
-/

/- 车辆分类和管理。电动自行车为非机动车，电动普通摩托、轻便电摩及电动三轮汽车为机动车，低速四轮电动汽车按照同类型机动车管理。 -/
inductive ElectricVehicleKind where
  | bicycle | motorcycle | moped | threeWheelCar | lowSpeedFourWheelCar
  deriving DecidableEq
inductive ElectricVehicleManagement where
  | nonMotor | motor | byComparableMotorVehicle
  deriving DecidableEq
def electricVehicleManagement : ElectricVehicleKind → ElectricVehicleManagement
  | .bicycle => .nonMotor
  | .motorcycle | .moped | .threeWheelCar => .motor
  | .lowSpeedFourWheelCar => .byComparableMotorVehicle
theorem nonMotorElectricVehicleIff (kind : ElectricVehicleKind) :
    electricVehicleManagement kind = .nonMotor ↔ kind = .bicycle := by
  cases kind <;> decide
example : electricVehicleManagement .lowSpeedFourWheelCar = .byComparableMotorVehicle := by decide
example : electricVehicleManagement .moped ≠ .nonMotor := by decide

end LocalLaw.«山西省».«晋城市».«晋城市电动车管理条例».Extra49
