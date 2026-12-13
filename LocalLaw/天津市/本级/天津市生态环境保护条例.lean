import Std

/- 《天津市生态环境保护条例》
天津市人民代表大会 · 索引公布日 2019-01-18，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
-/

namespace LocalLaw.«天津市».«本级».«天津市生态环境保护条例»

/- 原文
第六十九条　本市建立、健全与北京市、河北省及周边地区的跨区域、跨流域横向生态保护补偿机制，共同推进区域协调发展。
-/

/- 跨区域跨流域的横向生态补偿。天津同京冀及周边建立健全横向生态保护补偿机制 -/
def regionalEcologicalCompensation (coveredRegionalPartner crossRegionalOrBasinArrangement horizontalEcologicalCompensation : Bool) : Bool :=
  coveredRegionalPartner && crossRegionalOrBasinArrangement && horizontalEcologicalCompensation

theorem regionalEcologicalCompensationBoundary :
    regionalEcologicalCompensation true true true = true ∧ regionalEcologicalCompensation true true false = false := by decide

example : regionalEcologicalCompensation true true true = true := by decide
example : regionalEcologicalCompensation true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市生态环境保护条例»
