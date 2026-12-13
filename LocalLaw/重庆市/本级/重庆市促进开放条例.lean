import Std

/- 《重庆市促进开放条例》
重庆市人民代表大会常务委员会 · 索引公布日 2008-11-27，施行日 2009-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
-/

namespace LocalLaw.«重庆市».«本级».«重庆市促进开放条例»

/- 原文
第十八条　建设全国性和区域性的商品市场和要素市场，构建功能齐备、布局合理、统一开放、竞争有序的现代市场体系。
-/

/- 市场体系建设。建设全国性与区域性商品及要素市场，实现功能、布局、统一开放和有序竞争要求。 -/
def openMarketSystemDevelopment (nationalMarkets regionalMarkets commodityMarkets factorMarkets functional reasonableLayout unifiedOpenMarket orderlyCompetition : Bool) : Bool :=
  nationalMarkets && regionalMarkets && commodityMarkets && factorMarkets && functional && reasonableLayout && unifiedOpenMarket && orderlyCompetition

theorem openMarketSystemDevelopmentIff (nationalMarkets regionalMarkets commodityMarkets factorMarkets functional reasonableLayout unifiedOpenMarket orderlyCompetition : Bool) :
    openMarketSystemDevelopment nationalMarkets regionalMarkets commodityMarkets factorMarkets functional reasonableLayout unifiedOpenMarket orderlyCompetition = true ↔ nationalMarkets = true ∧ regionalMarkets = true ∧ commodityMarkets = true ∧ factorMarkets = true ∧ functional = true ∧ reasonableLayout = true ∧ unifiedOpenMarket = true ∧ orderlyCompetition = true := by
  simp [openMarketSystemDevelopment, Bool.and_eq_true, and_assoc]

example : openMarketSystemDevelopment true true true true true true true true = true := by decide
example : openMarketSystemDevelopment false true true true true true true true = false := by decide
example : openMarketSystemDevelopment true false true true true true true true = false := by decide
example : openMarketSystemDevelopment true true false true true true true true = false := by decide
example : openMarketSystemDevelopment true true true false true true true true = false := by decide
example : openMarketSystemDevelopment true true true true false true true true = false := by decide
example : openMarketSystemDevelopment true true true true true false true true = false := by decide
example : openMarketSystemDevelopment true true true true true true false true = false := by decide
example : openMarketSystemDevelopment true true true true true true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市促进开放条例»
