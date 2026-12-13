import Std

/- 《来宾市停车场管理条例》
来宾市人民代表大会常务委员会 · 索引公布日 2022-08-18，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109
-/

namespace LocalLaw.«广西壮族自治区».«来宾市».«来宾市停车场管理条例»

/- 原文
第十三条　下列建筑未按照配建标准建设停车场或者停车泊位不足的，应当在改建、扩建时补建，确因客观条件限制无法建设的除外：
（一）火车站、公路客运站等交通枢纽；
（二）体育（场）馆、影（剧）院、图书馆、医院、学校、会展场所、旅游景点、商务办公楼等公共场所；
（三）商场、旅馆、餐饮、娱乐等经营性场所；
（四）住宅建设项目；
（五）对外承担行政事务的办公场所；
（六）其他大（中）型建筑。
申请改变建筑物使用性质的，建筑物的停车场应当符合改变后建筑物的停车泊位配建指标，不符合的，不予批准。
-/

/- 改建、扩建时补建停车场。所列建筑未按标准配建或车位不足，改建、扩建时应补建，但客观条件限制无法建设的除外。 -/
def parkingAdditionRequired (listedBuilding : Bool) (missingStandard : Bool) (spacesInsufficient : Bool) (alteration : Bool) (expansion : Bool) (objectivelyImpossible : Bool) : Bool :=
  listedBuilding && (missingStandard || spacesInsufficient) && (alteration || expansion) && !objectivelyImpossible

theorem parkingAdditionRequiredRule (l m s a e : Bool) : parkingAdditionRequired l m s a e true = false := by simp [parkingAdditionRequired]

example : parkingAdditionRequired true false true false true false = true := by decide
example : parkingAdditionRequired true false true false true true = false := by decide

/- 原文
第十五条　单位或者个人在不改变土地性质的情况下，可以利用待建土地、存量建设用地、边角空地等场所设置临时公共停车场。
利用政府储备土地、边角空地等地块建设临时公共停车场的，由城市管理主管部门按照管理权限牵头征求有关部门意见后报市或者城区人民政府决定。
设置临时停车场，不得占用消防通道及地下管线检查井等市政基础设施，不得妨碍消防设施和市政基础设施的正常使用。
-/

/- 临时停车场选址约束。利用所列土地设置临时停车场不得改变土地性质、占用受保护设施或妨碍设施正常使用。 -/
def temporaryParkingSiteCompliant (eligibleLand : Bool) (unchangedLandUse : Bool) (occupiesProtectedFacility : Bool) (impairsFacilityUse : Bool) : Bool :=
  eligibleLand && unchangedLandUse && !occupiesProtectedFacility && !impairsFacilityUse

theorem temporaryParkingSiteCompliantRule (e u o : Bool) : temporaryParkingSiteCompliant e u o true = false := by simp [temporaryParkingSiteCompliant]

example : temporaryParkingSiteCompliant true true false false = true := by decide
example : temporaryParkingSiteCompliant true true false true = false := by decide

/- 原文
第二十三条　公共停车场和经营性专用停车场经营管理者应当遵守下列规定：
（一）在出入口显著位置设置公告牌，公告停车场名称、营业执照、收费依据和标准、车位数量和监督电话等信息；
（二）实行政府定价、政府指导价管理的，经营管理者应当按照规定的收费标准收费，实行市场调节价管理的，经营管理者应当按照公布的收费标准收费，并按照规定开具税务部门统一监制的发票；
（三）设置视频监控、出入口控制、车辆识别等安全技术防范系统，并保障其正常运行;
（四）维护和管理停车场设施、设备，电子计时计费装置应当依法经检定合格，停车场设施、设备出现损坏的，应当及时修复，保持正常运行；
（五）记录车辆出入信息，保持通道畅通，维护停放秩序，并按照规定妥善保管车辆出入、视频监控等记录；
（六）制定经营服务、车辆停放、安全保卫、消防、防汛、安全技术防范等管理制度和突发事件应急预案；
（七）在按照标准设置的车位数量范围内接受车辆停放，无正当理由不得拒绝提供车辆停放服务；
（八）向停车信息管理系统实时上传停车泊位信息和收费标准等相关信息；
（九）法律、法规的其他规定。
-/

