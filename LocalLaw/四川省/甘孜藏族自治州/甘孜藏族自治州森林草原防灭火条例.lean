import Std

/- 《甘孜藏族自治州森林草原防灭火条例》
甘孜藏族自治州人民代表大会常务委员会 · 索引公布日 2021-01-28，施行日 2021-02-01
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
-/

namespace LocalLaw.«四川省».«甘孜藏族自治州».«甘孜藏族自治州森林草原防灭火条例»

/- 原文
第四条　自治州、县（市）人民政府应当将森林草原防灭火基础设施建设等纳入国民经济和社会发展规划及年度工作计划；将森林草原火灾预防、扑救、装备和队伍建设等经费列入本级预算，安排专项经费，并根据实际需要逐年增加。
鼓励探索和建立森林草原防灭火多元化的社会投入机制。
-/

/- 规划与经费。基础设施纳入两类规划，经费纳入预算并设专项；实际需要增加时安排增加。 -/
def budgetReady (developmentPlan annualPlan budget special needIncrease increased : Bool) : Bool :=
  developmentPlan && annualPlan && budget && special && (!needIncrease || increased)

theorem noIncreaseFailsWhenNeeded (developmentPlan annualPlan budget special : Bool) :
    budgetReady developmentPlan annualPlan budget special true false = false := by
  simp [budgetReady]

example : budgetReady true true true true false false = true := by decide
example : budgetReady true false true true true true = false := by decide

/- 原文
第五条　森林草原防灭火工作涉及两个以上行政区域的，有关地方人民政府应当建立森林草原防灭火联防联灭机制，确定联防联灭区域，建立联防联灭制度，明确联防联灭职责，实行信息共享，共同做好联防联灭区域内的森林草原防灭火工作。
-/

/- 跨区域行政协作。工作涉及至少两个行政区域时，要求有关政府建立联防联灭机制并落实区域、制度、职责、信息共享和协作。 -/
def coordinationReady
    (regions : Nat) (mechanism area rules duties sharing jointWork : Bool) : Bool :=
  if 2 ≤ regions then mechanism && area && rules && duties && sharing && jointWork
  else true

theorem crossRegionWithoutSharingFails (regions : Nat) (covered : 2 ≤ regions)
    (mechanism area rules duties jointWork : Bool) :
    coordinationReady regions mechanism area rules duties false jointWork = false := by
  simp [coordinationReady, covered]

example : coordinationReady 2 true true true true true true = true := by decide
example : coordinationReady 3 true true true true false true = false := by decide

end LocalLaw.«四川省».«甘孜藏族自治州».«甘孜藏族自治州森林草原防灭火条例»
