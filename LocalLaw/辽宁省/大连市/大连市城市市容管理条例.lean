import Std

/- 《大连市城市市容管理条例》
大连市人民代表大会常务委员会 · 索引公布日 2020-04-08，施行日 2020-04-08
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市城市市容管理条例»

/- 原文
第二十条　在建筑物、构筑物上设置建筑名称、单位名称以及其他文字、图案，应当贴附于建筑主体且不得超出其顶端，色彩、风格应当与建筑主体相协调。
-/

/- 建筑物和构筑物上文字、图案设置条件。设置物须贴附主体、未超顶，且色彩和风格分别与主体协调 -/
def buildingSignConforms (attached withinTop matchingColor matchingStyle : Bool) : Bool :=
  attached && withinTop && matchingColor && matchingStyle

theorem signStyleOrColorMismatchFails (attached withinTop color style : Bool)
    (mismatch : color = false ∨ style = false) :
    buildingSignConforms attached withinTop color style = false := by
  rcases mismatch with h | h <;> simp [buildingSignConforms, h]

example : buildingSignConforms true true true true = true := by decide
example : buildingSignConforms true true false true = false := by decide

/- 原文
第四十三条　机动车停车场应当保持整洁；停车泊位施划应当清晰并符合有关标准；城市区域内的机动车应当在停车场或者准许停放车辆的地点依次有序停放。
-/

/- 城市区域机动车停放。以停车场或准许停放地点为有效地点，并要求车辆依次有序停放 -/
def urbanParkingConforms (inParkingLot permittedLocation inOrder : Bool) : Bool :=
  (inParkingLot || permittedLocation) && inOrder

theorem permittedParkingStillRequiresOrder (order : Bool) :
    urbanParkingConforms false true order = order := by
  rfl

example : urbanParkingConforms false true true = true := by decide
example : urbanParkingConforms false true false = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市城市市容管理条例»
