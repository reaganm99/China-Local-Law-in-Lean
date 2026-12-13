import Std

/- 《哈尔滨市城市道路机动车停车泊位管理规定》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2022-12-27，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858515202d123b
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市城市道路机动车停车泊位管理规定»

/- 原文
第六条　下列区域禁止施划道路停车泊位：
（一）快速路和主干路的主道；
（二）双向通行的宽度小于八米、单向通行的宽度小于六米的机动车车行道；
（三）不能保证预留三米以上通道的人行道；
（四）消防通道、盲道、无障碍坡道；
（五）燃气、电缆等地下管线工作井周边一点五米以内的区域；
（六）法律、法规和行业标准规定禁止施划的其他区域。
-/

/- 机动车车行道与人行道的宽度限制。双向车行道不足八米、单向车行道不足六米、人行道不能保留至少三米时禁止施划。宽度按厘米计。 -/
inductive WidthContext where
  | twoWayCarriageway | oneWayCarriageway | sidewalkClearance

def widthLimit : WidthContext → Nat
  | .twoWayCarriageway => 800
  | .oneWayCarriageway => 600
  | .sidewalkClearance => 300

def widthProhibitsMarking (context : WidthContext) (widthCm : Nat) : Prop :=
  widthCm < widthLimit context

theorem narrowSegmentProhibitsMarking (context : WidthContext) (widthCm : Nat)
    (hWidth : widthCm < 300) : widthProhibitsMarking context widthCm := by
  have hLimit : 300 ≤ widthLimit context := by
    cases context <;> decide
  exact Nat.lt_of_lt_of_le hWidth hLimit

example : widthProhibitsMarking .twoWayCarriageway 799 := by
  unfold widthProhibitsMarking widthLimit
  decide

example : ¬ widthProhibitsMarking .sidewalkClearance 300 := by
  unfold widthProhibitsMarking widthLimit
  decide

/- 原文
第十条　居民区周边道路在不影响通行的条件下应当施划二十四小时免费停车泊位。
对于不能施划二十四小时免费停车泊位的居民区周边道路，具备夜间、节假日等时段性停车条件的，市公安机关交通管理部门可以设置限时段道路停车泊位。
大型商场、购物中心、商品批发市场等商业区和大型医疗机构、旅游景区、客流物流集散地等周边主要路段可以施划收费道路停车泊位。
-/

/- 居民区周边道路的停车泊位。不影响通行时应施划全天免费泊位。不能施划全天免费泊位但具备时段停车条件时，交管部门可以设置限时段泊位。 -/
def mustMarkAllDayFree (nearResidential passageUnaffected : Bool) : Bool :=
  nearResidential && passageUnaffected

def maySetTimedResidential (nearResidential allDayFeasible timedConditions : Bool) : Bool :=
  nearResidential && !allDayFeasible && timedConditions

theorem residentialParkingBranches (nearResidential passageUnaffected allDayFeasible
    timedConditions : Bool) (hResidential : nearResidential = true) :
    (passageUnaffected = true → mustMarkAllDayFree nearResidential passageUnaffected = true) ∧
    (allDayFeasible = false → timedConditions = true →
      maySetTimedResidential nearResidential allDayFeasible timedConditions = true) := by
  constructor
  · intro hPassage
    simp [mustMarkAllDayFree, hResidential, hPassage]
  · intro hAllDay hTimed
    simp [maySetTimedResidential, hResidential, hAllDay, hTimed]

example : mustMarkAllDayFree true true = true := by decide
example : mustMarkAllDayFree true false = false := by decide
example : maySetTimedResidential true false true = true := by decide
example : maySetTimedResidential true true true = false := by decide

/- 原文
第十八条　道路停车泊位有下列情形之一需要暂停使用的，市公安机关交通管理部门可以决定暂停使用：
（一）冬季道路清雪；
（二）紧急疏导交通；
（三）经批准的大型群众性活动；
（四）其他依法需要暂停使用的情形。
除突发情况外需要暂停使用道路停车泊位的，市公安机关交通管理部门应当提前予以公告。
-/

/- 交管部门暂停道路停车泊位使用及公告。冬季清雪、紧急疏导交通、经批准的大型群众性活动或其他法定事由下，确需暂停时可以暂停。需要暂停且非突发时应提前公告。 -/
def maySuspendRoadBays (needed snow emergencyTraffic approvedLargeEvent otherLegalGround : Bool) :
    Bool :=
  needed && (snow || emergencyTraffic || approvedLargeEvent || otherLegalGround)

def mustAnnounceSuspensionInAdvance (needed sudden : Bool) : Bool :=
  needed && !sudden

theorem approvedEventSuspensionAndNotice (needed snow emergencyTraffic approvedLargeEvent
    otherLegalGround sudden : Bool) (hNeed : needed = true)
    (hEvent : approvedLargeEvent = true) (hSudden : sudden = false) :
    maySuspendRoadBays needed snow emergencyTraffic approvedLargeEvent otherLegalGround = true ∧
    mustAnnounceSuspensionInAdvance needed sudden = true := by
  simp [maySuspendRoadBays, mustAnnounceSuspensionInAdvance, hNeed, hEvent, hSudden]

example : maySuspendRoadBays true false false true false = true := by decide
example : maySuspendRoadBays true false false false false = false := by decide
example : mustAnnounceSuspensionInAdvance true false = true := by decide
example : mustAnnounceSuspensionInAdvance true true = false := by decide

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市城市道路机动车停车泊位管理规定»


/- 《哈尔滨市城市道路机动车停车泊位管理规定》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2022-12-27，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858515202d123b
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市城市道路机动车停车泊位管理规定».Extra16

/- 原文
第十六条　道路停车泊位禁止停放装载易燃、易爆、有毒、有害等危险物品的机动车。
-/

/- 路内机动车泊位禁停范围。道路停车泊位禁止停放装载所列危险物品的机动车 -/
def hazardousCargoRoadParkingBan (roadParkingSpace motorVehicle loadedWithListedDangerousGoods : Bool) : Bool :=
  roadParkingSpace && motorVehicle && loadedWithListedDangerousGoods

theorem hazardousCargoRoadParkingBanBoundary :
    hazardousCargoRoadParkingBan true true true = true ∧ hazardousCargoRoadParkingBan true true false = false := by decide

example : hazardousCargoRoadParkingBan true true true = true := by decide
example : hazardousCargoRoadParkingBan true true false = false := by decide

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市城市道路机动车停车泊位管理规定».Extra16
