import Std

/-
《新余市颐养之家条例》
制定机关：新余市人民代表大会常务委员会
版本：2021年5月7日通过，2021年6月2日江西省人大常委会批准，2021年6月15日公布，2021年7月1日施行
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f52be348c3fa7
-/

namespace LocalLaw.«江西省».«新余市».«颐养之家»

/- 原文 · 第十二条 · 第二句（节录）
第十二条（节录）
没有配置电梯的，所在楼层不能高于二层。
-/

/- 输入是设施所在的楼层编号。这里只核对未配置电梯时的楼层上限，
条文第一句的出入、活动、通风、采光和消防安全条件仍需另行审查。 -/
def MeetsFloorRequirement (hasElevator : Bool) (floor : Int) : Prop :=
  hasElevator = false → floor ≤ 2

theorem without_elevator_meets_floor_requirement (floor : Int) :
    MeetsFloorRequirement false floor ↔ floor ≤ 2 := by
  simp [MeetsFloorRequirement]

example : MeetsFloorRequirement false 2 := by
  rw [without_elevator_meets_floor_requirement]
  decide
example : ¬ MeetsFloorRequirement false 3 := by
  rw [without_elevator_meets_floor_requirement]
  decide
example : MeetsFloorRequirement true 3 := by simp [MeetsFloorRequirement]

end LocalLaw.«江西省».«新余市».«颐养之家»
