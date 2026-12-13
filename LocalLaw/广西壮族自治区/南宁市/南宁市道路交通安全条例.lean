import Std

/- 《南宁市道路交通安全条例》
南宁市人民代表大会常务委员会 · 索引公布日 2026-06-05，施行日 2026-06-05
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
-/

namespace LocalLaw.«广西壮族自治区».«南宁市».«南宁市道路交通安全条例»

/- 原文
第九条　改建、扩建后的道路，沿路的电力、通信、供水、绿化等设施可能影响道路交通安全的，建设单位应当按照规范设置相应的警示标志或者采取其他的安全防范措施，设施所有人应当予以配合。
-/

/- 警示或防范措施。改扩建道路沿线设施可能影响交通安全时须设置警示标志或采取其他安全措施 -/
def roadWorkSafeguards (rebuilt risk warning otherMeasure : Bool) : Bool :=
  !(rebuilt && risk) || warning || otherMeasure

theorem roadWorkSafeguardsTest : roadWorkSafeguards true true false true = true := by decide
example : roadWorkSafeguards true true false true = true := by decide
example : roadWorkSafeguards true true false false = false := by decide

/- 原文
第二十条　在城市、镇建成区范围内，运输渣土、砂石等建筑材料或者建筑垃圾的机动车应当按照有关部门指定的时间、路线通行，行驶时速不得超过四十公里。
-/

/- 建成区运输车辆通行。所列运输车辆在城市或镇建成区须按指定时间、路线通行，时速不超过四十公里 -/
def constructionHaulCompliance (coveredTransport builtUp prescribedTime prescribedRoute : Bool)
    (speedKmh : Nat) : Bool :=
  !(coveredTransport && builtUp) ||
    (prescribedTime && prescribedRoute && decide (speedKmh ≤ 40))

theorem constructionHaulSpeedLimit (speedKmh : Nat) :
    constructionHaulCompliance true true true true speedKmh = decide (speedKmh ≤ 40) := by rfl
example : constructionHaulCompliance true true true true 40 = true := by decide
example : constructionHaulCompliance true true true true 41 = false := by decide
example : constructionHaulCompliance true true false true 39 = false := by decide

/- 原文
第三十六条　道路交通事故发生后，驾驶人应当立即停车，保护现场，并按照有关规定向公安机关交通管理部门报案。
-/

/- 事故后驾驶员义务。事故后须立即停车、保护现场、按规定报案 -/
def crashDuties (immediateStop protectedScene reported : Bool) : Bool :=
  immediateStop && protectedScene && reported

theorem crashDutiesTest : crashDuties true true true = true := by decide
example : crashDuties true true true = true := by decide
example : crashDuties true false true = false := by decide

/- 原文
第三十七条　公安机关交通管理部门处理交通事故需要对车辆、物品进行检测、鉴定的，所产生的运送、车辆拖曳等费用，由公安机关交通管理部门承担；但当事人自行检测、鉴定的除外。
-/

/- 行政检测鉴定费用承担。公安交通管理部门处理事故所需检测鉴定的运送拖曳费用由其承担，当事人自办除外 -/
def trafficTestingCostBearer (requiredByAuthority selfInitiated : Bool) : Bool :=
  requiredByAuthority && !selfInitiated

theorem trafficTestingCostBearerTest : trafficTestingCostBearer true false = true := by decide
example : trafficTestingCostBearer true false = true := by decide
example : trafficTestingCostBearer true true = false := by decide

/- 原文
第四十一条　下列事项可以在报刊或者公安机关交通管理部门的网站上公告：
（一）车辆被扣留后，逾期不接受处理的；
（二）机动车所有人逾期未办理车辆注销登记，其登记证书、号牌、行驶证被依法作废的；
（三）机动车驾驶证被依法作废或者停止使用的；
（四）有道路交通违法行为，逾期不接受处理的；
（五）其他需要公告的事项。
-/

/- 公告事项。扣留车辆逾期未处理、证照依法作废等列举事项可以公告 -/
def trafficNoticeEligible (detainedOverdue registrationVoided licenseVoidedOrSuspended violationOverdue otherNecessary : Bool) : Bool :=
  detainedOverdue || registrationVoided || licenseVoidedOrSuspended || violationOverdue || otherNecessary

