import Std

/- 《葫芦岛市机动车停车管理条例》
葫芦岛市人民代表大会常务委员会 · 索引公布日 2024-06-12，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7b7c9ba0cc0
-/

namespace LocalLaw.«辽宁省».«葫芦岛市».«葫芦岛市机动车停车管理条例»

/- 原文
第十二条　市、县（市）区人民政府住房和城乡建设管理部门应当会同同级公安机关交通管理、城市管理、自然资源、发展改革、交通运输、应急管理、消防救援等部门和单位，依据停车设施专项规划，组织编制本行政区域的公共停车场年度建设计划，经本级人民政府批准后组织实施。
公共停车场年度建设计划应当包括商业街区、居住区、中小学校、大型医院等停车设施供需矛盾突出区域的停车综合改善方案。
-/

/- 批准和实施程序。年度建设计划按专项规划会同相关部门编制，经本级政府批准后实施 -/
def annualPlanReady (basedOnSpecialPlan jointlyPrepared approvedByGovernment : Bool) : Bool :=
  basedOnSpecialPlan && jointlyPrepared && approvedByGovernment

theorem annualPlanRequiresApproval (basedOnPlan jointlyPrepared : Bool) :
    annualPlanReady basedOnPlan jointlyPrepared false = false := by
  cases basedOnPlan <;> cases jointlyPrepared <;> decide

example : annualPlanReady true true true = true := by decide
example : annualPlanReady true false true = false := by decide

/- 原文
第十三条　待建土地、空闲厂区、边角空地、未移交道路或者其他闲置场所，经土地使用权人同意，可以设置临时公共停车场。
设置临时公共停车场，由市、县（市）人民政府组织住房和城乡建设管理、公安机关交通管理、城市管理、自然资源、发展改革、交通运输、应急管理、消防救援等部门和单位，通过联席会议（或者相关综合协调制度）进行审定，不用办理相关审批手续。
-/

/- 场地及审定程序。闲置场地经土地使用权人同意和联席会议或相关综合协调制度审定后，可设置临时公共停车场，该程序无需办理相关审批手续 -/
def temporaryParkingReady (idleSite consent jointReview coordinationReview : Bool) : Bool :=
  idleSite && consent && (jointReview || coordinationReview)

theorem temporaryParkingRequiresConsent (idleSite jointReview coordinationReview : Bool) :
    temporaryParkingReady idleSite false jointReview coordinationReview = false := by
  cases idleSite <;> cases jointReview <;> cases coordinationReview <;> decide

example : temporaryParkingReady true true false true = true := by decide
example : temporaryParkingReady true true false false = false := by decide

/- 原文
第二十八条　因法定节假日、举办大型群众性活动等原因，停车设施不能满足社会停车需求时，公安机关交通管理部门可以设置临时公共停车区域，也可以协调国家机关、企事业单位临时向社会公众开放停车设施。
-/

/- 法定节假日和大型群众性活动。因法定节假日或举办大型群众性活动导致停车设施无法满足社会停车需求时，交管部门可临时设置公共停车区域或协调临时开放停车设施 -/
def temporaryParkingMeasures (holiday largeEvent insufficientDueToOccasion : Bool) : Bool :=
  (holiday || largeEvent) && insufficientDueToOccasion

theorem holidayAloneDoesNotTrigger :
    temporaryParkingMeasures true false false = false := by decide

example : temporaryParkingMeasures false true true = true := by decide
example : temporaryParkingMeasures false false true = false := by decide

/- 原文
第三十条　下列区域禁止停车：
（一）在设有禁停标志、标线的路段，在机动车道与非机动车道、人行道之间设有隔离设施的路段以及人行横道、施工地段；
（二）交叉路口、铁路道口、急弯路、宽度不足四米的窄路、桥梁、陡坡、隧道以及距离上述地点五十米以内的路段；
（三）公共汽车站、急救站、加油站、加气站、消防栓或者消防队（站）门前以及距离上述地点三十米以内的路段，除使用上述设施的以外；
（四）法律、法规规定的其他禁止停车的区域。
-/

/- 第三项的距离门槛和设施使用例外。第三项所列设施门前及三十米以内的路段禁止停车，使用相关设施的除外 -/
def parkingForbiddenNearFacility (meters : Nat) (usingFacility : Bool) : Bool :=
  decide (meters ≤ 30) && !usingFacility

theorem thirtyMeterBoundary :
    parkingForbiddenNearFacility 30 false = true := by decide

example : parkingForbiddenNearFacility 0 false = true := by decide
example : parkingForbiddenNearFacility 31 false = false := by decide
example : parkingForbiddenNearFacility 30 true = false := by decide

end LocalLaw.«辽宁省».«葫芦岛市».«葫芦岛市机动车停车管理条例»


/- 《葫芦岛市机动车停车管理条例》
葫芦岛市人民代表大会常务委员会 · 索引公布日 2024-06-12，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7b7c9ba0cc0
-/

namespace LocalLaw.«辽宁省».«葫芦岛市».«葫芦岛市机动车停车管理条例».Extra31

/- 原文
第三十一条　机动车驾驶人驾驶机动车在非禁止停车的道路路边临时停车时，应当紧靠道路右侧，不得妨碍其他车辆、行人通行，且机动车驾驶人不得离车，上下人员或者装卸物品后，立即驶离。
-/

/- 非禁止停车道路路边的临时停车。驾驶人临时停车须紧靠道路右侧，不妨碍其他车辆及行人通行，不离车，并在上下人员或装卸物品后立即驶离。 -/
structure TemporaryRoadsideStop where
  isTemporaryMotorVehicleRoadsideStop : Bool
  parkingProhibitedOnRoad : Bool
  closeToRightEdge : Bool
  obstructsVehicles : Bool
  obstructsPedestrians : Bool
  driverLeavesVehicle : Bool
  loadingOrPassengerTransferFinished : Bool
  departsImmediatelyAfterward : Bool

def violatesTemporaryStopRule (stop : TemporaryRoadsideStop) : Bool :=
  stop.isTemporaryMotorVehicleRoadsideStop && !stop.parkingProhibitedOnRoad &&
    (!stop.closeToRightEdge || stop.obstructsVehicles || stop.obstructsPedestrians ||
      stop.driverLeavesVehicle ||
      (stop.loadingOrPassengerTransferFinished && !stop.departsImmediatelyAfterward))

theorem late_departure_violates_rule (stop : TemporaryRoadsideStop)
    (temporary : stop.isTemporaryMotorVehicleRoadsideStop = true)
    (parkingAllowed : stop.parkingProhibitedOnRoad = false)
    (finished : stop.loadingOrPassengerTransferFinished = true)
    (late : stop.departsImmediatelyAfterward = false) :
    violatesTemporaryStopRule stop = true := by
  simp [violatesTemporaryStopRule, temporary, parkingAllowed, finished, late]

example : violatesTemporaryStopRule ⟨true, false, true, false, false, true, false, false⟩ = true := rfl
example : violatesTemporaryStopRule ⟨true, false, true, false, false, false, true, true⟩ = false := rfl

end LocalLaw.«辽宁省».«葫芦岛市».«葫芦岛市机动车停车管理条例».Extra31
