import Std

/- 《湘潭市村庄规划建设管理条例》
湘潭市人民代表大会常务委员会 · 索引公布日 2020-12-12，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9cc95e90651
-/

namespace LocalLaw.«湖南省».«湘潭市».«湘潭市村庄规划建设管理条例»

/- 原文
第二条　本市行政区域内国土空间规划城镇开发边界以外的村庄规划和建设管理活动适用于本条例。
-/

/- 地域和事项范围。本市城镇开发边界以外的村庄规划和建设管理活动适用条例。 -/
inductive Activity
  | villagePlanning | villageConstructionManagement | other

def coveredVillageActivity (inCity outsideBoundary : Bool) (activity : Activity) : Bool :=
  inCity && outsideBoundary &&
    (match activity with
     | .villagePlanning | .villageConstructionManagement => true
     | .other => false)

theorem outsideBoundaryVillagePlanningCovered :
    coveredVillageActivity true true .villagePlanning = true := by decide

example : coveredVillageActivity true false .villagePlanning = false := by decide
example : coveredVillageActivity true true .other = false := by decide

/- 原文
第三十一条　违反本条例规定，有下列情形之一的，对主要责任人和直接责任人给予处分；构成犯罪的，依法追究刑事责任：
(一)未依法组织编制村庄规划的，或者未按法定程序编制、审批、修改村庄规划，影响乡村建设审批的；
(二)未依法办理农用地转用审批，及时调整土地承包经营权，导致村庄规划难以实施，影响乡村建设审批的；
(三)对符合法定条件的申请人未在法定期限内核发乡村建设规划许可证的；
(四)未履行村庄规划实施监督职责，造成违规建设的；
(五)其他滥用职权、玩忽职守、徇私舞弊的行为。
-/

/- 逾期未核发规划许可证的处分事由。对符合法定条件的申请人未在法定期限内核发乡村建设规划许可证，属于对主要和直接责任人给予处分的事由。 -/
def permitDelayGround (eligible issuedByDeadline : Bool) : Bool :=
  eligible && !issuedByDeadline

theorem eligibleApplicantMissedDeadline : permitDelayGround true false = true := by decide

example : permitDelayGround true true = false := by decide
example : permitDelayGround false false = false := by decide

end LocalLaw.«湖南省».«湘潭市».«湘潭市村庄规划建设管理条例»
