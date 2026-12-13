import Std

/- 《三亚市中小学校幼儿园规划建设条例》
三亚市人民代表大会常务委员会 · 索引公布日 2025-04-08，施行日 2025-06-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019676a837052851
-/

namespace LocalLaw.«海南省».«三亚市».«三亚市中小学校幼儿园规划建设条例»

/- 原文
第二十一条　中小学校、幼儿园周边应当有良好的交通条件，保障中小学生、学前儿童安全通行，并符合下列规定：
（一）规划建设中小学校、幼儿园，主出入口应当避开城市快速路和主干道，因场地条件限制等特殊情形无法避开的，应当充分论证，并采取安全防范措施；
（二）规划建设中小学校、幼儿园，应当在校园门口周边设置临时停车位和校车专用停车位；
（三）校园门口周边五十米区域内，因地制宜设置家长等候区域，设置隔离栏、隔离墩、减速带或者升降柱等硬质防冲撞设施，根据需要在上下学人流高峰期增加可移动防冲撞设施；
（四）校园门口两侧五十至二百米道路上，应当规范设置警示、限速、禁鸣、慢行、让行等交通标志、标线，校园门前道路应当设置人行横道；
（五）校园门前和周边道路具备建设条件的，应当按照规定设置地下通道；
（六）在公交车运营的路段，应当就近为中小学校、幼儿园设置公交站；
（七）需要开挖或者截断中小学校、幼儿园外部通行道路的，建设单位应当于开工七日前书面告知有关中小学校、幼儿园，并采取相应的安全保障措施。
-/

/- 第一至七项中的选址论证、交通配套与施工告知。校园主出入口应避开城市快速路和主干道，特殊情形无法避开须充分论证。规划建设须设置两类停车位。校园门口周边五十米内因地制宜设置家长等候区域，门口两侧五十至二百米的道路设置标志标线。另有校园门前人行横道、有条件的地下通道、公交运营路段就近设站及施工书面告知要求。 -/
def mainEntrancePlanning (avoidsExpresswayAndArterial unavoidableInSpecialCircumstances
    adequatelyAssessed : Bool) : Bool :=
  avoidsExpresswayAndArterial || (unavoidableInSpecialCircumstances && adequatelyAssessed)

def campusParkingProvided (temporary schoolBus : Bool) : Bool :=
  temporary && schoolBus

def parentWaitingAreaWithinZone (distanceInMeters : Nat) : Bool :=
  decide (distanceInMeters ≤ 50)

def roadSectionInSignageZone (distanceInMeters : Nat) : Bool :=
  decide (50 ≤ distanceInMeters ∧ distanceInMeters ≤ 200)

def campusTrafficRequirements (signsAndMarkings crosswalk underpassFeasible underpass
    busRoute nearbyBusStop : Bool) : Bool :=
  signsAndMarkings && crosswalk && (!underpassFeasible || underpass) &&
    (!busRoute || nearbyBusStop)

def campusRoadworkNotice (excavates cutsAccess written : Bool) (daysBeforeStart : Nat) : Bool :=
  !(excavates || cutsAccess) || (written && decide (7 ≤ daysBeforeStart))

theorem sevenDayWrittenNoticeSuffices :
    campusRoadworkNotice true false true 7 = true := by decide

example : campusRoadworkNotice false true true 6 = false := by decide
example : campusRoadworkNotice true false false 8 = false := by decide
example : mainEntrancePlanning false true true = true := by decide
example : mainEntrancePlanning false true false = false := by decide
example : campusParkingProvided true true = true := by decide
example : campusParkingProvided true false = false := by decide
example : parentWaitingAreaWithinZone 50 = true := by decide
example : parentWaitingAreaWithinZone 51 = false := by decide
example : roadSectionInSignageZone 50 = true ∧ roadSectionInSignageZone 200 = true := by decide
example : roadSectionInSignageZone 49 = false ∧ roadSectionInSignageZone 201 = false := by decide
example : campusTrafficRequirements true true false false true true = true := by decide
example : campusTrafficRequirements true true true false true true = false := by decide

end LocalLaw.«海南省».«三亚市».«三亚市中小学校幼儿园规划建设条例»