/- 公共停车场和经营性专用停车场的停车服务义务。在按标准设置的车位数量范围内，无正当理由不得拒绝停放。 -/
def parkingRefusalProhibited (coveredOperator : Bool) (withinStandardCapacity : Bool) (refused : Bool) (validReason : Bool) : Bool :=
  coveredOperator && withinStandardCapacity && refused && !validReason

theorem parkingRefusalProhibitedRule (c w r : Bool) : parkingRefusalProhibited c w r true = false := by simp [parkingRefusalProhibited]

example : parkingRefusalProhibited true true true false = true := by decide
example : parkingRefusalProhibited true true true true = false := by decide

/- 原文
第二十六条　居住区业主大会或者业主委员会在管理规约中可以对车辆停放管理进行约定，明确车辆违规停放的处理等措施。住房和城乡建设主管部门、镇人民政府、街道办事处应当加强对管理规约编制的指导。
业主大会成立前，前期物业服务合同和临时管理规约应当明确约定车辆停放管理以及车辆违规停放处理措施等内容。
占用居住区内消防通道或者占用管理规约中明确禁止停放车辆的公共通道违规停放车辆的，业主委员会或者物业服务企业可以要求行为人排除妨碍、恢复原状，拒不履行的，应当向消防救援、公安机关交通管理等有关部门报告或者投诉。
-/

/- 居住区违规停车的报告或投诉。占用消防通道或管理规约明确禁停的公共通道时，业委会或物业企业可要求排除妨碍、恢复原状；拒不履行时应报告或投诉。 -/
def residentialParkingReportRequired (fireLane : Bool) (regulatedNoParkingPassage : Bool) (requestedCompliance : Bool) (refusedCompliance : Bool) : Bool :=
  (fireLane || regulatedNoParkingPassage) && requestedCompliance && refusedCompliance

theorem residentialParkingReportRequiredRule (f p r : Bool) : residentialParkingReportRequired f p r false = false := by simp [residentialParkingReportRequired]

example : residentialParkingReportRequired false true true true = true := by decide
example : residentialParkingReportRequired true false true false = false := by decide

/- 原文
第二十九条　市公安机关交通管理部门负责道路停车泊位的规划、设置和管理，以及除人行道非机动车外道路车辆停车秩序的管理工作。
城市管理主管部门负责人行道非机动车停车泊位的管理，以及人行道非机动车停车秩序管理工作。
其他单位和个人不得在道路设置道路停车泊位、停车指示标志以及引导他人占用道路非停车泊位区域进行停车。
-/

/- 道路停车秩序管理机关分工。城市管理主管部门负责人行道非机动车停车秩序，公安交管部门负责其余道路车辆停车秩序。 -/
def municipalSidewalkParkingOrder (onRoad : Bool) (sidewalk : Bool) (nonMotorVehicle : Bool) : Bool :=
  onRoad && sidewalk && nonMotorVehicle

theorem municipalSidewalkParkingOrderRule (r s : Bool) : municipalSidewalkParkingOrder r s false = false := by simp [municipalSidewalkParkingOrder]

example : municipalSidewalkParkingOrder true true true = true := by decide
example : municipalSidewalkParkingOrder true true false = false := by decide

/- 原文
第三十九条　违反本条例第二十一条第二款、第二十三条第八项、第三十五条第四项规定，经营管理者未向停车信息管理系统上传相关信息的，由公安机关交通管理部门责令限期改正；逾期不改正的，对经营者处二千元以上二万元以下罚款。
违反本条例第二十三条第三项规定，经营管理者未设置视频监控、出入口控制、车辆识别等安全技术防范系统或者系统不能正常运行的，由公安机关交通管理部门责令限期改正；逾期不改正的，对经营者处二千元以上二万元以下罚款。
-/

