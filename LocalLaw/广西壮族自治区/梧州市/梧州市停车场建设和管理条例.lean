import Std

/- 《梧州市停车场建设和管理条例》
梧州市人民代表大会常务委员会 · 索引公布日 2018-04-15，施行日 2018-07-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01665371ea1903f9
-/

namespace LocalLaw.«广西壮族自治区».«梧州市».«梧州市停车场建设和管理条例»

/- 原文
第三条　本条例有关用语的含义如下：
（一）停车场，是指提供机动车停放服务的露天或者室内场所，包括公共停车场、专用停车场和道路停车泊位。
（二）公共停车场，是指根据规划独立或者配套建设，以及在道路以外占地设置的，为公众提供机动车停放服务的场所。
（三）专用停车场,是指主要为本单位、本居住区提供机动车停放服务的场所。
（四）道路停车泊位，是指依法在城市道路范围内统一施划的，为公众提供机动车临时停放服务的场所。
（五）停车场经营者，是指向社会公众提供机动车有偿停放服务的自然人、法人和其他组织。
-/

/- 停车场类型和经营者。区分公共停车场、专用停车场和道路停车泊位，并以面向公众的有偿机动车停放服务识别经营者。 -/
def roadParkingSpace (cityRoad legallyMarked publicTemporaryParking : Bool) : Bool :=
  cityRoad && legallyMarked && publicTemporaryParking
def publicParkingFacility (independentlyOrAncillarilyPlanned offRoadPublicFacility publicMotorParking : Bool) : Bool :=
  (independentlyOrAncillarilyPlanned || offRoadPublicFacility) && publicMotorParking
def dedicatedParkingFacility (mainlyForUnitOrResidents motorParking : Bool) : Bool :=
  mainlyForUnitOrResidents && motorParking
def parkingOperator (eligibleEntity publicMotorParking paid : Bool) : Bool :=
  eligibleEntity && publicMotorParking && paid
theorem roadSpaceAndCommercialOperator :
    roadParkingSpace true true true = true ∧ parkingOperator true true false = false := by decide
example : publicParkingFacility false true true = true := by decide
example : roadParkingSpace true false true = false := by decide

/- 原文
第十七条　居住区内的停车位、停车场应当首先满足业主的停车需要。
居住区没有停车场或者停车场不能满足业主停车需要的，经业主大会通过，可以邀请公安机关交通管理部门指导，在不影响道路安全和畅通、不占用消防通道及绿地的情况下，在居住区内业主共有的道路以及其他场地划定停车位。
-/

/- 居住区新增泊位。没有停车场或业主需求无法满足时，经业主大会通过可在共有道路和其他场地划定泊位，但不得影响道路安全畅通或占用消防通道及绿地。 -/
def residentialSpacesAllowed
    (noFacility unmetNeed ownerAssemblyApproval commonLand roadSafety roadFlow
      blocksFireLane occupiesGreenSpace : Bool) : Bool :=
  (noFacility || unmetNeed) && ownerAssemblyApproval && commonLand &&
    roadSafety && roadFlow && !blocksFireLane && !occupiesGreenSpace
theorem residentialParkingProtectsGreenSpace :
    residentialSpacesAllowed false true true true true true false true = false := by decide
example : residentialSpacesAllowed true false true true true true false false = true := by decide
example : residentialSpacesAllowed false true false true true true false false = false := by decide

/- 原文
第十八条　城市道路规划红线外与建筑物外缘之间的非业主所有的开放式场地，由市公安机关交通管理部门提出意见，经市城乡规划、城市管理等部门同意，可以设置为停车场。
-/

/- 开放式场地设置停车场。规划红线外与建筑物外缘间的非业主所有开放场地，经市交管提出意见及相关部门同意可以设停车场。 -/
def openSiteParkingAllowed
    (outsideRoadRedLine betweenLineAndBuilding openSite nonOwnerLand trafficOpinion
      planningApproved cityManagementApproved otherApprovals : Bool) : Bool :=
  outsideRoadRedLine && betweenLineAndBuilding && openSite && nonOwnerLand && trafficOpinion &&
    planningApproved && cityManagementApproved && otherApprovals
theorem openSiteNeedsDepartmentApprovals :
    openSiteParkingAllowed true true true true true true false true = false := by decide
example : openSiteParkingAllowed true true true true true true true true = true := by decide
example : openSiteParkingAllowed true true true false true true true true = false := by decide

/- 原文
第二十八条　违反本条例第十三条第一款规定，未按照停车场配建标准或者相关设计方案配建、增建停车场的，由市城乡规划主管部门责令改正，处违法建筑整体建设工程造价百分之五以上百分之十以下的罚款。
违反本条例第十三条第三款规定，擅自将已经建成或者投入使用的停车场停用或者改作他用的，由公安机关交通管理部门责令限期恢复使用，逾期不恢复的，从停用或者改作他用之日起按照每日每平方米二元处以罚款。
-/

/- 违规配建及违规停用罚款。未按标准或设计配建按整体造价百分之五至十处罚；擅自停用或改作他用且逾期未恢复，自停用或改用之日起按每日每平方米二元计算。 -/
def parkingConstructionFineValid (totalCost fine : Nat) : Bool :=
  decide (5 * totalCost ≤ 100 * fine ∧ 100 * fine ≤ 10 * totalCost)
def parkingDisuseFine (unauthorized overdue : Bool) (daysSinceDisuse area : Nat) : Nat :=
  if unauthorized && overdue then 2 * daysSinceDisuse * area else 0
theorem parkingFineBoundsAndAccrual :
    parkingConstructionFineValid 100 5 = true ∧
    parkingConstructionFineValid 100 10 = true ∧ parkingDisuseFine true true 3 10 = 60 := by decide
example : parkingConstructionFineValid 100 11 = false := by decide
example : parkingDisuseFine true false 3 10 = 0 := by decide

/- 原文
第三十条　违反本条例第二十五条规定，持续占用免费道路停车泊位超过四十八小时，机动车驾驶人不在现场或者虽在现场但拒绝立即驶离的，由公安机关交通管理部门处一百五十元罚款，并可以将该车辆拖移至指定地点停放。
-/

/- 免费道路泊位超时占用。连续占用免费道路停车泊位超过四十八小时且驾驶人不在现场或拒绝立即驶离，处一百五十元罚款并可拖移。 -/
def freeRoadParkingEnforcement (freeRoadSpace : Bool) (hours : Nat)
    (driverPresent refusesImmediateDeparture : Bool) : Bool :=
  freeRoadSpace && decide (48 < hours) && (!driverPresent || refusesImmediateDeparture)
def freeRoadParkingFine (enforceable : Bool) : Nat := if enforceable then 150 else 0
theorem freeRoadParkingFineThreshold :
    freeRoadParkingFine (freeRoadParkingEnforcement true 48 false false) = 0 ∧
    freeRoadParkingFine (freeRoadParkingEnforcement true 49 false false) = 150 := by decide
example : freeRoadParkingEnforcement true 49 true false = false := by decide
example : freeRoadParkingEnforcement true 49 true true = true := by decide

end LocalLaw.«广西壮族自治区».«梧州市».«梧州市停车场建设和管理条例»
