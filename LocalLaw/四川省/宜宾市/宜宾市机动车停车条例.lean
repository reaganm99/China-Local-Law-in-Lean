import Std

/- 《宜宾市机动车停车条例》
宜宾市人民代表大会常务委员会 · 索引公布日 2022-06-20，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0a28e238d8
-/

namespace LocalLaw.«四川省».«宜宾市».«宜宾市机动车停车条例»

/- 原文
第三条　本条例所称机动车停车设施包括建筑物配建停车场、城镇公共停车场、道路临时停车泊位。
建筑物配建停车场是指依据配建标准、规划指标附设的，提供机动车停放的场所。
城镇公共停车场是指位于道路以外独立建设的，为公众提供机动车停放的场所。
道路临时停车泊位是指在道路以内划设的，为公众提供机动车临时停放的场所。
-/

/- 停车设施分类。建筑物配建停车场、城镇公共停车场、道路临时停车泊位分别具备附设、路外独立和路内临时使用条件。 -/
def accessoryParking (attached followsStandards followsIndicators providesParking : Bool) : Bool :=
  attached && followsStandards && followsIndicators && providesParking

def publicParking (offRoad independent openToPublic : Bool) : Bool :=
  offRoad && independent && openToPublic

def temporaryRoadSpace (marked onRoad publicTemporaryUse : Bool) : Bool :=
  marked && onRoad && publicTemporaryUse

theorem roadSpaceMustBeMarked (onRoad publicTemporaryUse : Bool) :
    temporaryRoadSpace false onRoad publicTemporaryUse = false := rfl

example : accessoryParking true true true true = true := rfl
example : publicParking false true true = false := rfl

/- 原文
第五条　市、县级人民政府统一领导本行政区域内的机动车停车管理工作，将停车管理纳入城镇综合交通体系，建立综合协调机制，加强停车区域治理。
镇人民政府、街道办事处协调配合本辖区内机动车停放管理与服务工作，指导居民委员会、业主委员会和物业服务企业开展机动车停车管理工作。
-/

/- 停车管理职责。市县政府统筹交通体系、协调机制和区域治理，镇街配合本地管理服务并指导基层相关组织。 -/
def cityCountyParkingDuties (lead integrated coordination areaGovernance : Bool) : Bool :=
  lead && integrated && coordination && areaGovernance

def townSubdistrictParkingDuties (coordinates guidesLocalActors : Bool) : Bool :=
  coordinates && guidesLocalActors

theorem localGuidanceRequired (coordinates : Bool) :
    townSubdistrictParkingDuties coordinates false = false := by
  cases coordinates <;> rfl

example : cityCountyParkingDuties true true true true = true := rfl
example : cityCountyParkingDuties true true false true = false := rfl

/- 原文
第六条　市、县级人民政府城市管理行政主管部门统筹本行政区机动车停车管理的具体工作，对停车管理工作进行综合协调，依法管理道路以外区域的机动车停车行为，组织拟定、宣传贯彻停车管理服务规范。
公安机关交通管理部门依法管理道路的机动车停车行为，参与机动车停车设施规划、建设和管理等相关工作。
自然资源规划、住房城乡建设、发展改革、交通运输、市场监督管理、人民防空、财政、税务、应急管理等部门，按照各自职责，共同做好停车管理相关工作。
-/

/- 停车执法职责。城管主管部门管理道路以外停车行为，公安交管部门管理道路停车行为。 -/
inductive ParkingConductAuthority
  | urbanManagement | trafficPolice
  deriving DecidableEq

def parkingConductAuthority (onRoad : Bool) : ParkingConductAuthority :=
  if onRoad then .trafficPolice else .urbanManagement

theorem roadParkingManagedByTrafficPolice :
    parkingConductAuthority true = .trafficPolice := rfl

example : parkingConductAuthority false = .urbanManagement := rfl
example : parkingConductAuthority false ≠ .trafficPolice := by decide

/- 原文
第七条　市、县级人民政府城市管理行政主管部门应当会同自然资源规划、住房城乡建设、公安机关交通管理、市场监督管理等部门，建立健全机动车停车设施管理工作信息共享、监管联动、联合执法等工作机制，依法对停车设施规划、建设、使用、管理进行监督检查。
-/

/- 联合监管。有关部门共同建立信息共享、监管联动、联合执法机制，并监督检查规划、建设、使用、管理。 -/
def parkingOversightMet (shared linked joint planning building use management : Bool) : Bool :=
  shared && linked && joint && planning && building && use && management

