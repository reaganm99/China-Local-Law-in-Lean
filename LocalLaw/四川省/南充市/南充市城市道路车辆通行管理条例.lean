import Std

/- 《南充市城市道路车辆通行管理条例》
南充市人民代表大会常务委员会 · 索引公布日 2018-12-13，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee67ceff4a8a
-/

namespace LocalLaw.«四川省».«南充市».«南充市城市道路车辆通行管理条例»

/- 原文
第四条　城市道路车辆通行管理应当坚持科学规划城市交通，合理配置道路资源；坚持绿色交通理念，优先发展公共交通；坚持以人为本，为公众提供便捷、高效的服务。
-/

/- 城市交通管理原则。道路资源应合理配置，公共交通应优先发展，并向公众提供便捷高效的服务 -/
def trafficPrinciples (planned allocated green publicTransitFirst convenient efficient : Bool) : Bool :=
  planned && allocated && green && publicTransitFirst && convenient && efficient
theorem serviceDoesNotReplaceTransitPriority (p a g : Bool) :
    trafficPrinciples p a g false true true = false := by simp [trafficPrinciples]
example : trafficPrinciples true true true true true true = true := rfl
example : trafficPrinciples true true false true true true = false := rfl

/- 原文
第八条　新建、改建、扩建城市道路时，交通信号灯、交通标志、交通标线等交通安全设施应当按照国家标准，与道路主体工程同时设计、同时施工、同时投入使用；交通安全设施经验收合格后，方可投入使用。
公安机关交通管理部门应当参与城市道路及其交通安全设施的规划、设计、建设和验收。
-/

/- 道路交通安全设施的同步建设和投用。设施须符合国家标准、随主体工程同步设计施工及投入使用，投用前须验收合格 -/
def facilitiesMayEnterUse (standard design construction commissioning accepted : Bool) : Bool :=
  standard && design && construction && commissioning && accepted
theorem acceptanceRequiredBeforeUse (s d c u : Bool) :
    facilitiesMayEnterUse s d c u false = false := by simp [facilitiesMayEnterUse]
example : facilitiesMayEnterUse true true true true true = true := rfl
example : facilitiesMayEnterUse true false true true true = false := rfl

/- 原文
第十二条　市城乡规划、交通运输、公安机关交通管理等部门应当按照职责分工，根据公共交通客运需求和道路通行情况，优化公交线路，合理布局公交站点，科学设置公交专用车道，构建公交优先体系。
-/

/- 部门职责与公交优先规划。有关部门按分工，依据公交客运需求和道路通行情况安排线路、站点和专用车道 -/
def transitPlanning (responsibility demand roadConditions routes stops lanes : Bool) : Bool :=
  responsibility && demand && roadConditions && routes && stops && lanes
theorem roadConditionsAreRequired (r d : Bool) :
    transitPlanning r d false true true true = false := by simp [transitPlanning]
example : transitPlanning true true true true true true = true := rfl
example : transitPlanning true false true true true true = false := rfl

/- 原文
第十六条　城市道路范围内一般不设置停车泊位。有以下情形之一的，公安机关交通管理部门可以在不影响车辆、行人通行的情况下设置停车泊位：
（一）停车泊位与停车需求矛盾突出的居住小区，其周边道路具备夜间时段性停车条件的；
（二）停车需求集中但现有停车资源无法满足的学校、医院、商业中心等公共场所，其周边道路条件允许的；
（三）停车资源严重不足区域的人行道范围内，条件允许且不影响行人正常行走的。
-/

/- 城市道路设置停车泊位的例外。车辆和行人通行不受影响，并满足居住小区夜间停车、公共场所停车或严重短缺区域人行道停车条件之一时，可设置泊位 -/
def roadParkingPermitted (vehicleClear pedestrianClear housingPressure nightConditions
    publicDemand publicRoadSuitable severeShortage sidewalkSuitable : Bool) : Bool :=
  vehicleClear && pedestrianClear &&
    ((housingPressure && nightConditions) || (publicDemand && publicRoadSuitable) ||
      (severeShortage && sidewalkSuitable))
theorem pedestrianInterferenceBlocksParking (v a b c d e f : Bool) :
    roadParkingPermitted v false a b c d e f = false := by simp [roadParkingPermitted]
