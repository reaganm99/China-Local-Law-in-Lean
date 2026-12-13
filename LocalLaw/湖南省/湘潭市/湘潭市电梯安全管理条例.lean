import Std

/- 《湘潭市电梯安全管理条例》
湘潭市人民代表大会常务委员会 · 索引公布日 2024-02-04，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018de4a922191b72
-/

namespace LocalLaw.«湖南省».«湘潭市».«湘潭市电梯安全管理条例»

/- 原文
第一条　本条例适用于本市行政区域内电梯安全管理活动。
本条例所称电梯，指国务院批准的《特种设备目录》内的乘客电梯、自动扶梯。非公共场所安装且仅供单一家庭自用的电梯除外。
-/

/- 适用范围及家庭自用例外。本市的目录内乘客电梯和自动扶梯纳入安全管理，非公共场所安装且仅供单一家庭自用的除外。 -/
def withinElevatorScope (inCity coveredEquipment nonPublic singleFamilyOnly : Bool) : Bool :=
  inCity && coveredEquipment && !(nonPublic && singleFamilyOnly)

theorem privateSingleFamilyExcluded : withinElevatorScope true true true true = false := by decide

example : withinElevatorScope true true true false = true := by decide
example : withinElevatorScope false true false false = false := by decide

end LocalLaw.«湖南省».«湘潭市».«湘潭市电梯安全管理条例»