/- 停车数据未上传的逾期罚款。对于本条第一款引用的上传义务，责令限期改正后逾期不改正的罚款为二千元以上二万元以下。 -/
def parkingUploadFineAuthorized (missedRequiredUpload : Bool) (orderedCorrection : Bool) (overdue : Bool) (amount : Nat) : Bool :=
  missedRequiredUpload && orderedCorrection && overdue && decide (2000 ≤ amount ∧ amount ≤ 20000)

theorem parkingUploadFineAuthorizedRule : parkingUploadFineAuthorized true true true 2000 = true ∧ parkingUploadFineAuthorized true true true 20000 = true := by decide

example : parkingUploadFineAuthorized true true true 20000 = true := by decide
example : parkingUploadFineAuthorized true true true 20001 = false := by decide

/- 原文
第四十一条　违反本条例第二十四条第一款第五项规定，非残疾人驾驶或者乘坐的车辆占用无障碍停车泊位的，由公安机关交通管理部门责令改正；驾驶人不在现场或者虽在现场但拒绝立即改正的，处一百五十元罚款。
违反本条例第二十四条第一款第六项、第七项规定，非新能源机动车或者新能源机动车非充电状态下占用新能源机动车充电车位的，由城市管理主管部门责令改正；拒不改正的，处一百五十元罚款。
-/

/- 违规占用无障碍车位后的罚款。无残疾人驾驶或乘坐的车辆占用无障碍泊位，驾驶人不在现场或在场而拒绝立即改正的，处一百五十元罚款。 -/
def accessibleParkingFineTriggered (disabledDriverOrPassenger : Bool) (tookAccessibleSpace : Bool) (driverPresent : Bool) (refusesImmediateCorrection : Bool) : Bool :=
  !disabledDriverOrPassenger && tookAccessibleSpace && (!driverPresent || refusesImmediateCorrection)

theorem accessibleParkingFineTriggeredRule (d o : Bool) : accessibleParkingFineTriggered d o true false = false := by simp [accessibleParkingFineTriggered]

example : accessibleParkingFineTriggered false true false false = true := by decide
example : accessibleParkingFineTriggered false true true false = false := by decide

/- 原文
第四十三条　违反本条例第三十六条第六项规定，除国家、自治区法定节假日实行免费停放外，机动车持续占用免费道路停车泊位时间超过四十八小时的，由公安机关交通管理部门责令改正，处一百五十元罚款。
-/

/- 持续占用免费道路泊位。除法定节假日实行免费停放的情形外，机动车持续占用免费道路泊位超过四十八小时，责令改正并罚款一百五十元。 -/
def extendedFreeParkingFineTriggered (motorVehicle : Bool) (freeRoadSpace : Bool) (holidayFreeParking : Bool) (hours : Nat) : Bool :=
  motorVehicle && freeRoadSpace && !holidayFreeParking && decide (48 < hours)

theorem extendedFreeParkingFineTriggeredRule : extendedFreeParkingFineTriggered true true false 48 = false := by decide

example : extendedFreeParkingFineTriggered true true false 49 = true := by decide
example : extendedFreeParkingFineTriggered true true true 49 = false := by decide

/- 原文
第四十四条　违反本条例第三十七条规定，在道路停车泊位内违法设置地桩、地锁、围栏、移动可拆卸停车设施等障碍物的，由公安交通管理部门或者城市管理主管部门按照各自权限责令限期改正，恢复原状，并处每车位每日二百元罚款；逾期不履行的，依法实施代履行。
-/

/- 道路泊位障碍物罚款。违法设置障碍物的，按每车位每日二百元计罚。 -/
def parkingObstacleFine (spaces days : Nat) : Nat :=
  spaces * days * 200

theorem parkingObstacleFineAdditionalSpace (spaces : Nat) :
    parkingObstacleFine (spaces + 1) 1 = parkingObstacleFine spaces 1 + 200 := by
  simp [parkingObstacleFine, Nat.add_mul]

example : parkingObstacleFine 2 3 = 1200 := by decide
example : parkingObstacleFine 2 3 ≠ 1000 := by decide

end LocalLaw.«广西壮族自治区».«来宾市».«来宾市停车场管理条例»
