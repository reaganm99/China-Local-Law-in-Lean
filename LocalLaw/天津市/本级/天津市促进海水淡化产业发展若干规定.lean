import Std

/- 《天津市促进海水淡化产业发展若干规定》
天津市人民代表大会常务委员会 · 索引公布日 2022-01-07，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e6c008bee6910
-/

namespace LocalLaw.«天津市».«天津市促进海水淡化产业发展若干规定»

/- 原文
第十三条　本市推动海水淡化水生产企业为工业企业点对点供水。
市和相关区人民政府应当在沿海区域规划建设海水淡化工程，推动工业园区规模化应用海水淡化水。
鼓励沿海区域新建、改建、扩建高耗水建设项目优先使用海水淡化水。
-/

/- 第三款沿海高耗水项目用水鼓励。沿海区域新建、改建或者扩建的高耗水建设项目受到优先使用海水淡化水的鼓励。 -/
def priorityUseEncouraged (coastal waterIntensive newBuild reconstruction expansion : Prop) : Prop :=
  coastal ∧ waterIntensive ∧ (newBuild ∨ reconstruction ∨ expansion)

theorem coastalWaterIntensiveExpansionCovered {coastal waterIntensive newBuild reconstruction expansion : Prop}
    (atCoast : coastal) (highDemand : waterIntensive) (isExpansion : expansion) :
    priorityUseEncouraged coastal waterIntensive newBuild reconstruction expansion :=
  ⟨atCoast, highDemand, Or.inr (Or.inr isExpansion)⟩

example : priorityUseEncouraged True True False True False :=
  ⟨trivial, trivial, Or.inr (Or.inl trivial)⟩

example : ¬ priorityUseEncouraged True False True False False := by
  intro covered
  exact covered.2.1

end LocalLaw.«天津市».«天津市促进海水淡化产业发展若干规定»