theorem trafficNoticeEligibleTest : trafficNoticeEligible false false true false false = true := by decide
example : trafficNoticeEligible false false true false false = true := by decide
example : trafficNoticeEligible false false false false false = false := by decide

/- 原文
第四十六条　公安机关交通管理部门根据道路交通安全管理工作的需要，可以聘用道路交通安全协管人员协助交通警察维护道路交通秩序。
道路交通安全协管人员、志愿服务人员等交通管理辅助人员协助交通警察维护道路交通秩序的，车辆、行人应当服从管理。
-/

/- 服从辅助管理。交通管理辅助人员协助交警维护秩序时，车辆与行人须服从管理 -/
def trafficAssistantCompliance (assisting coveredRoadUser complied : Bool) : Bool :=
  !(assisting && coveredRoadUser) || complied

theorem trafficAssistantComplianceTest : trafficAssistantCompliance true true true = true := by decide
example : trafficAssistantCompliance true true true = true := by decide
example : trafficAssistantCompliance true true false = false := by decide

/- 原文
第四十八条　交通警察执行职务时，对于未影响道路通行的情节轻微的道路交通安全违法行为，可以对违法行为人给予口头警告后放行。
对电动自行车交通安全违法行为，公安机关交通管理部门可以通过设立交通违法教育室（点）、考核交通法律法规知识、组织观看交通安全宣传片、发放交通安全宣传资料等方式，加强对电动自行车驾驶人的安全教育。
-/

/- 口头警告后放行。轻微交通安全违法且未影响通行时可口头警告后放行 -/
def verbalTrafficWarningEligible (violation minor affectedPassage : Bool) : Bool :=
  violation && minor && !affectedPassage

theorem verbalTrafficWarningEligibleTest : verbalTrafficWarningEligible true true false = true := by decide
example : verbalTrafficWarningEligible true true false = true := by decide
example : verbalTrafficWarningEligible true true true = false := by decide

/- 原文
第五十二条　违反本条例第十三条第二款规定，将道路停车泊位据为己用的，责令改正，处每泊位每日三百元罚款；改作其他用途的，责令改正，处每泊位每日五百元罚款。
-/

/- 道路停车泊位违法占用罚款。据为己用每日每泊位三百元，改作他用每日每泊位五百元 -/
def roadSpaceMisuseFine (repurposed : Bool) (spaces days : Nat) : Nat :=
  (if repurposed then 500 else 300) * spaces * days

theorem roadSpaceMisuseFineTest : roadSpaceMisuseFine true 2 3 = 3000 := by decide
example : roadSpaceMisuseFine true 2 3 = 3000 := by decide
example : roadSpaceMisuseFine false 2 3 = 1800 := by decide

/- 原文
第五十三条　违反本条例第十九条规定，在道路上驾驶机动车、非机动车进行互相追逐、竞驶、竞技、驾驶表演等行为，危害道路交通安全的，属于非机动车的，处二百元罚款；属于机动车的，处二千元罚款，情节恶劣构成犯罪的，依法追究刑事责任。
-/

/- 危害道路交通安全的列举驾驶行为罚款。所列违法行为按机动车二千元、非机动车二百元计罚 -/
def dangerousDrivingFine (coveredViolation motorVehicle : Bool) : Nat :=
  if coveredViolation then (if motorVehicle then 2000 else 200) else 0

theorem dangerousDrivingFineTest : dangerousDrivingFine true true = 2000 := by decide
example : dangerousDrivingFine true true = 2000 := by decide
example : dangerousDrivingFine true false = 200 := by decide

/- 原文
第五十四条　违反本条例第二十一条规定，驾驶非道路移动机械在道路上通行的，处二百元罚款；利用电动平衡车、电动滑板车等带动力装置的滑行工具在道路上行驶的，处五十元罚款。
-/

/- 违法上路工具分类罚款。非道路移动机械上路二百元，带动力装置的滑行工具上路五十元 -/
def prohibitedDeviceFine (coveredViolation mobileMachinery : Bool) : Nat :=
  if coveredViolation then (if mobileMachinery then 200 else 50) else 0