example : roadParkingPermitted true true true true false false false false = true := rfl
example : roadParkingPermitted true true true false false false true false = false := rfl

/- 原文
第十八条　公安机关交通管理部门根据道路和交通流量的具体情况，可以对车辆采取疏导、限制通行、禁止通行等措施。
非紧急情况下，采取限制通行、禁止通行等措施的路段、时间以及车辆的种类、使用性质、动力类型等，由公安机关交通管理部门会同相关部门确定，经市人民政府批准后实施，并提前向社会公告，及时设置或者调整交通信号灯、交通标志、交通标线。
-/

/- 非紧急限行和禁行程序。非紧急限行或禁行按道路和流量具体情况，会同有关部门确定，经市政府批准后实施，提前公告并及时设置或调整信号标志标线 -/
def nonEmergencyRestrictionCompliant (roadFlow jointDecision cityApproval priorNotice signals : Bool) : Bool :=
  roadFlow && jointDecision && cityApproval && priorNotice && signals
theorem noticeDoesNotReplaceApproval (r j s : Bool) :
    nonEmergencyRestrictionCompliant r j false true s = false := by simp [nonEmergencyRestrictionCompliant]
example : nonEmergencyRestrictionCompliant true true true true true = true := rfl
example : nonEmergencyRestrictionCompliant true true true false true = false := rfl

/- 原文
第二十一条　电动车应当经公安机关交通管理部门登记，取得行驶证和号牌后，方可上道路行驶；未经登记的电动车不得上道路行驶。
设计最高时速、空车质量、外形尺寸不符合电动自行车国家安全技术标准，且未列入国家工业和信息化部《道路机动车辆生产企业及产品公告》的两轮电动车，本条例实施前经公安机关交通管理部门登记的，可以上道路行驶；本条例实施后，不予登记。国家、省另有规定的，从其规定。
-/

/- 未达标且未列目录的两轮电动车过渡规则。在国家、省无另行规定时，未达标且未列目录的两轮电动车以条例实施前登记为通行过渡条件，实施后不予登记 -/
def legacyElectricTravel (registeredBefore : Bool) : Bool × Bool :=
  (registeredBefore, false)
theorem legacyRegistrationAllowsTravelOnly :
    legacyElectricTravel true = (true, false) := rfl
example : (legacyElectricTravel true).1 = true := rfl
example : legacyElectricTravel false = (false, false) := rfl

/- 原文
第二十二条　已登记的电动车不得改变已登记的技术参数和外形结构，不得加装车厢、遮雨（阳）篷等。
邮政、快递、环卫等专用车辆应当按照公安机关交通管理部门的要求，采用统一的车体外观和标识。
-/

/- 登记车辆禁止变更与专用车辆统一外观。登记车辆不得改变登记参数及车体结构或违规加装，专用车辆还须采用部门要求的统一外观与标识 -/
def electricVehicleCompliant (parametersChanged structureChanged attachment
    special uniformBody uniformMark : Bool) : Bool :=
  !parametersChanged && !structureChanged && !attachment &&
    (!special || (uniformBody && uniformMark))
theorem specialAppearanceDoesNotAllowAddOns (p s : Bool) :
    electricVehicleCompliant p s true true true true = false := by simp [electricVehicleCompliant]
example : electricVehicleCompliant false false false true true true = true := rfl
example : electricVehicleCompliant false false false true true false = false := rfl

/- 原文
第二十六条　公安机关交通管理、城市管理等部门应当严格依法行使法定职权、履行法定职责、遵守法定程序，加强对执法人员的管理、教育和培训、考核，提高执法人员的素质和道路交通管理水平。
-/

/- 交通管理执法及人员管理。主管部门依法用权、履责、遵守程序，并加强执法人员管理、教育培训和考核 -/
def trafficEnforcementCompliant (power duty procedure management training assessment : Bool) : Bool :=
  power && duty && procedure && management && training && assessment
theorem trainingDoesNotReplaceProcedure (p d m : Bool) :
    trafficEnforcementCompliant p d false m true true = false := by simp [trafficEnforcementCompliant]
example : trafficEnforcementCompliant true true true true true true = true := rfl
example : trafficEnforcementCompliant true true true true true false = false := rfl

/- 原文
第二十九条　违反本条例第十条规定，故意损毁、移动、涂改交通安全设施，造成危害后果，尚不构成犯罪的或者擅自设置交通标志以外的其他交通指引性标志标牌的，由公安机关交通管理部门处以一千元的罚款。
-/

