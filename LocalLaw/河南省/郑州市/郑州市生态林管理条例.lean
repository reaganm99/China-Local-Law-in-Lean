import Std

/- 《郑州市生态林管理条例》
郑州市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市生态林管理条例»

/- 原文
第二十条　生态林林木的所有权和林地使用权可以依法转让、出租、抵押、作价入股或者作为合资、合作经营林木的出资、合作条件；但不得将林地改变为非林地。
-/

/- 生态林权利交易及用途限制。可依法转让出租抵押入股合作，不得变林地为非林地 -/
def ecologicalForestRightsTransactions (treeOwnership forestLandUseRight lawfulTransaction convertsToNonForestLand : Bool) : Bool :=
  (treeOwnership || forestLandUseRight) && lawfulTransaction && !convertsToNonForestLand

theorem ecologicalForestRightsTransactionsBoundary :
    ecologicalForestRightsTransactions true true true false = true ∧ ecologicalForestRightsTransactions true true true true = false := by decide

example : ecologicalForestRightsTransactions true true true false = true := by decide
example : ecologicalForestRightsTransactions true true true true = false := by decide

end LocalLaw.«河南省».«郑州市».«郑州市生态林管理条例»
