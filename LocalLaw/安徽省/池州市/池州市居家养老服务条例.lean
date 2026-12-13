import Std

/- 《池州市居家养老服务条例》
池州市人民代表大会常务委员会 · 索引公布日 2026-04-10，施行日 2026-06-01
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
-/

namespace LocalLaw.«安徽省».«池州市».«池州市居家养老服务条例»

/- 原文
第十一条　居家养老服务设施应当符合国家、省和市规定的建设标准、技术规范，满足无障碍环境、消防安全、生态环境、卫生防疫等要求。
居家养老服务设施应当设置在地上建筑物低层，二层以上的应当设置无障碍电梯或者无障碍坡道。
-/

/- 设施建设标准和楼层无障碍要求。居家养老服务设施须符合国家、省、市建设标准和技术规范并设在地上建筑物低层。设于二层及以上的须有无障碍电梯或无障碍坡道。 -/
def facilityPlacementCompliant (national provincial municipal aboveGroundLowFloor : Bool)
    (floor : Nat) (accessibleLift accessibleRamp : Bool) : Bool :=
  national && provincial && municipal && aboveGroundLowFloor &&
    (decide (floor < 2) || accessibleLift || accessibleRamp)

theorem facilityPlacement_requiresAccessibleAccess (floor : Nat) (h : 2 ≤ floor) :
    facilityPlacementCompliant true true true true floor false false = false := by
  have hn : ¬ floor < 2 := Nat.not_lt_of_ge h
  simp [facilityPlacementCompliant, hn]

example : facilityPlacementCompliant true true true true 2 false true = true := by decide
example : facilityPlacementCompliant true true true true 2 false false = false := by decide

end LocalLaw.«安徽省».«池州市».«池州市居家养老服务条例»
