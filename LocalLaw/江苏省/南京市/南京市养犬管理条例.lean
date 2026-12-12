import Std

/- 《南京市养犬管理条例》
南京市人民代表大会常务委员会 · 索引公布日 2007-08-20
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
-/

namespace LocalLaw.«江苏省».«南京市».«南京市养犬管理条例»

/- 原文
第五条　本市长江以南、绕城公路以内的区域为养犬重点管理区（以下简称"重点管理区"）。
其他区域和前款所列区域内的农村，为养犬一般管理区（以下简称"一般管理区"）。
一般管理区内的街道、建制镇和人口聚集的区域，经区、县人民政府确定并报市人民政府批准，按照重点管理区管理。
-/

/- 南京市养犬重点管理区划分。长江以南且绕城公路以内的非农村区域直接纳入重点管理。一般管理区内符合区域类型的地点，经区县政府确定并获市政府批准后纳入。 -/
def keyDogManagementArea (southOfYangtze insideRingRoad rural eligibleLocality
    districtDetermined cityApproved : Bool) : Bool :=
  (southOfYangtze && insideRingRoad && !rural) ||
    (eligibleLocality && districtDetermined && cityApproved)

theorem ruralEligibleAreaRequiresCityApproval (approved : Bool) :
    keyDogManagementArea true true true true true approved = approved := by
  cases approved <;> decide

example : keyDogManagementArea true true false false false false = true := by decide
example : keyDogManagementArea true true true true true false = false := by decide

/- 原文
第二十三条　不得携犬乘坐除小型出租汽车以外的公共交通工具。携犬乘坐小型出租汽车时，应当征得驾驶员同意。
-/

/- 携犬乘坐公共交通工具。公共交通中，仅小型出租汽车在驾驶员同意时可携犬乘坐。 -/
def mayTakeDogOnPublicTransport (smallTaxi driverConsents : Bool) : Bool :=
  smallTaxi && driverConsents

theorem otherPublicTransportDisallowsDogs (consent : Bool) :
    mayTakeDogOnPublicTransport false consent = false := by
  cases consent <;> decide

example : mayTakeDogOnPublicTransport true true = true := by decide
example : mayTakeDogOnPublicTransport true false = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市养犬管理条例»
