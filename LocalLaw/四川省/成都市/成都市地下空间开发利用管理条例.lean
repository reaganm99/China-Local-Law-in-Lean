import Std

/- 《成都市地下空间开发利用管理条例》
成都市人民代表大会常务委员会 · 索引公布日 2022-04-06，施行日 2022-06-01
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34
-/

namespace LocalLaw.«四川省».«成都市».«成都市地下空间开发利用管理条例»

/- 原文
第十五条　涉及地下空间的市政公用设施、防灾设施、轨道交通、人民防空等各类专项规划，应当与地下空间开发利用专项规划相互衔接。
-/

/- 设施专项规划和地下空间规划衔接。涉及地下空间的市政防灾轨道交通人防等专项规划与地下空间开发利用专项规划相互衔接 -/
def undergroundPlansAlignment (undergroundSpaceRelated listedSectorPlan coordinatesWithUndergroundDevelopmentPlan : Bool) : Bool :=
  undergroundSpaceRelated && listedSectorPlan && coordinatesWithUndergroundDevelopmentPlan

theorem undergroundPlansAlignmentBoundary :
    undergroundPlansAlignment true true true = true ∧ undergroundPlansAlignment true true false = false := by decide

example : undergroundPlansAlignment true true true = true := by decide
example : undergroundPlansAlignment true true false = false := by decide

end LocalLaw.«四川省».«成都市».«成都市地下空间开发利用管理条例»