theorem prohibitedDeviceFineTest : prohibitedDeviceFine true true = 200 := by decide
example : prohibitedDeviceFine true true = 200 := by decide
example : prohibitedDeviceFine true false = 50 := by decide

/- 原文
第五十五条　违反本条例规定，有以下行为之一的，责令改正，并按以下规定处以罚款：
（一）违反第二十二条规定，机动车穿插或者使用危险报警闪光灯尾随执行紧急任务的车队或者特种车辆的，处二百元罚款；
（二）违反第二十三条第一款规定，机动车未按规定进入等候区的，处一百元罚款；
（三）违反第二十四条规定，机动车未按规定右转进入沿街单位、小区的，处一百元罚款；
（四）违反第二十五条规定，未按规定牵引故障机动车的，处一百元罚款；
（五）违反第二十七条规定，机动车未按规定在城市快速路上行驶的，处二百元罚款；
（六）违反第二十八条规定，机动车在道路上发生故障未按规定采取示警措施、未按规定报警和联系拖曳车辆，导致交通堵塞的，处二百元罚款。
-/

/- 列举行为的行政罚款。第1、5、6项为二百元，第2、3、4项为一百元 -/
def specifiedTrafficFine (item : Nat) : Nat :=
  match item with
  | 1 | 5 | 6 => 200
  | 2 | 3 | 4 => 100
  | _ => 0

theorem specifiedTrafficFineTest : specifiedTrafficFine 6 = 200 := by decide
example : specifiedTrafficFine 6 = 200 := by decide
example : specifiedTrafficFine 3 = 100 := by decide

/- 原文
第五十六条　违反本条例第二十六条第一款有关学龄前儿童乘坐小型汽车的规定的，责令改正，处一百元罚款。
违反本条例第二十六条第二款规定，将学龄前儿童单独留在汽车内或者摩托车、电动自行车上的，责令改正，处二百元罚款。
-/

/- 学龄前儿童乘车违法罚款。违反乘坐小型汽车规定处一百元，违法单独留置处二百元 -/
def preschoolPassengerFine (leavingChildAlone : Bool) : Nat :=
  if leavingChildAlone then 200 else 100

theorem preschoolPassengerFineTest : preschoolPassengerFine true = 200 := by decide
example : preschoolPassengerFine true = 200 := by decide
example : preschoolPassengerFine false = 100 := by decide

/- 原文
第六十条　因道路交通安全违法行为被公安机关交通管理部门拖移、扣留的车辆，有本市行政区域内的其他道路交通安全违法记录尚未处理完毕的，公安机关交通管理部门应当责令机动车所有人、管理人或者驾驶人接受处理。
-/

/- 尚有违法记录的处理命令。因交通违法被拖移扣留车辆且另有本市未处理完毕记录时应责令接受处理 -/
def outstandingViolationOrder (trafficTowOrDetention localOtherRecord pending : Bool) : Bool :=
  trafficTowOrDetention && localOtherRecord && pending

theorem outstandingViolationOrderTest : outstandingViolationOrder true true true = true := by decide
example : outstandingViolationOrder true true true = true := by decide
example : outstandingViolationOrder true false true = false := by decide

/- 原文
第六十三条　交通警察有下列不依法履行职责行为的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）对交通技术监控设备设施疏于管理的；
（二）违法扣留车辆号牌、行驶证的；
（三）其他违反法律、法规规定的行为。
-/

/- 责任人员处分。交警有列举违法履职行为时对直接负责的主管人员及其他直接责任人员依法处分 -/
def trafficStaffDiscipline (directlyResponsible neglect unlawfulSeizure otherViolation : Bool) : Bool :=
  directlyResponsible && (neglect || unlawfulSeizure || otherViolation)

theorem trafficStaffDisciplineTest : trafficStaffDiscipline true true false false = true := by decide
example : trafficStaffDiscipline true true false false = true := by decide
example : trafficStaffDiscipline false true false false = false := by decide

end LocalLaw.«广西壮族自治区».«南宁市».«南宁市道路交通安全条例»
