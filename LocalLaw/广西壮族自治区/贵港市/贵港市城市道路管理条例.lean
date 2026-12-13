import Std

/- 《贵港市城市道路管理条例》
贵港市人民代表大会常务委员会 · 索引公布日 2019-12-05，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
-/

namespace LocalLaw.«广西壮族自治区».«贵港市».«贵港市城市道路管理条例»

/- 原文
第三条　本条例所称城市道路，包括城市规划区内的车行道、人行道、公共广场、公共停车场、跨河桥、立体交叉桥、人行天桥、高架路、隧道、涵洞、地下通道等及其附属设施。
城市道路的附属设施包括道路照明、路名牌、人行道护栏、车行道隔离栏、安全岛等。
道路规划红线或者现状道路边线与建（构）筑物之间允许社会机动车辆和行人通行的地方，以及移交城市道路行政主管部门管理的产业园区道路、非政府投资并承担公共交通功能的道路，纳入城市道路范围进行管理。
-/

/- 补充纳入管理的范围。公共通行的道路边缘间隙、移交管理的园区道路、承担公共交通功能的非政府投资道路，分别纳入管理。 -/
def additionalUrbanRoad (edgeGap publicPassage parkRoad transferred privatelyFunded publicTransit : Bool) : Bool :=
  (edgeGap && publicPassage) || (parkRoad && transferred) || (privatelyFunded && publicTransit)

theorem additionalUrbanRoadPositive : additionalUrbanRoad false false false false true true = true := by decide

example : additionalUrbanRoad false false false false true true = true := by decide
example : additionalUrbanRoad false false false false true false = false := by decide

/- 原文
第二十七条　不得占用城市道路的下列范围：
（一）公交站台及两侧三十米以内；
（二）医院、中小学校、幼儿园、敬老院门前两侧各五十米以内；
（三）盲道、消防通道；
（四）人行天桥、人行地下通道及其出入口；
（五）地下管线闸阀、检查井、雨水井、收水井的使用和操作范围；
（六）其他严重影响交通安全的地段。
因市政工程、园林绿化、供水、排水、燃气、供电、通信、交通等城市基础设施的建设、养护、维修，确实需要临时占用前款规定的城市道路范围的，应当经有关部门许可，并严格控制占用面积和时间。
-/

/- 占用禁限及基础设施例外。站台及两侧三十米以内、有关机构门前两侧各五十米以内与其他列举范围不得占用；确需临时占用的基础设施作业须经许可并严控面积、时间。 -/
def roadOccupationRestricted (atOrNearStop atListedEntrance : Bool)
    (stopDistance entranceDistance : Nat) (otherListedArea : Bool) : Bool :=
  (atOrNearStop && decide (stopDistance ≤ 30)) ||
    (atListedEntrance && decide (entranceDistance ≤ 50)) || otherListedArea

def roadOccupationException
    (infrastructure necessary temporary permitted areaLimited timeLimited : Bool) : Bool :=
  infrastructure && necessary && temporary && permitted && areaLimited && timeLimited

theorem busStopThirtyMetresRestricted :
    roadOccupationRestricted true false 30 0 false = true := by decide

example : roadOccupationRestricted true false 31 0 false = false := by decide
example : roadOccupationRestricted false true 0 50 false = true := by decide
example : roadOccupationException true true true true true true = true := by decide
example : roadOccupationException true true true true true false = false := by decide

end LocalLaw.«广西壮族自治区».«贵港市».«贵港市城市道路管理条例»
