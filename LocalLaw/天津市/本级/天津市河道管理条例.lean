import Std

/- 《天津市河道管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2018-12-14，施行日 2018-12-14
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
-/

namespace LocalLaw.«天津市».«本级».«天津市河道管理条例»

/- 原文
第十六条　河道入海口的划定，纵向由挡潮闸起，无挡潮闸的由河道入海口的海岸线起，向海侧延伸至拦门沙的外缘；横向由河道入海口的中心线起，向两侧各延伸一千五百米至四千米。
-/

/- 入海口横向边界法定区间。横向自中心线向两侧各延伸一千五百至四千米，纵向起点按是否有挡潮闸确定 -/
def riverMouthSideDistanceValid (meters : Nat) : Bool :=
  decide (1500 ≤ meters ∧ meters ≤ 4000)

def riverMouthOriginCorrect (hasTidalGate startsAtGate startsAtCoastline : Bool) : Bool :=
  if hasTidalGate then startsAtGate else startsAtCoastline

theorem riverMouthWidthBounds :
    riverMouthSideDistanceValid 1500 = true ∧ riverMouthSideDistanceValid 4000 = true ∧
    riverMouthSideDistanceValid 4001 = false := by decide

example : riverMouthOriginCorrect false false true = true := by decide
example : riverMouthSideDistanceValid 1499 = false := by decide

end LocalLaw.«天津市».«本级».«天津市河道管理条例»
