import Std

/- 《天津市地下空间规划管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2018-12-14，施行日 2018-12-14
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
-/

namespace LocalLaw.«天津市».«本级».«天津市地下空间规划管理条例»

/- 原文
第五十一条　地下空间的范围通过三维空间坐标确定。
-/

/- 地下空间法定坐标维度。地下空间范围由三维坐标确定，需提供三个维度 -/
def threeDimensionalUndergroundScope (undergroundBounds horizontalCoordinateX horizontalCoordinateY verticalCoordinate : Bool) : Bool :=
  undergroundBounds && horizontalCoordinateX && horizontalCoordinateY && verticalCoordinate

theorem threeDimensionalUndergroundScopeBoundary :
    threeDimensionalUndergroundScope true true true true = true ∧ threeDimensionalUndergroundScope true true true false = false := by decide

example : threeDimensionalUndergroundScope true true true true = true := by decide
example : threeDimensionalUndergroundScope true true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市地下空间规划管理条例»
