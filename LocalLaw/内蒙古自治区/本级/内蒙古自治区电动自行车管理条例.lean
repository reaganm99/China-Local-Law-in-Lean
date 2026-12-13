import Std

/- 《内蒙古自治区电动自行车管理条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2025-05-29，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区电动自行车管理条例»

/- 原文
第二十二条　驾驶电动自行车上道路行驶，应当在车辆指定位置悬挂号牌，保持号牌清晰、完整，不得故意遮挡、污损。
-/

/- 道路行驶号牌查验。道路行驶时，号牌须挂在指定位置，保持清晰完整，不得故意遮挡或污损。 -/
def roadPlateCompliant (onRoad designated clear intact intentionallyObscured : Bool) : Bool :=
  !onRoad || (designated && clear && intact && !intentionallyObscured)

theorem intentional_plate_obstruction_fails (designated clear intact : Bool) :
    roadPlateCompliant true designated clear intact true = false := by
  cases designated <;> cases clear <;> cases intact <;> decide

example : roadPlateCompliant true true true true false = true := by decide
example : roadPlateCompliant true true false true false = false := by decide

/- 原文
第三十四条　禁止在以下区域停放电动自行车、放置电池，或者为电动自行车以及电池充电：
（一）建筑物门厅、共用走道、楼梯间、楼道等共用部位；
（二）疏散通道、安全出口、消防车通道及其两侧影响通行的区域；
（三）人员密集场所的室内区域；
（四）未落实防火分隔、监护等防范措施的地下车库和地下室、半地下室；
（五）居住建筑的室内区域，但按照有关标准设置的电动自行车集中停放、充换电场所除外。
-/

/- 居住建筑室内区域管理。居住建筑室内一般禁止条文所列三类行为，依标准设置的集中停放、充换电场所依第五项除外。 -/
def listedZoneProhibits
    (commonArea accessObstruction crowdedIndoor unprotectedBasement residentialIndoor
      standardFacility : Bool) : Bool :=
  commonArea || accessObstruction || crowdedIndoor || unprotectedBasement ||
    (residentialIndoor && !standardFacility)

theorem other_listed_zones_still_prohibit
    (obstruction crowded basement residential : Bool) :
    listedZoneProhibits true obstruction crowded basement residential true = true := by
  rfl

example : listedZoneProhibits false false false false true false = true := by decide
example : listedZoneProhibits false false false false true true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区电动自行车管理条例»
