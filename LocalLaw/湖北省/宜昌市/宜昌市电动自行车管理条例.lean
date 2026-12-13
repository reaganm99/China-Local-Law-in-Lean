import Std

/- 《宜昌市电动自行车管理条例》
宜昌市人民代表大会常务委员会 · 索引公布日 2018-12-04，施行日 2019-05-01
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb0818016812f239660173
-/

namespace LocalLaw.«湖北省».«宜昌市».«宜昌市电动自行车管理条例»

/- 原文
第二十六条　违反本条例第十一条第一款第二项规定，限制退出期满后上道路行驶的，公安机关交通管理部门可以对驾驶人处五百元罚款；驾驶人拒绝接受罚款处罚的，可以扣留其电动自行车，驾驶人接受处理后，应当立即发还电动自行车。
-/

/- 退出期满后上道路行驶。违反第十一条第一款第二项的，交管部门可处五百元罚款，拒绝接受罚款处罚时可以扣车 -/
def mayDetain (unlawfulRoadUse refusesFine : Bool) : Bool :=
  unlawfulRoadUse && refusesFine

theorem detention_requires_refusal (roadUse refusal : Bool)
    (h : mayDetain roadUse refusal = true) : refusal = true := by
  cases roadUse <;> cases refusal <;> simp_all [mayDetain]

example : mayDetain true true = true := by decide
example : mayDetain true false = false := by decide
example : mayDetain false true = false := by decide

/- 原文
第二十八条　违反本条例第二十三条第二款规定，停放电动自行车占用盲道或者妨碍其他车辆、行人通行或者影响市容环境的，城市管理部门可以处二十元罚款；占用或者堵塞楼道、疏散通道、安全出口、公共走道、消防车通道停放电动自行车的，由应急管理部门依照《中华人民共和国消防法》等有关法律法规规定处理。
-/

/- 违反第二十三条第二款的停放行为。占用盲道、妨碍通行或影响市容环境的，城管部门可以处二十元罚款 -/
def mayFineTwenty (violatesParkingRule blocksTactilePath obstructsTraffic affectsCityscape : Bool) : Bool :=
  violatesParkingRule && (blocksTactilePath || obstructsTraffic || affectsCityscape)

theorem environmental_impact_suffices (blocks obstructs : Bool) :
    mayFineTwenty true blocks obstructs true = true := by
  simp [mayFineTwenty]

example : mayFineTwenty true false true false = true := by decide
example : mayFineTwenty true false false false = false := by decide
example : mayFineTwenty false true false false = false := by decide

end LocalLaw.«湖北省».«宜昌市».«宜昌市电动自行车管理条例»
