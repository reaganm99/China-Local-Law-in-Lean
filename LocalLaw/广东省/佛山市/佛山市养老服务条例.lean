import Std

/- 《佛山市养老服务条例》
佛山市人民代表大会常务委员会 · 索引公布日 2025-04-07，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
-/

namespace LocalLaw.«广东省».«佛山市».«佛山市养老服务条例»

/- 原文
第十五条　养老服务设施可以与社区其他公共服务设施统筹规划，应当设置在通行便利、通风采光良好、相对独立且便于老年人使用的位置；应当远离污染源、噪声源、危险品生产储运等设施，且符合适老化和无障碍环境要求。
养老服务设施应当优先设置在建筑物低层，不得设置在地下室、半地下室；设置在二层以上的，应当配置无障碍电梯，且至少一台能容纳担架。
-/

/- 养老服务设施设置楼层与电梯。禁止设于地下室或半地下室，二层以上应配置无障碍电梯且至少一台可容纳担架 -/
def floorElevatorCompliant (basement semiBasement : Bool) (floor : Nat)
    (accessibleLift stretcherLift : Bool) : Bool :=
  !basement && !semiBasement && (decide (floor < 2) || (accessibleLift && stretcherLift))

theorem secondFloorNeedsStretcher (accessibleLift : Bool) :
    floorElevatorCompliant false false 2 accessibleLift false = false := by
  simp [floorElevatorCompliant]

example : floorElevatorCompliant false false 2 true true = true := by decide
example : floorElevatorCompliant true false 1 true true = false := by decide

/- 原文
第三十八条　政府投资兴办的养老机构应当坚持公益属性，优先保障经济困难的孤寡、失能或者部分失能、高龄、计划生育特殊家庭老年人，以及特困老年人、低保家庭老年人、低收入老年人、老年优抚对象等特殊群体老年人的需求，剩余床位可以向社会开放。
-/

/- 政府投资养老机构开放床位。公益机构优先保障法定特殊群体需求，剩余床位可以向社会开放 -/
def canOpenBeds (publicInvestment priorityNeedsMet : Bool) (total reserved : Nat) : Bool :=
  publicInvestment && priorityNeedsMet && decide (reserved < total)

theorem noBedsAfterPriority (publicInvestment priorityNeedsMet : Bool) (total : Nat) :
    canOpenBeds publicInvestment priorityNeedsMet total total = false := by
  simp [canOpenBeds]

example : canOpenBeds true true 50 49 = true := by decide
example : canOpenBeds true false 50 49 = false := by decide

/- 原文
第四十二条　市、区人民政府在编制和完善区域卫生规划、养老服务设施规划时，应当统筹考虑养老服务设施与医疗卫生设施的布局，将两者同址或者邻近设置。
-/

/- 市、区政府相关规划中的设施布局。统筹设施布局并采用同址或邻近配置 -/
def planningLayoutCompliant (coordinated colocated nearby : Bool) : Bool :=
  coordinated && (colocated || nearby)

theorem nearbySuffices (colocated : Bool) :
    planningLayoutCompliant true colocated true = true := by
  simp [planningLayoutCompliant]

example : planningLayoutCompliant true true false = true := by decide
example : planningLayoutCompliant true false false = false := by decide

end LocalLaw.«广东省».«佛山市».«佛山市养老服务条例»