theorem parkingUseMustBeInspected (shared linked joint planning building management : Bool) :
    parkingOversightMet shared linked joint planning building false management = false := by
  cases shared <;> cases linked <;> cases joint <;> cases planning <;> cases building <;> rfl

example : parkingOversightMet true true true true true true true = true := rfl
example : parkingOversightMet true true false true true true true = false := rfl

/- 原文
第十二条　市、县级人民政府自然资源规划部门应当综合考虑各类建设项目的使用性质、机动车停放需求以及机动车发展趋势等因素，依法合理制定建筑物配建停车场的配建标准，并适时评估调整。
制定建筑物配建停车场的配建标准，应当征求城市管理、公安机关交通管理、住房城乡建设等部门以及社会公众意见。
-/

/- 配建标准。配建标准综合考虑建设用途、停车需求和车辆发展趋势，制定时征求部门和公众意见，并适时评估调整。 -/
def parkingStandardAdoption (projectUse demand vehicleTrend agencies publicInput : Bool) : Bool :=
  projectUse && demand && vehicleTrend && agencies && publicInput

def parkingStandardMaintenance (evaluation adjustmentWhenAppropriate : Bool) : Bool :=
  evaluation && adjustmentWhenAppropriate

theorem publicConsultationRequired :
    parkingStandardAdoption true true true true false = false := rfl

example : parkingStandardAdoption true true true true true = true := rfl
example : parkingStandardMaintenance true false = false := rfl

/- 原文
第十六条　建筑物配建停车场、城镇公共停车场等机动车停车设施建设，应当符合相关建设标准和设计规范，配建照明、通讯、排水、通风、消防、停车引导、交通标志和安全防范等设施，设置无障碍停车泊位和显著标志，建设新能源汽车充电设施或者预留建设安装条件。
-/

/- 停车设施建设。停车设施遵守标准规范、配套设施及无障碍标识要求，充电设施可建成或预留安装条件。 -/
def parkingFacilityComplies
    (standards supportingFacilities accessibleSpaces visibleSigns installed reserved : Bool) : Bool :=
  standards && supportingFacilities && accessibleSpaces && visibleSigns && (installed || reserved)

theorem chargingReservationSuffices :
    parkingFacilityComplies true true true true false true = true := rfl

example : parkingFacilityComplies true true true true true false = true := rfl
example : parkingFacilityComplies true true true true false false = false := rfl

/- 原文
第二十五条　机动车驾驶人在机动车停车设施停放机动车应当规范停放，并遵守下列规定：
（一）遵守停车管理制度，服从管理人员指挥，有序停车；
（二）在划定的停车泊位内按照标识停车，不得在消防通道、人行通道、停车场出入口停车；
（三）充电停车泊位由纯电动汽车和插电式混合动力汽车专用；
（四）法律法规其他相关规定。
-/

/- 驾驶人停车义务。驾驶人遵从管理、有序按标识停入划定泊位，避让所列通道出入口，充电泊位仅供纯电动和插电式混合动力汽车。 -/
inductive ParkingVehicle
  | batteryElectric | plugInHybrid | other

def chargingEligible (vehicle : ParkingVehicle) : Bool :=
  match vehicle with
  | .batteryElectric | .plugInHybrid => true
  | .other => false

def driverParkingComplies
    (management directions orderly markedSpace followsSigns obstructs charging : Bool)
    (vehicle : ParkingVehicle) : Bool :=
  management && directions && orderly && markedSpace && followsSigns && !obstructs &&
    (!charging || chargingEligible vehicle)

theorem otherVehicleCannotUseChargingSpace :
    driverParkingComplies true true true true true false true .other = false := rfl

example : driverParkingComplies true true true true true false true .plugInHybrid = true := rfl
example : driverParkingComplies true true true true true true false .batteryElectric = false := rfl

/- 原文
第三十二条　本条例自2022年9月1日起施行。
— 2 —
— 1 —
-/

/- 施行日期。条例自2022年9月1日起施行。 -/
def parkingRegulationInForce (year month day : Nat) : Bool :=
  decide (year > 2022 ∨ (year = 2022 ∧ (month > 9 ∨ (month = 9 ∧ day ≥ 1))))

theorem commencementDateIncluded : parkingRegulationInForce 2022 9 1 = true := by decide

example : parkingRegulationInForce 2023 1 1 = true := by decide
example : parkingRegulationInForce 2022 8 31 = false := by decide

end LocalLaw.«四川省».«宜宾市».«宜宾市机动车停车条例»
