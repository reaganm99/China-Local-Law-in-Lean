import Std

/- 《平凉市机动车停车条例》
平凉市人民代表大会常务委员会 · 索引公布日 2025-08-05，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2
-/

namespace LocalLaw.«甘肃省».«平凉市».«平凉市机动车停车条例»

/- 原文
第二条　本市行政区域内机动车停车设施的规划、建设、使用和管理以及停车管理、停车服务等活动，适用本条例。
公共交通、道路客货运输、危险化学品运输等专用车辆停车不适用本条例。
法律、法规对机动车停车设施的规划、建设、使用和管理，以及停车管理、停车服务等活动已有规定的，从其规定。
-/

/- 本地停车事项和专用车辆例外。本市范围内所列停车事项适用本条例，专用车辆停车除外。 -/
def appliesToParkingActivityRule (coveredLocalActivity specialPurposeVehicle : Bool) : Bool :=
  coveredLocalActivity && !specialPurposeVehicle

theorem appliesToParkingActivity (coveredLocalActivity : Bool) : appliesToParkingActivityRule coveredLocalActivity true = false := by cases coveredLocalActivity <;> rfl

example : appliesToParkingActivityRule true false = true := by decide
example : appliesToParkingActivityRule true true = false := by decide

/- 原文
第二十六条　机动车停车服务收费，区分不同停车设施的性质和特点，分别实行政府定价、政府指导价和市场调节价。
政府投资建设的机动车停车设施实行政府定价；国家机关、社会组织及其他公益、公用企业事业单位面向社会公众开放的停车设施等实行政府指导价；政府定价、政府指导价之外的停车设施实行市场调节价。
-/

/- 收费方式分类。政府投资建设的设施实行政府定价，其余列入指导价的设施实行政府指导价，其他实行市场调节价。 -/
inductive PriceClass where
  | government
  | guided
  | market
  deriving DecidableEq

def priceClass (governmentInvestment guidanceCategory : Bool) : PriceClass :=
  if governmentInvestment then .government
  else if guidanceCategory then .guided else .market

theorem governmentInvestmentSetsPriceClass (guidanceCategory : Bool) :
    priceClass true guidanceCategory = .government := by rfl

example : priceClass false true = .guided := by decide
example : priceClass false false ≠ .guided := by decide

/- 原文
第三十二条　在停车设施内停放机动车，应当按照收费标准支付停车服务费，并遵守下列规定：
（一）服从引导，按照标志指示方向规范停车，且车身不得超出停车泊位；
（二）不得占用、堵塞、封闭消防通道、人行盲道、疏散通道和安全出口；
（三）不得停放装有易燃、易爆、有毒、有害等危险物品的机动车；
（四）不得损坏停车设施、设备；
（五）不得占用新能源汽车专用泊位和无障碍停车设施；
（六）不得实施其他妨碍停车设施正常使用的行为；
（七）法律、法规规定的其他事项。
-/

/- 付费及规范停泊。应按标准付费并遵照标志指示方向停车。 -/
def meetsSelectedParkingDutiesRule (paidStandardCharge followedDirection : Bool) : Bool :=
  paidStandardCharge && followedDirection

theorem meetsSelectedParkingDuties (followedDirection : Bool) : meetsSelectedParkingDutiesRule false followedDirection = false := by rfl

example : meetsSelectedParkingDutiesRule true true = true := by decide
example : meetsSelectedParkingDutiesRule false true = false := by decide

/- 原文
第三十五条　任何单位和个人不得擅自设置、毁损、撤除公共停车设施停车泊位、道路停车泊位或者据为专用；不得设置地桩、地锁等障碍物，或者采取其他方式阻碍停车泊位的正常使用，但因城市市政公用设施日常维护确需临时占用的除外。
-/

/- 阻碍车位正常使用和维护例外。阻碍泊位正常使用原则上禁止，市政公用设施日常维护确需临时占用的除外。 -/
def prohibitsParkingObstructionRule (obstructsSpace necessaryTemporaryMaintenanceUse : Bool) : Bool :=
  obstructsSpace && !necessaryTemporaryMaintenanceUse

theorem prohibitsParkingObstruction (obstructsSpace : Bool) : prohibitsParkingObstructionRule obstructsSpace true = false := by cases obstructsSpace <;> rfl

example : prohibitsParkingObstructionRule true false = true := by decide
example : prohibitsParkingObstructionRule true true = false := by decide

/- 原文
第三十六条　在法定节假日、旅游旺季、大型群众性活动等期间，因临时停放机动车，但未影响道路交通通行的，公安机关交通管理部门可以采取提醒、告知、劝导等柔性执法方式督促及时改正，减少对道路通行秩序的影响。
-/

/- 柔性执法适用情形。在所列期间临时停车且未影响道路交通通行，可以采用柔性方式督促改正。 -/
def permitsFlexibleParkingEnforcementRule (temporaryParkingDuringListedPeriod trafficUnaffected : Bool) : Bool :=
  temporaryParkingDuringListedPeriod && trafficUnaffected

theorem permitsFlexibleParkingEnforcement (trafficUnaffected : Bool) : permitsFlexibleParkingEnforcementRule false trafficUnaffected = false := by rfl

example : permitsFlexibleParkingEnforcementRule true true = true := by decide
example : permitsFlexibleParkingEnforcementRule false true = false := by decide

/- 原文
第四十二条　本条例中下列用语的含义是：
（一）停车设施是指供机动车停放的室内或者露天场所以及相关配套设施，包括公共停车设施（场、库）、专用停车设施（场、库）、道路停车泊位、临时停车场及其配套的无障碍设施、充电设施等附属设施。
（二）公共停车设施是指根据规划独立建设、与公共建筑配套建设或者临时占地建设的供社会公众停放机动车的场所。
（三）专用停车设施是指主要供本单位、本住宅小区业主停放机动车，或者供专业车辆停放的场所。
（四）道路停车泊位是指在城市道路上依法施划的供社会公众停放机动车的场所。
（五）临时停车场是指利用闲置空地或者为举办大型群众性活动临时设置的供机动车临时停放的场所。
-/

/- 道路停车泊位定义。道路停车泊位是城市道路上依法施划的供社会公众停放机动车的场所。 -/
def isRoadParkingSpaceRule (lawfullyMarkedOnCityRoad publicMotorVehicleParking : Bool) : Bool :=
  lawfullyMarkedOnCityRoad && publicMotorVehicleParking

theorem isRoadParkingSpace (publicMotorVehicleParking : Bool) : isRoadParkingSpaceRule false publicMotorVehicleParking = false := by rfl

example : isRoadParkingSpaceRule true true = true := by decide
example : isRoadParkingSpaceRule false true = false := by decide

end LocalLaw.«甘肃省».«平凉市».«平凉市机动车停车条例»
