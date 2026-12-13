import Std

/- 《岳阳市居家养老服务条例》
岳阳市人民代表大会常务委员会 · 索引公布日 2024-01-31，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de49f3bed10d5
-/

namespace LocalLaw.«湖南省».«岳阳市».«岳阳市居家养老服务条例»

/- 原文
第十二条　居家养老服务设施应当设置在建筑低层，满足消防安全、紧急救援、卫生防疫、通风采光等要求，并按照国家标准配备无障碍设施。养老服务功能区不得设置在地下室、半地下室，二层以上的应当设置电梯、升降设备等便利辅助设施。
-/

/- 养老服务功能区楼层及便利辅助设施。养老服务功能区不得设于地下室或半地下室。二层以上须设置电梯、升降设备等便利辅助设施。 -/
def meetsFunctionAreaFloorRules (basement semiBasement : Bool) (floor : Nat)
    (hasAssistiveEquipment : Bool) : Bool :=
  !basement && !semiBasement && (decide (floor < 2) || hasAssistiveEquipment)

theorem upperFloorRequiresAssistiveEquipment (floor : Nat) (upper : 2 ≤ floor) :
    meetsFunctionAreaFloorRules false false floor false = false := by
  have notBelow : ¬ floor < 2 := Nat.not_lt.mpr upper
  simp [meetsFunctionAreaFloorRules, notBelow]

example : meetsFunctionAreaFloorRules false false 2 true = true := by decide
example : meetsFunctionAreaFloorRules false true 1 true = false := by decide

end LocalLaw.«湖南省».«岳阳市».«岳阳市居家养老服务条例»
