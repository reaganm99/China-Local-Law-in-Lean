import Std

/- 《濮阳市停车管理服务条例》
濮阳市人民代表大会常务委员会 · 索引公布日 2025-04-22，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc76b5dd5b4b
-/

namespace LocalLaw.«河南省».«濮阳市».«濮阳市停车管理服务条例»

/- 原文
第二条　本市城区的停车设施规划与建设、停车管理与服务等活动，适用本条例。
本条例所称城区，是指本市除各县行政辖区以外实行城市化管理的区域。
公共交通、道路客货运输、危险品运输和工程运输等专用车辆的停车规划、建设、管理等活动，按照有关法律、法规执行。
本条例未作规定的，适用有关法律、法规规定。
-/

/- 城区普通停车活动的适用范围。本市城区停车设施规划与建设、停车管理与服务活动适用条例。 -/
def urbanParkingScope (inCityUrbanArea coveredOrdinaryParkingActivity : Bool) : Bool :=
  inCityUrbanArea && coveredOrdinaryParkingActivity

theorem urbanParkingScopeRequiresBoth (inCityUrbanArea coveredOrdinaryParkingActivity : Bool) :
    urbanParkingScope inCityUrbanArea coveredOrdinaryParkingActivity = true ↔ inCityUrbanArea = true ∧ coveredOrdinaryParkingActivity = true := by
  cases inCityUrbanArea <;> cases coveredOrdinaryParkingActivity <;> decide

example : urbanParkingScope true true = true := by decide
example : urbanParkingScope true false = false := by decide

/- 原文
第四条　本市停车管理服务工作坚持政府主导、统筹规划、共治共享、社会参与、高效便民的原则。
-/

/- 停车管理服务的政府主导与统筹规划原则。停车管理服务坚持政府主导和统筹规划。 -/
def parkingPlanningPrinciples (governmentLed planningCoordinated : Bool) : Bool :=
  governmentLed && planningCoordinated

theorem parkingPlanningPrinciplesRequiresBoth (governmentLed planningCoordinated : Bool) :
    parkingPlanningPrinciples governmentLed planningCoordinated = true ↔ governmentLed = true ∧ planningCoordinated = true := by
  cases governmentLed <;> cases planningCoordinated <;> decide

example : parkingPlanningPrinciples true true = true := by decide
example : parkingPlanningPrinciples true false = false := by decide

/- 原文
第十九条　下列区域和路段禁止设置道路停车泊位：
（一）市区主次干道机动车道内，以及交通流量大的市区微循环道路；
（二）消防通道、医疗救护通道、无障碍设施和大型公共建筑附近的疏散通道；
（三）设有市政道路设施及其配套设施的检查井、雨水口、阀门井等附属设施；
（四）已建成能够提供充足停车位的停车场服务半径三百米以内；
（五）道路交叉口、学校和幼儿园出入口、公共交通站点两侧五十米范围内；
（六）法律、法规规定的其他不得设置道路停车泊位的区域和路段。
-/

/- 第四项充足停车场服务半径禁设规则。充足停车场服务半径三百米以内禁止设置道路停车泊位。 -/
def prohibitedNearSufficientLot (builtAndSufficient : Bool) (distanceMetres : Nat) : Bool :=
  builtAndSufficient && decide (distanceMetres ≤ 300)

theorem parkingCapacityRadiusIncludesBoundary (builtAndSufficient : Bool) :
    prohibitedNearSufficientLot builtAndSufficient 300 = builtAndSufficient := by
  cases builtAndSufficient <;> decide

example : prohibitedNearSufficientLot true 300 = true := by decide
example : prohibitedNearSufficientLot true 301 = false := by decide

/- 原文
第二十四条　实行政府定价、政府指导价收费管理的停车设施免费停车时间不得少于一个小时。医院、景区、公共文化活动场所等配建的停车场免费停车时间不得少于两个小时。
执行任务的军车、警车、消防车、救护车、应急救援车、工程抢险车等实行免费停放。
-/

/- 政府定价、政府指导价的一般免费时长及所列配建停车场的免费时长。普通定价分支免费至少六十分钟，所列配建场免费至少一百二十分钟。 -/
def freeParkingMinimumMet (listedAffiliatedLot : Bool) (freeMinutes : Nat) : Bool :=
  decide ((if listedAffiliatedLot then 120 else 60) ≤ freeMinutes)

theorem affiliatedFreeParkingAtBoundary :
    freeParkingMinimumMet true 120 = true := by decide

example : freeParkingMinimumMet true 119 = false := by decide
example : freeParkingMinimumMet false 60 = true := by decide

/- 原文
第二十五条　机动车停放供需矛盾突出的住宅区，其周边道路具备夜间、法定节假日等时段性停车条件的，公安机关可以设置路内免费临时停车路段，并在显著位置公示停放时段、停放范围、违法停放处理等内容。
因紧急情况或者举办大型活动，公安机关应当制定道路机动车临时停放保障方案，可以根据停车需求状况在非繁忙路段设置适当的免费临时停车区。
公安机关可以根据道路交通状况，在大中型商超、农贸市场、旅游景点、车站、学校、幼儿园、医院等人员集中区域的周边道路设置临时停靠区，并明示临时停靠时间。
-/

/- 首款住宅区周边道路免费临时停车授权的事实条件。住宅区停车供需矛盾突出，且周边道路具备时段停车条件的，公安机关可以设置路内免费临时停车路段。 -/
def residentialTemporaryParkingConditions (markedResidentialParkingShortage roadSupportsTimedParking : Bool) : Bool :=
  markedResidentialParkingShortage && roadSupportsTimedParking

theorem residentialTemporaryParkingConditionsRequiresBoth (markedResidentialParkingShortage roadSupportsTimedParking : Bool) :
    residentialTemporaryParkingConditions markedResidentialParkingShortage roadSupportsTimedParking = true ↔ markedResidentialParkingShortage = true ∧ roadSupportsTimedParking = true := by
  cases markedResidentialParkingShortage <;> cases roadSupportsTimedParking <;> decide

example : residentialTemporaryParkingConditions true true = true := by decide
example : residentialTemporaryParkingConditions true false = false := by decide

/- 原文
第三十七条　违反本条例第二十一条规定未向公安机关备案的、第二十八条第四项规定未接入全市智慧停车管理服务系统的，由公安机关责令限期改正；逾期不改正的，处五千元罚款。
-/

/- 两项所列违法行为逾期不改正的罚款。未按规定备案或未接入系统，经责令限期改正后逾期不改正，处五千元罚款。 -/
def parkingFine (filingMissing systemConnectionMissing uncorrectedAfterDeadline : Bool) : Nat :=
  if (filingMissing || systemConnectionMissing) && uncorrectedAfterDeadline then 5000 else 0

theorem parkingFineRequiresListedViolationAndOverdue (filingMissing systemConnectionMissing uncorrectedAfterDeadline : Bool) :
    parkingFine filingMissing systemConnectionMissing uncorrectedAfterDeadline = 5000 ↔
      (filingMissing = true ∨ systemConnectionMissing = true) ∧ uncorrectedAfterDeadline = true := by
  cases filingMissing <;> cases systemConnectionMissing <;> cases uncorrectedAfterDeadline <;> decide

example : parkingFine false true true = 5000 := by decide
example : parkingFine true false false = 0 := by decide

end LocalLaw.«河南省».«濮阳市».«濮阳市停车管理服务条例»
