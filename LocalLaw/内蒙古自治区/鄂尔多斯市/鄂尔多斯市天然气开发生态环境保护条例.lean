import Std

/- 《鄂尔多斯市天然气开发生态环境保护条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a057246051480b
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市天然气开发生态环境保护条例»

/- 原文
第十一条　天然气井测试放喷、井场选点应当综合考虑气候、风向、安全、噪声影响等因素，远离住户。
-/

/- 测试放喷和井场选点的环境考量。记录条文明确列举的四项考量和远离住户要求。 -/
def passesListedSitingChecks (climate wind safety noise awayFromHouseholds : Bool) : Bool :=
  climate && wind && safety && noise && awayFromHouseholds

theorem fails_when_not_away_from_households (climate wind safety noise : Bool) :
    passesListedSitingChecks climate wind safety noise false = false := by
  simp [passesListedSitingChecks]

example : passesListedSitingChecks true true true true true = true := by decide
example : passesListedSitingChecks true false true true true = false := by decide

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市天然气开发生态环境保护条例»