/- 交通安全设施违法的罚款。故意损毁、移动或涂改造成危害后果且尚不构成犯罪，或者擅设其他交通指引标牌，处一千元罚款 -/
def facilityFine (intentionalInterference harmful criminal unauthorizedOtherSign : Bool) : Option Nat :=
  if unauthorizedOtherSign || (intentionalInterference && harmful && !criminal) then some 1000 else none
theorem unauthorizedSignsTriggerFine (i h c : Bool) : facilityFine i h c true = some 1000 := rfl
example : facilityFine true true false false = some 1000 := rfl
example : facilityFine true true true false = none := rfl

/- 原文
第三十一条　违反本条例第十三条第三款规定，擅自占用公交专用车道的，由公安机关交通管理部门处以一百元的罚款。
-/

/- 擅占公交专用车道的罚款。擅自占用公交专用车道，处一百元罚款 -/
def busLaneFine (occupied authorized : Bool) : Option Nat :=
  if occupied && !authorized then some 100 else none
theorem authorizedBusLaneUseHasNoFine (occupied : Bool) : busLaneFine occupied true = none := by
  simp [busLaneFine]
example : busLaneFine true false = some 100 := rfl
example : busLaneFine false false = none := rfl

/- 原文
第三十二条　违反本条例第十四条第二款规定，公共汽车不按照规定进出站点或者在站点以外路段上下乘客的，由公安机关交通管理部门处以五十元的罚款。
-/

/- 公交车辆进出站及上下乘客规则。公共汽车不按规定进出站点或者在站点外上下乘客，处五十元罚款 -/
def busStopFine (entryExitCompliant offStopBoardingOrAlighting : Bool) : Option Nat :=
  if !entryExitCompliant || offStopBoardingOrAlighting then some 50 else none
theorem offStopBoardingAloneTriggersFine : busStopFine true true = some 50 := rfl
example : busStopFine false false = some 50 := rfl
example : busStopFine true false = none := rfl

/- 原文
第三十六条　违反本条例第二十三条第二款规定，驾驶人有下列行为之一的，由公安机关交通管理部门责令改正，情节轻微的，处以警告；情节较重的，处以五十元的罚款:
（一）未悬挂号牌上道路行驶，不按规定安装号牌，故意遮挡、污损号牌或者套用、挪用其他车辆号牌的；
（二）不按照交通信号规定通行的；
（三）不按照规定的路段或者时间通行的；
（四）逆向行驶、超速行驶或者不按照规定的车道行驶的。
驾驶人有前款规定的行为，造成交通事故的，依法承担相应的法律责任。
-/

/- 驾驶人违法的分级处置。号牌、信号、路段时段及驾驶方向、速度和车道方面的列举违法应责令改正，轻微警告、较重罚五十元，造成事故依法承担相应责任 -/
inductive DriverSanction where
  | warning | fine (yuan : Nat)
def driverResponse (plate signal placeOrTime driving serious accidentCaused : Bool) :
    Bool × Option DriverSanction × Bool :=
  if plate || signal || placeOrTime || driving then
    (true, some (if serious then .fine 50 else .warning), accidentCaused)
  else (false, none, false)
theorem warningCanAccompanyAccidentLiability (s p d : Bool) :
    driverResponse true s p d false true = (true, some .warning, true) := rfl
example : driverResponse false false false true true false = (true, some (.fine 50), false) := rfl
example : driverResponse false false false false true true = (false, none, false) := rfl

/- 原文
第三十七条　依法履行公职的人员不履行或者不依法履行城市道路车辆通行管理职责的，由主管部门视情节予以批评教育、责令改正、给予处分。
-/

/- 公职人员失职与主管部门处置。依法履行公职人员不履行或不依法履行交通管理职责，由主管部门视情节处理 -/
def trafficDutyReview (publicOfficer performed lawful : Bool) : Bool :=
  publicOfficer && (!performed || !lawful)
theorem unlawfulPerformanceTriggersReview : trafficDutyReview true true false = true := rfl
example : trafficDutyReview true false true = true := rfl
example : trafficDutyReview true true true = false := rfl

end LocalLaw.«四川省».«南充市».«南充市城市道路车辆通行管理条例»
