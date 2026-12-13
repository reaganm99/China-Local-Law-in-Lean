import Std

/- 《抚顺市城市道路管理条例》
抚顺市人民代表大会常务委员会 · 索引公布日 2026-08-24，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市城市道路管理条例»

/- 原文
第二十五条　下列城市道路范围内除市政公用设施建设和养护、维修等特殊需要外，不得占用：
（一）医院、学校、幼儿园、敬老院门前及其两侧五十米范围内；
（二）公交站亭两侧、道路交叉路口周边和弯路三十米范围内及桥面；
（三）人行天桥、地下通道、消防通道和消防设施及其周边十米范围内；
（四）盲道等无障碍设施及其周边0.2米范围内；
（五）地下管线闸阀、检查井、雨水井、污水井的使用和操作范围内；
（六）其他法律、法规、规章规定不得占用的。
-/

/- 第一项门前及两侧道路范围和条首例外。对列举场所门前或其任一侧五十米以内的道路核对特殊需要例外 -/
def listedFrontageOccupancyProhibited
    (atListedSite atEntrance specialNeed : Bool) (sideDistanceMetres : Nat) : Bool :=
  atListedSite && (atEntrance || decide (sideDistanceMetres ≤ 50)) && !specialNeed

theorem occupancyProhibitedAtFiftyMetres :
    listedFrontageOccupancyProhibited true false false 50 = true := by
  decide

example : listedFrontageOccupancyProhibited true true false 100 = true := by decide
example : listedFrontageOccupancyProhibited true false false 51 = false := by decide
example : listedFrontageOccupancyProhibited true false true 50 = false := by decide

/- 原文
第二十九条　埋设在城市道路下的管线发生故障需要紧急抢修的，可以先行破路抢修，同时通知城市道路管理行政部门和公安交通管理部门，并在二十四小时内补办批准手续。
-/

/- 道路下故障管线紧急抢修的通知和补办程序。在确需紧急抢修的情形同时通知两个部门并在二十四小时内补办 -/
def emergencyRoadRepairProcedure (urgent notifiedRoad notifiedTraffic : Prop)
    (filingHours : Nat) : Prop :=
  urgent ∧ notifiedRoad ∧ notifiedTraffic ∧ filingHours ≤ 24

theorem emergencyRoadRepairFilingWithinDay {u r t : Prop} {hours : Nat}
    (h : emergencyRoadRepairProcedure u r t hours) : hours ≤ 24 :=
  h.2.2.2

example : emergencyRoadRepairProcedure True True True 24 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ¬ emergencyRoadRepairProcedure True True True 25 :=
  fun h => (by decide : ¬ 25 ≤ 24) (emergencyRoadRepairFilingWithinDay h)

example : ¬ emergencyRoadRepairProcedure True True False 1 :=
  fun h => h.2.2.1

end LocalLaw.«辽宁省».«抚顺市».«抚顺市城市道路管理条例»
